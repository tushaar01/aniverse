#!/bin/sh
# Installs AniVerse (and its dependencies when a known package manager is found)
#   ./install.sh              install
#   ./install.sh --uninstall  remove
# PREFIX=~/.local ./install.sh   installs without sudo into ~/.local

prefix="${PREFIX:-/usr/local}"
here="$(cd "$(dirname "$0")" && pwd)"

say() { printf "\033[1;34m%s\033[0m\n" "$*"; }
fail() {
    printf "\033[1;31m%s\033[0m\n" "$*" >&2
    exit 1
}

# sudo is only needed when the target is not writable
mkdir -p "$prefix/bin" "$prefix/share/man/man1" 2>/dev/null
if [ -w "$prefix/bin" ]; then
    sudo_cmd=""
else
    command -v sudo >/dev/null || fail "$prefix/bin is not writable and sudo was not found. Run as root or set PREFIX=~/.local"
    sudo_cmd="sudo"
fi

if [ "$1" = "--uninstall" ]; then
    $sudo_cmd rm -f "$prefix/bin/aniverse" "$prefix/share/man/man1/aniverse.1"
    say "AniVerse removed (history and config in ~/.local/state/aniverse and ~/.config/aniverse are kept)"
    exit 0
fi

missing=""
for dep in curl jq fzf mpv ffmpeg yt-dlp; do
    command -v "$dep" >/dev/null 2>&1 || missing="$missing $dep"
done

if [ -n "$missing" ]; then
    say "Missing:$missing"
    pkgs="$(printf "%s" "$missing" | sed 's/ yt-dlp//')"
    if command -v apt-get >/dev/null; then
        # shellcheck disable=SC2086
        $sudo_cmd apt-get update || fail "apt update failed"
        # shellcheck disable=SC2086
        $sudo_cmd apt-get install -y $pkgs || fail "apt install failed"
    elif command -v pacman >/dev/null; then
        # shellcheck disable=SC2086
        $sudo_cmd pacman -S --needed --noconfirm $pkgs yt-dlp || fail "pacman install failed"
    elif command -v dnf >/dev/null; then
        # shellcheck disable=SC2086
        $sudo_cmd dnf install -y $pkgs || fail "dnf install failed"
    elif command -v zypper >/dev/null; then
        # shellcheck disable=SC2086
        $sudo_cmd zypper install -y $pkgs || fail "zypper install failed"
    elif command -v apk >/dev/null; then
        # shellcheck disable=SC2086
        $sudo_cmd apk add $pkgs yt-dlp || fail "apk install failed"
    elif command -v brew >/dev/null; then
        # shellcheck disable=SC2086
        brew install $pkgs yt-dlp || fail "brew install failed"
    elif command -v pkg >/dev/null; then
        # Termux: mpv is the separate mpv-android app, so it is not installed here
        termux_pkgs="$(printf "%s" "$pkgs" | sed 's/ mpv//')"
        # shellcheck disable=SC2086
        pkg install -y $termux_pkgs yt-dlp || fail "pkg install failed"
    else
        say "No known package manager found. Please install yourself:$missing"
    fi
fi

if ! command -v yt-dlp >/dev/null; then
    say "Installing yt-dlp from GitHub releases..."
    $sudo_cmd curl -fsSL https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o "$prefix/bin/yt-dlp" || fail "yt-dlp download failed"
    $sudo_cmd chmod a+rx "$prefix/bin/yt-dlp"
fi

say "Installing AniVerse to $prefix/bin..."
tmp="${TMPDIR:-/tmp}/aniverse.$$"
sed 's/\r$//' "$here/aniverse" >"$tmp" || fail "could not read aniverse"
$sudo_cmd install -m 755 "$tmp" "$prefix/bin/aniverse"
rm -f "$tmp"
[ -f "$here/aniverse.1" ] && $sudo_cmd install -m 644 "$here/aniverse.1" "$prefix/share/man/man1/aniverse.1"

# example config, only if the user has none yet
cfg="${XDG_CONFIG_HOME:-$HOME/.config}/aniverse"
if [ ! -d "$cfg" ]; then
    mkdir -p "$cfg"
    for f in config.example sources.example.tsv providers.example.tsv; do
        [ -f "$here/$f" ] && cp "$here/$f" "$cfg/$f"
    done
    say "Example config files copied to $cfg"
fi

# providers config from repo, if missing in user config
if [ -f "$here/config/providers.tsv" ] && [ ! -f "$cfg/providers.tsv" ]; then
    mkdir -p "$cfg"
    cp "$here/config/providers.tsv" "$cfg/providers.tsv"
    say "Providers config copied to $cfg/providers.tsv"
fi

say "Done: AniVerse $(aniverse -V 2>/dev/null || echo "installed, open a new terminal if the command is not found")"
