# Development

## Layout

```
Makefile                 entry point (make help)
config/device.conf       source-device settings (API level, file names, boot classpath)
scripts/
  fetch-tools.sh         pinned apktool / baksmali, checksummed
  pull-device-files.sh   copy the stock app + framework from the old phone into input/
  prepare.sh             decode + deodex into work/app
  build.sh               shim + patches + apktool build + sign
  check.sh               checks that need no Samsung files (CI)
  patch/                 the patches (all idempotent, run by build.sh)
    rewrite_smali.py       framework API -> shim redirections
    patch_project.py       manifest, apktool.yml, provider authorities
    screen_sizes.py        full-player sizes per screen size
    landscape_player.py    two-pane landscape full player
    fixes.py               targeted smali fixes
  dev/                   device testing helpers (adb)
shim/src/                Java compatibility layer, compiled into the app
docs/
```

Git ignores `input/`, `work/`, `build/`, `tools/` and `keys/`.

## Workflow

`work/app` is generated: never edit it by hand. Every change belongs in `shim/` or
`scripts/patch/`, so that `make prepare build` reproduces it from the original files.

```sh
make debug && make install SERIAL=emulator-5554 && make run SERIAL=emulator-5554
```

- `make debug` makes the app debuggable, so you can inspect its database:
  `adb shell run-as com.sec.android.app.music.legacy sqlite3 databases/musicplus.db`
- App log tags: `MusicUi`, `MusicProvider`, `MusicLyric`; shim log tag: `musicport`.
- Crashes: `adb logcat -b crash`.

### Adding a fix

- **A framework API that's missing or hidden:** add a mapping in `rewrite_smali.py` and a static
  method in `S.java` named `<Owner>_<member>`.
- **A behaviour change in the app's own code:** add an entry to `fixes.py`.
  - `FIXES` holds `(file, old text, new text, reason)`. The old text must match exactly once,
    or the build fails.
  - `INSERTS` adds code at the start of a method.
  - `SCOPED` replaces text only inside one method.
  - Keep each patch small, and call into the shim for anything non-trivial.

Before committing, check that a clean build reproduces your change:

```sh
make prepare build
```

## Testing

An Android Studio emulator (Google APIs, current Android) works well. Push some tagged MP3s to
`/sdcard/Music` and grant the permissions:

```sh
make install SERIAL=emulator-5554
for p in READ_EXTERNAL_STORAGE WRITE_EXTERNAL_STORAGE READ_PHONE_STATE POST_NOTIFICATIONS; do
  adb -s emulator-5554 shell pm grant com.sec.android.app.music.legacy android.permission.$p
done
scripts/dev/smoke.sh emulator-5554      # launch, report crashes and on-screen text
```

`scripts/dev/tap.sh <serial> <regex>` taps a view by its text, for quick UI scripts. Notes:

- In the Pixel launcher, a long press needs
  `input motionevent DOWN …; sleep 1.5; input motionevent UP …`; `input swipe` doesn't work.
- The lyrics parser reads only ID3v2.3 `USLT` frames.

Manual checklist:

- [ ] library tabs and album art
- [ ] playback, notification and media keys
- [ ] create a playlist, add, remove and reorder tracks
- [ ] favourites
- [ ] search
- [ ] lyrics
- [ ] Set as ringtone
- [ ] Music auto off
- [ ] home-screen widget
