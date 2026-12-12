# sori-plus

Samsung's 2014 **Music** app (Galaxy Grand Prime / Core Prime), ported to current Android
**with extra features**. This is a fork of [sori](https://github.com/akkun64/sori), the faithful
port: everything under "Port features" also applies here.

Builds install as the same app as sori (`com.sori.music`), so with the same signing key they
update it in place and keep your library, playlists and play counts.

> [!IMPORTANT]
> **This repository contains Samsung's app** (its code in `app/smali` and its resources in
> `app/res`). Keep the repository private, and don't redistribute it or the APKs built from it.

## Added features

| Feature | What it does |
| --- | --- |
| Dark theme | Dark library, settings and dialogs (the player was already dark). The light themes are switched to `Theme.DeviceDefault` and the list, header and dialog colours in `app/res/values/colors.xml` are remapped |
| YouTube Music | Search songs and albums and play them in the app, with radio; save them to the library, where they work like local songs (favourites, playlists, most/recently played) |
| Playlists | App-owned playlists (`com.sori.music.playlists`), so streamed songs can be in them |
| Imports | Import a YouTube playlist from its link, or your own playlists with a sign-in cookie |
| Offline downloads | Download saved songs to play without a connection |
| Synced lyrics | Lyrics from LRCLIB with the current line highlighted |
| Queue | The queue and position are kept when the app is closed |
| Cloudflare WARP | Optional: stream through WARP (pure-Java WireGuard) |

### Desktop version

[sori-desktop](https://github.com/akkun64/sori-desktop) is Sori for Linux: a desktop player in
the phone app's style with your local music, YouTube Music, synced lyrics and offline downloads.
It keeps a copy of `java/com/sori/plus/{yt,net}`: after fixing YouTube or WARP code here, run
its `scripts/sync-shared.sh`.

### Pulling in port fixes

```sh
git fetch upstream && git merge upstream/main
```

Port fixes land in the same `app/` files the added features changed, so a merge can stop with
conflicts in `app/`. Resolve them by keeping both changes.

## Port features

Everything in the original app works on the phones tested so far (Android 15 and 16):

- Library tabs: tracks, albums, artists, genres, folders, composers, with album art
- Playback with notification, lock-screen and headset controls (via a real `MediaSession`)
- Playlists: favourites, most/recently played, recently added; create, add, remove, reorder
- Search, lyrics (ID3v2.3 `USLT`), "Set as" ringtone, Music auto off (sleep timer)
- The original 3×1 home-screen widget
- Full player scaled to today's taller screens

The ported app installs as `com.sori.music`, alongside any current Samsung
Music.

## Requirements

- Linux or macOS with `bash`, `make`, `curl`, Python 3, JDK 11+
- Android SDK with build-tools 36 and a platform (default `android-37.0`), at `$ANDROID_HOME`
  (default `~/Android/Sdk`)
- `adb` to install it

## Building

```sh
make tools                 # download the pinned apktool / baksmali (checksummed)
make build                 # build build/Sori.apk from app/, shim/ and java/
make install SERIAL=<serial-of-phone>
```

`make help` lists every target. The first build creates a signing key in `keys/`. Keep it:
updates install over the existing app only when signed with the same key.

## First launch

The app asks for:

- **Music/storage access:** the library, plus write access, which Android requires for removing
  and reordering playlist tracks
- **Phone state:** to pause for calls
- **Notifications**

Android also shows a one-time notice that the app was built for an older version of Android.
If you reinstall, the app may ask once to take back its own playlists (Android 11+ ties
playlists to the app that created them).

## How it works

- **[`app/`](app/)** is the ported app as apktool source: `AndroidManifest.xml`, `res/` and
  `smali/`. It is Samsung's app with Samsung's music library merged in, with the added features
  built in, already patched for current Android: new package name, target SDK 24, framework calls redirected to the shim,
  screen-size resources, a two-pane landscape player, and fixes found on modern Android.
  Change the app by editing these files directly.
- **[`shim/`](shim/)** is our Java compatibility layer (`com.sori.shim`). It covers MediaStore
  differences, playlists, media buttons via a real `MediaSession`, permissions and Samsung
  feature flags.
- **[`java/`](java/)** is the sori-plus code (`com.sori.plus`): YouTube Music streaming,
  playlists, lyrics, downloads and imports. The calls into it are already in `app/smali`.
- **`make build`** compiles the shim and `java/`, converts them to smali, adds them to a copy of
  `app/`, then assembles, aligns and signs the APK.

`app/` was originally made by decoding and deodexing the stock app from the phone and running
patch scripts over it, then the sori-plus feature patches. Those scripts are in the git history,
before `app/` was added.

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the design decisions and
[docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) for testing and making changes.

## Known issues

- Lyrics are read only from ID3v2.3 tags. The original app was the same.
- SoundAlive opens the system equalizer: Samsung's effects engine isn't available.
- Years list: untagged tracks are grouped under "0".

## License

Our own work in this repository (`shim/`, `java/`, `scripts/`, the docs, and our changes to the
app) is
licensed under the [GNU GPL v3](LICENSE). Samsung's app in `app/` isn't ours to license: it stays
Samsung's property and isn't covered by the GPL.

## Legal

Samsung, Galaxy and the Music app are trademarks and property of Samsung Electronics. This project
is not affiliated with or endorsed by Samsung. This repository includes Samsung's app for the
owner's personal use: keep it private.
