# AniVerse

Anime ko terminal se dekho, **Hindi, English ya Japanese** mein. Ek hi tool, ek hi menu, ek hi history.

AniVerse do open-source tools ko jodta hai:

- [ani-cli](https://github.com/pystardust/ani-cli) ka English dub / Japanese (sub) wala hissa
- [ani-hindi-cli](https://github.com/tushaar01/ani-hindi-cli) ka Hindi dub wala hissa

## Language aur source

| Language | Flag | Video kahan se aata hai |
|---|---|---|
| Hindi (dub) | `--hindi` | official uploads / tumhari playlists, `yt-dlp` se resolve |
| English (dub) | `--english` ya `--dub` | miruro (ani-cli ki tarah) |
| Japanese (original audio, English subs) | `--japanese` ya `--sub` | miruro (ani-cli ki tarah) |

Search, episode count, MAL id aur next-episode countdown teeno languages ke liye [AniList](https://anilist.co) se aate hain. Language nahi bataoge to menu se poochega.

## Install

```sh
unzip aniverse.zip && cd aniverse
./install.sh
```

`install.sh` missing dependencies ko apt, pacman, dnf, zypper, apk, brew ya Termux pkg se install karta hai. Bina sudo ke: `PREFIX=~/.local ./install.sh`. Uninstall: `./install.sh --uninstall`.

Dependencies: `curl`, `jq`, `fzf`, `mpv` (ya vlc / iina / syncplay), `yt-dlp`, `ffmpeg` (sirf download). Optional: `ani-skip`, `rofi`, `dmenu`.

## Usage

```sh
aniverse naruto                       # language menu se choose karo
aniverse --hindi -q 720 doraemon      # Hindi dub, 720p
aniverse --dub -e 5-6 blue lock       # English dub, episode 5 se 6
aniverse --japanese -S 2 one piece    # original audio + English subs
aniverse -d --hindi -e 1-3 death note # download
aniverse --hindi --pick -e 2 naruto   # saare matching uploads me se choose
aniverse -c                           # history se continue (language yaad rehti hai)
aniverse -N jujutsu kaisen            # next episode countdown
```

Saare options: `aniverse -h` ya `man ./aniverse.1`.

History language ke hisaab se alag rakhti hai: ek hi anime Hindi mein aur Japanese mein alag-alag track hota hai.

## Hindi dub kaise dhoondhta hai

1. `~/.config/aniverse/sources.tsv` mein us anime ki playlist ho to wahi (sabse reliable). Format: [sources.example.tsv](sources.example.tsv).
2. `~/.config/aniverse/providers.tsv` ke tumhare apne url templates: [providers.example.tsv](providers.example.tsv).
3. YouTube search `"<title> episode <N> hindi dubbed"`, title mein `hindi` + sahi episode number, kam se kam 10 min, aur channel filter (default `muse`; `--any-channel` se hata do).

`providers.tsv` English / Japanese ke liye bhi fallback hai agar miruro na chale.

## Config

`~/.config/aniverse/config` (example: [config.example](config.example)) mein `export ANIVERSE_...=...` lines rakh sakte ho.

| Variable | Default | Matlab |
|---|---|---|
| `ANIVERSE_LANG` | menu | `hindi`, `english`, `japanese` |
| `ANIVERSE_QUALITY` | `best` | `best`, `worst`, ya height jaise `720` |
| `ANIVERSE_PLAYER` | auto | `mpv`, `vlc`, `debug`, ya koi bhi player |
| `ANIVERSE_PLAYER_FLAGS` | none | player ke extra flags |
| `ANIVERSE_MENU` / `_MENU_FLAGS` | `fzf` | `fzf`, `rofi`, `dmenu` |
| `ANIVERSE_DOWNLOAD_DIR` / `_TMP_DIR` | `.` | download aur temp folder |
| `ANIVERSE_HIST_DIR` | `~/.local/state/aniverse` | history folder |
| `ANIVERSE_CONFIG_DIR` | `~/.config/aniverse` | config, sources.tsv, providers.tsv |
| `ANIVERSE_CHANNEL_FILTER` | `muse` | Hindi: channel name regex |
| `ANIVERSE_SEARCH_DEPTH` | `15` | Hindi: kitne YouTube results check karne hain |
| `ANIVERSE_MIN_DURATION` | `600` | Hindi: isse chhote videos ignore (seconds) |
| `ANIVERSE_SEASON` | `1` | `{season}` in providers.tsv |
| `ANIVERSE_PICK` | `0` | `1` = har baar upload choose karo |
| `ANIVERSE_EXACT` | `0` | `1` = sirf exact title match |
| `ANIVERSE_SKIP_INTRO` | `0` | `1` = ani-skip use karo |
| `ANIVERSE_NO_LOGO` | `0` | `1` = banner band |
| `ANIVERSE_LOG` | `1` | `logger` se playback log |
| `ANIVERSE_UPDATE_URL` | none | `-U` ke liye raw URL of the script |
| `ANIVERSE_NO_DETACH`, `_EXIT_AFTER_PLAY`, `_DEFAULT_SOURCE` | `0`, `0`, `search` | ani-cli jaise |

## Limits (jaanbujhkar)

- Hindi dub official uploads pe depend karta hai. Bohot se anime ka legal Hindi dub nahi hota, tab "No Hindi dub found" aayega.
- English dub aksar sub se peeche rehta hai. AniList ka episode count original release ke hisaab se hai.
- English / Japanese miruro pe depend karte hain. Wo site badal ya band ho sakti hai, ya Cloudflare laga sakti hai (tab `curl-impersonate` try karo). Hindi pe iska asar nahi padta.
- `-e 2x3` (season x episode) syntax hata diya gaya hai. Season ke liye `ANIVERSE_SEASON` use karo.
- ani-hindi-cli ki guess-kiye-hue streaming sites wali list (jo default se band thi) shamil nahi ki gayi. Uski jagah `providers.tsv` hai, jisme tum khud sirf apne allowed sites daalte ho.

Dekho [disclaimer.md](disclaimer.md).

## Credits aur license

Author: YASH ([@tushaar01](https://github.com/tushaar01)).
ani-cli aur ani-hindi-cli (dono GPL-3.0) ke code par based, isliye AniVerse bhi **GPL-3.0** hai. [LICENSE](LICENSE) dekho.
