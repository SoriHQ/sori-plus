# musicport

Patch tooling that ports Samsung's 2014 **Music** app (Galaxy Grand Prime / Core Prime,
Android 4.4) to current Android, so it runs on any phone with Android 7 or newer, Samsung or not.

It is a port, not a remake: the app runs Samsung's original code and resources, deodexed from
the phone's firmware, with targeted patches and a small compatibility layer for everything that
changed in Android since KitKat.

> [!IMPORTANT]
> **This repository contains no Samsung code.** It holds only the build scripts, the patches and
> the compatibility shim. To build the app you need the original files from a device or firmware
> you own. The APK you build is for your own use: don't redistribute it.

## Features

Everything in the original app works on the phones tested so far (Android 15 and 16):

- Library tabs: tracks, albums, artists, genres, folders, composers, with album art
- Playback with notification, lock-screen and headset controls (via a real `MediaSession`)
- Playlists: favourites, most/recently played, recently added; create, add, remove, reorder
- Search, lyrics (ID3v2.3 `USLT`), "Set as" ringtone, Music auto off (sleep timer)
- The original 3×1 home-screen widget
- Full player scaled to today's taller screens

The ported app installs as `com.sec.android.app.music.legacy`, alongside any current Samsung
Music.

## Requirements

- Linux or macOS with `bash`, `make`, `curl`, Python 3, JDK 11+
- Android SDK with build-tools 36 and a platform (default `android-37.0`), at `$ANDROID_HOME`
  (default `~/Android/Sdk`)
- `adb`, and the source device: a Galaxy Grand Prime / Core Prime family phone on Android 4.4
  with the stock Music app (`SamsungMusic_20_ESS`)

## Building

```sh
make tools                 # download the pinned apktool / baksmali (checksummed)
make pull SERIAL=<serial>  # copy the app, its odex and the framework from the old phone
make prepare               # decode + deodex into work/app
make build                 # patch and build build/MusicLegacy.apk
make install SERIAL=<serial-of-new-phone>
```

`make help` lists every target. The first build creates a signing key in `keys/`. Keep it:
updates install over the existing app only when signed with the same key.

### Getting the input files

`make pull` needs the old phone with USB debugging on. It writes:

| Path | What |
| --- | --- |
| `input/app/SamsungMusic_20_ESS.{apk,odex}` | the stock app (resources) and its optimised code |
| `input/framework/` | the device framework: boot classpath odex files, `samsung_library_music_ess`, framework resources |
| `input/bootclasspath.txt` | the device's `$BOOTCLASSPATH` |

You can also extract the same files from a stock firmware image. Other models or firmware
versions may work if they ship the same app. Adjust `config/device.conf`.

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

`prepare` decodes the resources with apktool and deodexes the app with baksmali. It then merges
in Samsung's music library, which on the phone lived in the framework.

`build` then runs these steps, all idempotent:

1. **`scripts/patch/rewrite_smali.py`** redirects calls to TouchWiz-only, removed or hidden
   Android APIs to static replacements in the shim (`com.musicport.shim.S`).
2. **`scripts/patch/patch_project.py`** updates the manifest: new package and provider
   authorities, target SDK 24, modern permissions, and a launcher activity that requests runtime
   permissions.
3. **`scripts/patch/screen_sizes.py`** generates size-based resources for the full player.
4. **`scripts/patch/fixes.py`** applies targeted smali fixes found while running the app on
   modern Android. Each one fails the build if its target code isn't found.
5. **`shim/`** is the Java compatibility layer: it is compiled, converted to smali and added to
   the app. It covers MediaStore differences, playlists, media buttons and Samsung feature flags.

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the design decisions and
[docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) for testing and adding patches.

## Known issues

- The landscape full player shows no album art, and a suggestions panel overlaps the lyrics.
- Lyrics are read only from ID3v2.3 tags. The original app was the same.
- SoundAlive opens the system equalizer: Samsung's effects engine isn't available.
- Years list: untagged tracks are grouped under "0".

## License

The scripts and shim in this repository are licensed under the [GNU GPL v3](LICENSE).
The license doesn't cover Samsung's app, which isn't part of this repository.

## Legal

Samsung, Galaxy and the Music app are trademarks and property of Samsung Electronics. This project
is not affiliated with or endorsed by Samsung. It distributes no Samsung code or resources, and
`.gitignore` keeps `input/`, `work/` and `build/` out of version control.
