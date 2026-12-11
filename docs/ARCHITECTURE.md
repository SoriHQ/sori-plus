# Architecture

How the port works, and why some non-obvious decisions were made.

## Pipeline

```
input/ (from the phone)          work/ (local, never committed)          build/
SamsungMusic_20_ESS.apk  ──apktool d──▶ work/app/res, AndroidManifest.xml
SamsungMusic_20_ESS.odex ─baksmali──▶ work/smali_app ┐
samsung_library_music_ess.odex ─────▶ work/smali_lib ┴─merge─▶ work/app/smali
                                                        │
            shim/ (Java) ─javac─d8─baksmali─────────────┤
            scripts/patch/*.py ─────────────────────────┤
                                                        ▼
                                          apktool b ─ zipalign ─ apksigner ─▶ MusicLegacy.apk
```

- **Deodexing.** The app shipped as a KitKat (Dalvik) odex, optimised against the phone's
  framework. baksmali 2.1.3 needs that framework and its boot classpath to resolve the quickened
  instructions. Newer baksmali versions mis-resolve some of this app's instructions. One
  instruction can't be resolved at all and is fixed in `fixes.py`.
- **Samsung's music library.** `samsung_library_music_ess` was a shared library in the phone's
  framework. Its classes are merged into the app, and the `<uses-library>` entry is dropped.
- **Target SDK 24.** That is the lowest version current Android installs without complaint. It
  also avoids most behaviour changes for newer targets: scoped storage, `PendingIntent`
  mutability, exported components, and foreground-service types.

## Compatibility shim

Framework APIs that are TouchWiz-only, removed or hidden are rewritten by `rewrite_smali.py` to
static methods in `com.musicport.shim.S`. They are named `<Owner>_<member>`, and instance
methods take the receiver as their first argument. Most become a safe default or a public
equivalent. Some do real work:

| Area | What the shim does |
| --- | --- |
| Media keys | `MediaBridge` replaces `RemoteControlClient` with a `MediaSession`, forwarding keys to the app's own receiver |
| MediaStore writes | wraps `ContentResolver` insert/update/delete for playlists (see below) and refreshes list loaders |
| Projections | Samsung-only MediaStore columns become `NULL AS col`, and the own provider's grouped columns become aggregates |
| Composers / years | served from the app's own provider (they were Samsung MediaStore views) |
| Ringtones | `WRITE_SETTINGS` is now a special grant: the shim asks for it, and points "Set as" at the public MediaStore URI |
| Launch | `LauncherActivity` requests runtime permissions, then starts the original main activity |

## Data model

The original app kept a mirror of the music library in **its own provider** (`MusicProvider`,
synced from MediaStore by `MusicSyncService`), and kept **playlists in MediaStore**. The port
keeps that split:

- **Library (tracks, albums, artists, genres, folders, search): own provider.**
  - Each row's `_id` is forced to equal the track's MediaStore `_id` (`S.Media_fixKeys`), so
    playlist members, which refer to MediaStore IDs, still match.
- **Playlists and their members: MediaStore**, as on the original phone.
  - The app's `play_order` is 0-based and MediaStore's is 1-based. The shim converts.
  - Removing or moving members needs legacy audio **write** access (`WRITE_EXTERNAL_STORAGE`).
    Without it, MediaStore silently changes nothing. As a fallback, the shim rewrites the
    playlist's `.m3u`.
  - Since Android 11, an app can modify only playlists it owns. After a reinstall, the launcher
    offers to take them back (`MediaStore.createDeleteRequest`, then recreate).
- **IDs are 64-bit.** Current MediaStore album and artist IDs are hashes that don't fit in an
  `int`, which the app used.
  - Sync stores the full IDs.
  - Library lists use `album_id` / `artist_id` as their row `_id`, as Samsung's provider did.
  - The art loader maps truncated IDs back to full ones (`S.Album_fullId`).
  - `S.repairIds` fixes databases synced by older builds.
- **Collation keys.** MediaStore's `title_key`/`artist_key` are now opaque hex strings. Sync
  recomputes them with the app's own `keyFor`, so search and index scrolling work.

## Screen sizes

The full player's dimensions were made for a 360×615dp screen and chosen by density only.
`screen_sizes.py` generates portrait `values-sw320dp-wNNNdp-hNNNdp` sets. Each one sizes the
album art to the screen, centres it above the title, and keeps the lyrics aligned. `sw320dp` is
included because smallest-width takes precedence over width and height in resource matching:
without it, these sets would lose to the original `values-sw320dp-hdpi`.

The original landscape player was made for 640×360dp. It had a small album column, a "Suggestions
for you" strip that the lyrics were drawn over, and only prev/play/next, which were pinned 233dp
down, leaving a third of a modern phone's screen empty. `landscape_player.py` replaces
`layout-land/music_player.xml` with a two-pane version of the portrait player built from the same
parts, so every control behaves the same: the album art on the left, with the lyrics and queue
over it; the header, titles, option row, seek bar and full control row on the right. It also
generates `values-sw320dp-hNNNdp-land` sets that size the art to the screen height. The player
code skips the suggestions strip when its views are absent, as it does in portrait.

## Alarms

From API 19 on, `AlarmManager.set` is inexact, so the sleep timer could fire minutes late. The
port uses `setExact`. Apps targeting below 31 don't need the exact-alarm permission.
