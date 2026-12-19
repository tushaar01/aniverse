# Disclaimer

**AniVerse** is a command line front end. It hosts no media and has no control over the content it points to.

- Metadata (search, episode counts, schedules) comes from the public [AniList API](https://anilist.gitbook.io/anilist-apiv2-docs/).
- **Hindi** video is whatever publicly available upload [yt-dlp](https://github.com/yt-dlp/yt-dlp) can resolve from the sources you configure or the YouTube search finds, for example official channels.
- **English** and **Japanese** video comes from a third party streaming aggregator, scraped the same way [ani-cli](https://github.com/pystardust/ani-cli) does it. That site is not run by this project and can change or disappear at any time.
- You can add your own sources in `providers.tsv`. This project ships none.
- The tool does not circumvent DRM or paywalls.

You are responsible for how you use it, according to your local laws and the terms of the sites you access. Copyright or takedown requests belong to the platform that hosts the content, not to this project.

Not every anime has a legal Hindi or English dub online. When none is found the tool says so. Please support official releases where available.
