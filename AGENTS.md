# ytm-rs fork, branch `local`

Upstream: https://github.com/grapedjuice/ytm-rs (native Rust YouTube Music client, GPL-3.0). This branch is upstream plus a patch that turns off self-updating, and two build scripts. How and where it is deployed is not tracked here.

## Changes
- **No automatic updates on any platform.** `updatable()` in `src/ui/mod.rs` always returns false: no update checks, downloads or installs, and Settings › Updates shows "dev build". Keep this patch through every rebase. (On Windows a plain folder without `unins000.exe`/`portable.txt` would already not update; on macOS any `.app` counts as installed and would update itself without the patch.)
- `local/build-macos.sh`: Apple Silicon build, bundled and ad-hoc signed by `macos/bundle.sh`. Output `target/macos/ytm-rs.app`.
- `local/build-windows.sh`: cross-compiles on a Mac with cargo-xwin, Homebrew `llvm` + `lld`, `nasm`. Output `target/x86_64-pc-windows-msvc/release/ytm-rs.exe`. `XWIN_CACHE_DIR` sets where the MSVC CRT/SDK is cached.
- `upstream` remote = grapedjuice's repo. Never push there.

## Updating
```
git fetch upstream && git log --oneline local..upstream/main   # read what changed
git rebase upstream/main                                       # on branch local
local/build-macos.sh
local/build-windows.sh
```
Before rebuilding, look over changes to `src/update.rs`, `src/ui/mod.rs` (`updatable()`), `src/ytdlp.rs`, `src/node.rs`, new hosts (`rg -o 'https://[a-z0-9.-]+' src`) and `PRIVACY.md`.

## Privacy notes (review 2026-11-26)
On by default: Better Lyrics and LRCLib (song title/artist per song), SponsorBlock (hash prefix). No update checks in this build. Opt-in: Discord, Last.fm, ListenBrainz, Listen together relay, Shazam, Apple animated covers, AirPlay. No analytics or telemetry found. yt-dlp and Node.js are downloaded from GitHub/nodejs.org (SHA-256 checked) only for age-restricted songs without Premium or as a playback fallback.
