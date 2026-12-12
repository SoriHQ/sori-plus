# Development

## Layout

```
Makefile                 entry point (make help)
app/                     the ported app, apktool source (Samsung's code and resources)
  AndroidManifest.xml
  apktool.yml            package name, SDK levels, files to keep uncompressed
  res/                   resources
  smali/                 the app's code, disassembled
shim/src/                our Java compatibility layer (com.sori.shim), compiled into the app
java/                    the sori-plus code (com.sori.plus): streaming, playlists, lyrics...
scripts/
  fetch-tools.sh         pinned apktool / baksmali, checksummed
  build.sh               shim + java/ + app/ -> apktool build + sign
  check.sh               quick checks (CI): compile the shim, syntax-check scripts
  dev/                   device testing helpers (adb)
docs/
```

Git ignores `build/`, `tools/` and `keys/`.

## Workflow

Edit `app/`, `shim/` and `java/` directly, then build and install:

```sh
make debug && make install SERIAL=emulator-5554 && make run SERIAL=emulator-5554
```

- `make debug` makes the app debuggable, so you can inspect its database:
  `adb shell run-as com.sori.music sqlite3 databases/musicplus.db`
- App log tags: `MusicUi`, `MusicProvider`, `MusicLyric`; shim log tag: `sori`; sori-plus
  log tag: `sori+`.
- Crashes: `adb logcat -b crash`.

### Making a change

- **A framework API that's missing or hidden:** add a static method to `S.java` named
  `<Owner>_<member>` (instance methods take the receiver first), and point the call in
  `app/smali` at it: `invoke-static {…}, Lcom/sori/shim/S;-><Owner>_<member>(…)…`.
- **A behaviour change in the app's own code:** edit the smali in `app/smali`.
  - Keep smali edits small, and call into the shim for anything non-trivial.
  - Non-range `invoke` instructions only take registers up to `v15`: use `invoke-static/range`
    when a method has more.
  - `scripts/dev/check_members.py` lists references to APIs that aren't in the public SDK.
- **A sori-plus feature:** put the logic in `java/` and call it from `app/smali` with
  `invoke-static`, keeping the smali side to a hook of a few lines.
- **Layouts, strings, sizes:** edit `app/res`. Overrides for phone sizes live in the
  `-sw320dp-` qualified folders, which win over the originals.

## Testing

An Android Studio emulator (Google APIs, current Android) works well. Push some tagged MP3s to
`/sdcard/Music` and grant the permissions:

```sh
make install SERIAL=emulator-5554
for p in READ_EXTERNAL_STORAGE WRITE_EXTERNAL_STORAGE READ_PHONE_STATE POST_NOTIFICATIONS; do
  adb -s emulator-5554 shell pm grant com.sori.music android.permission.$p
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
