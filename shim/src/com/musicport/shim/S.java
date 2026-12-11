package com.musicport.shim;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.media.AudioManager;
import android.media.MediaRouter;
import android.media.RemoteControlClient;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.IBinder;
import android.os.PowerManager;
import android.os.Process;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import android.text.TextPaint;
import android.view.WindowManager;
import android.widget.ProgressBar;
import android.widget.RemoteViews;

import java.io.File;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/**
 * Replacements for TouchWiz-only / removed / hidden framework members used by the
 * Grand Prime music app. Calls are redirected here by scripts/rewrite_smali.py.
 * Naming: <OwnerSimpleName>_<member>; instance members take the receiver first.
 */
public final class S {
    private S() {}

    // ---- android.app.Notification ----
    @SuppressWarnings("deprecation")
    public static void Notification_setLatestEventInfo(Notification n, Context ctx, CharSequence title,
                                                       CharSequence text, PendingIntent pi) {
        n.contentIntent = pi;
        try {
            Notification.Builder b = new Notification.Builder(ctx)
                    .setContentTitle(title).setContentText(text).setContentIntent(pi);
            if (n.icon != 0) b.setSmallIcon(n.icon);
            Notification built = b.build();
            n.contentView = built.contentView;
            n.extras.putAll(built.extras);
        } catch (Throwable ignored) {
        }
    }

    public static int Notification_get_twQuickPanelEvent(Notification n) { return 0; }

    public static void Notification_put_twQuickPanelEvent(int v, Notification n) {}

    // ---- android.graphics.Canvas ----
    public static int Canvas_save(Canvas c, int flags) { return c.save(); }

    // ---- android.media.AudioManager (Samsung additions) ----
    public static void AudioManager_dismissVolumePanel(AudioManager am) {}

    public static boolean AudioManager_isExtraSpeakerDockOn(AudioManager am) { return false; }

    public static boolean AudioManager_isFMActive(AudioManager am) { return false; }

    public static boolean AudioManager_isMediaSilentMode(AudioManager am) { return false; }

    public static boolean AudioManager_isRecordActive(AudioManager am) { return false; }

    public static void AudioManager_setMediaSilentMode(AudioManager am, boolean on) {}

    // ---- android.media.MediaRouter ----
    public static MediaRouter.RouteInfo MediaRouter_getA2dpRoute(MediaRouter r) {
        try {
            for (int i = 0; i < r.getRouteCount(); i++) {
                MediaRouter.RouteInfo ri = r.getRouteAt(i);
                if ((ri.getSupportedTypes() & MediaRouter.ROUTE_TYPE_LIVE_AUDIO) != 0
                        && Build.VERSION.SDK_INT >= 24
                        && ri.getDeviceType() == MediaRouter.RouteInfo.DEVICE_TYPE_BLUETOOTH) {
                    return ri;
                }
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    // ---- android.media.RemoteControlClient (Samsung additions) ----
    public static void RemoteControlClient_setCommandSetListener(RemoteControlClient rcc,
                                                                 RemoteControlClient_OnCommandSetListener l) {}

    public static void RemoteControlClient_setCommandToDisplay(RemoteControlClient rcc, int a, int b) {}

    // ---- RemoteControlClient / media buttons -> real MediaSession (see MediaBridge) ----
    public static void AudioManager_registerRemoteControlClient(AudioManager am, RemoteControlClient rcc) {
        MediaBridge.setActive(true); // not registered with the system: the bridge session replaces it
    }

    public static void AudioManager_unregisterRemoteControlClient(AudioManager am, RemoteControlClient rcc) {
        MediaBridge.setActive(false);
    }

    public static void AudioManager_registerMediaButtonEventReceiver(AudioManager am, android.content.ComponentName cn) {
        MediaBridge.setReceiver(cn);
    }

    public static void AudioManager_unregisterMediaButtonEventReceiver(AudioManager am, android.content.ComponentName cn) {}

    public static void RemoteControlClient_setPlaybackState(RemoteControlClient rcc, int state) {
        rcc.setPlaybackState(state);
        MediaBridge.setState(state, android.media.session.PlaybackState.PLAYBACK_POSITION_UNKNOWN, 1f);
    }

    public static void RemoteControlClient_setPlaybackState(RemoteControlClient rcc, int state, long pos, float speed) {
        rcc.setPlaybackState(state, pos, speed);
        MediaBridge.setState(state, pos, speed);
    }

    public static void RemoteControlClient_setTransportControlFlags(RemoteControlClient rcc, int flags) {
        rcc.setTransportControlFlags(flags);
    }

    public static RemoteControlClient.MetadataEditor RemoteControlClient_editMetadata(RemoteControlClient rcc, boolean clear) {
        if (clear) MediaBridge.clearMetadata();
        return rcc.editMetadata(clear);
    }

    public static RemoteControlClient.MetadataEditor MetadataEditor_putString(RemoteControlClient.MetadataEditor ed, int key, String value) {
        MediaBridge.putString(key, value);
        return ed.putString(key, value);
    }

    public static RemoteControlClient.MetadataEditor MetadataEditor_putLong(RemoteControlClient.MetadataEditor ed, int key, long value) {
        MediaBridge.putLong(key, value);
        return ed.putLong(key, value);
    }

    public static RemoteControlClient.MetadataEditor MetadataEditor_putBitmap(RemoteControlClient.MetadataEditor ed, int key, android.graphics.Bitmap bmp) {
        MediaBridge.putBitmap(key, bmp);
        return ed.putBitmap(key, bmp);
    }

    public static void MetadataEditor_apply(RemoteControlClient.MetadataEditor ed) {
        ed.apply();
        MediaBridge.applyMetadata();
    }

    // ---- android.os.Debug ----
    public static int Debug_isProductShip() { return 1; }

    // ---- android.os.PowerManager ----
    public static void PowerManager_userActivity(PowerManager pm, long when, boolean noChangeLights) {}

    // ---- android.os.UserHandle ----
    public static int UserHandle_myUserId() {
        return Process.myUserHandle().hashCode(); // UserHandle.hashCode() == user id
    }

    // ---- android.os.storage.StorageManager ----
    public static String[] StorageManager_getVolumePaths(StorageManager sm) {
        List<String> out = new ArrayList<>();
        try {
            if (Build.VERSION.SDK_INT >= 30) {
                for (StorageVolume v : sm.getStorageVolumes()) {
                    File d = v.getDirectory();
                    if (d != null) out.add(d.getPath());
                }
            }
        } catch (Throwable ignored) {
        }
        if (out.isEmpty()) out.add(Environment.getExternalStorageDirectory().getPath());
        return out.toArray(new String[0]);
    }

    public static String StorageManager_getVolumeState(StorageManager sm, String path) {
        try {
            if (path != null) {
                StorageVolume v = sm.getStorageVolume(new File(path));
                if (v != null) return v.getState();
            }
        } catch (Throwable ignored) {
        }
        if (path != null && path.startsWith(Environment.getExternalStorageDirectory().getPath())) {
            return Environment.getExternalStorageState();
        }
        return Environment.MEDIA_UNMOUNTED;
    }

    // ---- android.text.TextUtils ----
    public static char[] TextUtils_getPrefixCharForIndian(TextPaint p, CharSequence text, char[] buf) {
        return null;
    }

    // ---- android.view.WindowManager.LayoutParams ----
    public static int LayoutParams_get_privateFlags(WindowManager.LayoutParams lp) { return 0; }

    public static void LayoutParams_put_privateFlags(int v, WindowManager.LayoutParams lp) {}

    // ---- android.widget.ProgressBar (Samsung additions) ----
    public static void ProgressBar_setDualProgressDrawable(ProgressBar pb, Drawable d) {}

    public static void ProgressBar_setUseDualColorProgressBar(ProgressBar pb, boolean use) {}

    public static boolean ProgressBar_setDualColorProgress(ProgressBar pb, int progress) { return false; }

    // ---- android.widget.RemoteViews ----
    public static void RemoteViews_setLaunchPendingIntent(RemoteViews rv, int id, PendingIntent pi) {
        rv.setOnClickPendingIntent(id, pi);
    }

    public static void RemoteViews_setOnLongClickPendingIntent(RemoteViews rv, IBinder token, int id,
                                                               PendingIntent a, PendingIntent b) {}

    // ---- android.util.GateConfig ----
    public static boolean GateConfig_isGateEnabled() { return false; }

    // ---- com.sec.android.hardware.SecHardwareInterface ----
    public static void SecHardwareInterface_setBatteryADC(String s, boolean b) {}

    // ---- android.media.MediaFile (hidden) — AOSP KitKat file-type constants ----
    public static int MediaFile_getFileTypeForMimeType(String mime) {
        if (mime == null) return 0;
        switch (mime.toLowerCase()) {
            case "audio/mpeg": case "audio/mp3": return 1;          // FILE_TYPE_MP3
            case "audio/mp4": case "audio/m4a": case "audio/x-m4a": return 2; // M4A
            case "audio/x-wav": case "audio/wav": return 3;         // WAV
            case "audio/amr": return 4;                             // AMR
            case "audio/amr-wb": return 5;                          // AWB
            case "audio/x-ms-wma": return 6;                        // WMA
            case "audio/ogg": case "application/ogg": return 7;     // OGG
            case "audio/aac": case "audio/aac-adts": return 8;      // AAC
            case "audio/x-matroska": return 9;                      // MKA
            case "audio/flac": return 10;                           // FLAC
            case "audio/midi": case "audio/sp-midi": case "audio/x-mid": return 11; // MID
            case "audio/imelody": return 13;
            default: return 0;
        }
    }

    // ---- android.provider.MediaStore.Audio.Playlists.Members ----
    /** Playlists live in the app's own provider in the port; same "move" protocol as MediaStore. */
    public static final String OWN_AUTHORITY = "com.sec.android.app.music.legacy.musicplus";

    public static boolean Members_moveItem(ContentResolver res, long playlistId, int from, int to) {
        if (android.provider.MediaStore.Audio.Playlists.Members.moveItem(res, playlistId, from, to)) return true;
        // Stock MediaStore refuses member moves without audio write access: reorder the file.
        try {
            java.util.ArrayList<Long> ids = playlistAudioIds(res, playlistId);
            if (from < 0 || to < 0 || from >= ids.size() || to >= ids.size()) return false;
            ids.add(to, ids.remove(from));
            return rewritePlaylist(res, playlistId, ids);
        } catch (RuntimeException e) {
            return false;
        }
    }

    // ---- "Set as" ringtone: Android 6+ needs the user to allow "Modify system settings" ----
    private static Context appContext() {
        try {
            return (Context) Class.forName("android.app.ActivityThread")
                    .getMethod("currentApplication").invoke(null);
        } catch (Exception e) {
            return null;
        }
    }

    /** True if the app may write system settings; otherwise opens the permission screen once. */
    private static boolean canWriteSettings(Context ctx) {
        if (ctx == null) ctx = appContext();
        if (ctx == null || android.provider.Settings.System.canWrite(ctx)) return true;
        try {
            final Context c = ctx;
            android.content.Intent i = new android.content.Intent(
                    android.provider.Settings.ACTION_MANAGE_WRITE_SETTINGS,
                    Uri.parse("package:" + c.getPackageName()));
            i.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
            new android.os.Handler(android.os.Looper.getMainLooper()).post(new Runnable() {
                @Override public void run() {
                    android.widget.Toast.makeText(c,
                            "Allow Music to modify system settings, then choose \"Set as\" again.",
                            android.widget.Toast.LENGTH_LONG).show();
                }
            });
        } catch (RuntimeException ignored) {
        }
        return false;
    }

    /** Tracks are addressed through the app's own (unexported) provider; others need MediaStore's URI. */
    public static Uri SetAs_publicUri(Uri uri) {
        if (uri == null || !OWN_AUTHORITY.equals(uri.getAuthority())) return uri;
        java.util.List<String> seg = uri.getPathSegments();
        if (seg.size() == 3 && "audio".equals(seg.get(0)) && "media".equals(seg.get(1))) {
            return Uri.withAppendedPath(android.provider.MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, seg.get(2));
        }
        return uri;
    }

    public static void RingtoneManager_setActualDefaultRingtoneUri(Context ctx, int type, Uri uri) {
        uri = SetAs_publicUri(uri);
        android.util.Log.d("musicport", "set default ringtone type " + type + " -> " + uri);
        if (!canWriteSettings(ctx)) return;
        try {
            android.media.RingtoneManager.setActualDefaultRingtoneUri(ctx, type, uri);
        } catch (SecurityException e) {
            android.util.Log.w("musicport", "set ringtone denied", e);
        }
    }

    public static boolean System_putString(ContentResolver res, String name, String value) {
        if (!canWriteSettings(null)) return false;
        try {
            return android.provider.Settings.System.putString(res, name, value);
        } catch (RuntimeException e) {
            android.util.Log.w("musicport", "Settings.System.putString(" + name + ") denied", e);
            return false;
        }
    }

    // ---- ContentResolver writes: refresh list loaders after MediaStore playlist changes ----
    /** MediaStore writes to media this install doesn't own throw; the old app never expected that. */
    private static boolean isMedia(Uri uri) {
        return uri != null && "media".equals(uri.getAuthority());
    }

    private static void logWrite(String op, Uri uri, String where, int n) {
        if (uri != null && "media".equals(uri.getAuthority())) {
            android.util.Log.d("musicport", op + " " + uri + (where != null ? " where " + where : "") + " -> " + n);
        }
    }

    private static void notifyPlaylists(ContentResolver res, Uri uri) {
        if (uri == null || !"media".equals(uri.getAuthority())) return;
        String path = uri.getPath();
        if (path == null || !path.contains("/playlists")) return;
        for (String volume : new String[]{"external", "external_primary"}) {
            try {
                res.notifyChange(Uri.parse("content://media/" + volume + "/audio/playlists"), null);
            } catch (RuntimeException ignored) {
            }
        }
    }

    private static boolean isPlaylistMembersUri(Uri uri) {
        if (uri == null || !"media".equals(uri.getAuthority())) return false;
        java.util.List<String> seg = uri.getPathSegments(); // <vol>/audio/playlists/<id>/members
        return seg.size() == 5 && "playlists".equals(seg.get(2)) && "members".equals(seg.get(4));
    }

    private static final java.util.regex.Pattern ID_IN =
            java.util.regex.Pattern.compile("^\\s*_id\\s+IN\\s*\\(([0-9,\\s]*)\\)\\s*$",
                    java.util.regex.Pattern.CASE_INSENSITIVE);

    /**
     * Stock MediaStore (Android 11+) only lets apps holding audio *write* access remove or reorder
     * playlist members, even in their own playlists. The playlist's .m3u file is the source of
     * truth, so remove the selected members (the app uses "_id IN (...)") by rewriting it.
     */
    private static int deleteMembersOneByOne(ContentResolver res, Uri uri, String where, String[] args) {
        java.util.regex.Matcher m = where == null ? null : ID_IN.matcher(where);
        if (m == null || !m.matches()) return 0;
        java.util.Set<Long> wanted = new java.util.HashSet<>();
        for (String id : m.group(1).split(",")) {
            id = id.trim();
            if (!id.isEmpty()) wanted.add(Long.parseLong(id));
        }
        java.util.ArrayList<Long> keep = new java.util.ArrayList<>();
        int removed = 0;
        try (android.database.Cursor c = res.query(uri, new String[]{"_id", "audio_id"},
                null, null, "play_order")) {
            while (c != null && c.moveToNext()) {
                if (wanted.contains(c.getLong(0))) removed++;
                else keep.add(c.getLong(1));
            }
        } catch (RuntimeException e) {
            android.util.Log.w("musicport", "member lookup failed", e);
            return 0;
        }
        if (removed == 0) return 0;
        long playlistId = Long.parseLong(uri.getPathSegments().get(3));
        if (!rewritePlaylist(res, playlistId, keep)) return 0;
        logWrite("delete(rewrote m3u)", uri, where, removed);
        return removed;
    }

    /** Member audio ids of a MediaStore playlist, in play order. */
    private static java.util.ArrayList<Long> playlistAudioIds(ContentResolver res, long playlistId) {
        java.util.ArrayList<Long> ids = new java.util.ArrayList<>();
        try (android.database.Cursor c = res.query(
                android.provider.MediaStore.Audio.Playlists.Members.getContentUri("external", playlistId),
                new String[]{"audio_id"}, null, null, "play_order")) {
            while (c != null && c.moveToNext()) ids.add(c.getLong(0));
        }
        return ids;
    }

    /** Writes the playlist's .m3u with exactly these tracks, then has MediaStore re-read it. */
    static boolean rewritePlaylist(ContentResolver res, long playlistId, java.util.List<Long> audioIds) {
        Uri playlistUri = ContentUris.withAppendedId(
                android.provider.MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI, playlistId);
        try {
            String m3u = null;
            try (android.database.Cursor c = res.query(playlistUri, new String[]{"_data"}, null, null, null)) {
                if (c != null && c.moveToFirst()) m3u = c.getString(0);
            }
            if (m3u == null) return false;
            java.util.Map<Long, String> paths = new java.util.HashMap<>();
            if (!audioIds.isEmpty()) {
                StringBuilder in = new StringBuilder();
                for (Long id : new java.util.HashSet<>(audioIds)) {
                    if (in.length() > 0) in.append(',');
                    in.append(id);
                }
                try (android.database.Cursor c = res.query(
                        android.provider.MediaStore.Audio.Media.EXTERNAL_CONTENT_URI,
                        new String[]{"_id", "_data"}, "_id IN (" + in + ")", null, null)) {
                    while (c != null && c.moveToNext()) paths.put(c.getLong(0), c.getString(1));
                }
            }
            java.io.File file = new java.io.File(m3u);
            String dir = file.getParent();
            StringBuilder out = new StringBuilder("#EXTM3U\n");
            for (Long id : audioIds) {
                String path = paths.get(id);
                if (path == null) continue;
                java.io.File f = new java.io.File(path);
                out.append(dir != null && dir.equals(f.getParent()) ? f.getName() : path).append('\n');
            }
            try (java.io.FileOutputStream os = new java.io.FileOutputStream(file)) {
                os.write(out.toString().getBytes(java.nio.charset.StandardCharsets.UTF_8));
            }
            android.os.Bundle extras = new android.os.Bundle();
            extras.putParcelable("uri", playlistUri); // MediaStore.EXTRA_URI
            res.call(Uri.parse("content://media"), "resolve_playlist_members", null, extras);
            res.notifyChange(Uri.parse("content://media/external/audio/playlists"), null);
            return true;
        } catch (Exception e) {
            android.util.Log.w("musicport", "playlist rewrite failed: " + playlistUri, e);
            return false;
        }
    }

    /**
     * Samsung's MediaProvider numbered play_order from 0; stock MediaStore inserts a member at
     * position play_order - 1, so 0 lands at the front and every batch comes out reversed.
     */
    private static ContentValues oneBasedPlayOrder(Uri uri, ContentValues v) {
        if (v == null || !isPlaylistMembersUri(uri)) return v;
        Integer order = v.getAsInteger("play_order");
        if (order == null) return v;
        ContentValues copy = new ContentValues(v);
        copy.put("play_order", order + 1);
        return copy;
    }

    public static Uri ContentResolver_insert(ContentResolver res, Uri uri, ContentValues values) {
        Uri r;
        try {
            r = res.insert(uri, oneBasedPlayOrder(uri, values));
        } catch (SecurityException e) {
            if (!isMedia(uri)) throw e;
            android.util.Log.w("musicport", "insert denied: " + uri, e);
            return null;
        }
        if (r != null) notifyPlaylists(res, uri);
        return r;
    }

    public static int ContentResolver_bulkInsert(ContentResolver res, Uri uri, ContentValues[] values) {
        if (values != null && isPlaylistMembersUri(uri)) {
            ContentValues[] fixed = new ContentValues[values.length];
            for (int i = 0; i < values.length; i++) fixed[i] = oneBasedPlayOrder(uri, values[i]);
            values = fixed;
        }
        int n;
        try {
            n = res.bulkInsert(uri, values);
        } catch (SecurityException e) {
            if (!isMedia(uri)) throw e;
            android.util.Log.w("musicport", "bulkInsert denied: " + uri, e);
            return 0;
        }
        logWrite("bulkInsert", uri, null, n);
        if (n > 0) notifyPlaylists(res, uri);
        return n;
    }

    public static int ContentResolver_delete(ContentResolver res, Uri uri, String where, String[] args) {
        int n;
        try {
            n = res.delete(uri, where, args);
        } catch (SecurityException e) {
            if (!isMedia(uri)) throw e;
            android.util.Log.w("musicport", "delete denied: " + uri, e);
            return 0;
        }
        logWrite("delete", uri, where, n);
        if (n == 0 && isPlaylistMembersUri(uri)) n = deleteMembersOneByOne(res, uri, where, args);
        if (n > 0) notifyPlaylists(res, uri);
        return n;
    }

    private static final String[] MEDIASTORE_ONLY_FLAGS = {"is_ringtone", "is_alarm", "is_notification"};

    public static int ContentResolver_update(ContentResolver res, Uri uri, ContentValues values,
                                             String where, String[] args) {
        // "Set as" flags tracks via the track URI, which the port points at the app's own table;
        // these columns live in MediaStore (own ids equal MediaStore ids).
        if (values != null && uri != null && OWN_AUTHORITY.equals(uri.getAuthority())) {
            java.util.List<String> seg = uri.getPathSegments();
            ContentValues flags = new ContentValues();
            for (String k : MEDIASTORE_ONLY_FLAGS) {
                if (values.containsKey(k)) flags.put(k, values.getAsString(k));
            }
            if (flags.size() > 0 && seg.size() == 3 && "audio".equals(seg.get(0)) && "media".equals(seg.get(1))) {
                Uri ms = Uri.withAppendedPath(android.provider.MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, seg.get(2));
                int n = 0;
                try {
                    n = res.update(ms, flags, null, null);
                } catch (RuntimeException e) {
                    android.util.Log.w("musicport", "set-as flags failed for " + ms, e);
                }
                logWrite("update", ms, null, n);
                ContentValues rest = new ContentValues(values);
                for (String k : MEDIASTORE_ONLY_FLAGS) rest.remove(k);
                if (rest.size() == 0) return n;
                values = rest;
            }
        }
        int n;
        try {
            n = res.update(uri, values, where, args);
        } catch (SecurityException e) {
            if (!isMedia(uri)) throw e;
            android.util.Log.w("musicport", "update denied: " + uri, e);
            return 0;
        }
        logWrite("update", uri, where, n);
        if (n > 0) notifyPlaylists(res, uri);
        return n;
    }

    // ---- list loaders that still read MediaStore directly (playlists, playlist members) ----
    // Samsung's MediaProvider had extra audio columns; stock MediaStore rejects them, so ask for a
    // NULL stand-in instead (MediaStore allows expressions for legacy-target apps).
    private static final java.util.Set<String> SAMSUNG_ONLY_COLUMNS = new java.util.HashSet<>(
            java.util.Arrays.asList("sampling_rate", "bit_depth", "recently_added_remove_flag",
                    "is_secretbox", "genre_name", "year_name", "is_favorite", "most_played",
                    "recently_played", "title_search_key", "artist_search_key", "album_search_key"));

    public static String[] MediaStore_fixProjection(Uri uri, String[] projection) {
        if (projection == null || uri == null || !"media".equals(uri.getAuthority())) return projection;
        String[] out = null;
        for (int i = 0; i < projection.length; i++) {
            if (projection[i] != null && SAMSUNG_ONLY_COLUMNS.contains(projection[i])) {
                if (out == null) out = projection.clone();
                out[i] = "NULL AS " + projection[i];
            }
        }
        return out == null ? projection : out;
    }

    // ---- own MusicProvider: Samsung MediaProvider's computed columns for grouped views ----
    /**
     * Composer and year lists were views in Samsung's MediaProvider (content://media/.../
     * music_composers, music_years), which today's MediaProvider rejects. Serve them from the
     * app's own provider: group its audio_meta table the same way. Returns null for other URIs.
     */
    public static android.database.Cursor MusicProvider_extraQuery(android.content.ContentProvider provider,
            Uri uri, String[] projection, String selection, String[] selectionArgs, String sortOrder) {
        if (!sIdsRepaired) {
            try {
                java.lang.reflect.Field f = provider.getClass().getDeclaredField("mDB");
                f.setAccessible(true);
                repairIds((android.database.sqlite.SQLiteDatabase) f.get(provider));
            } catch (Exception e) {
                sIdsRepaired = true;
            }
        }
        List<String> seg = uri.getPathSegments();
        if (seg.size() != 2 || !"audio".equals(seg.get(0))) return null;
        String group;
        if ("music_composers".equals(seg.get(1))) group = "composer";
        else if ("music_years".equals(seg.get(1))) group = "year_name";
        else return null;
        try {
            java.lang.reflect.Field f = provider.getClass().getDeclaredField("mDB");
            f.setAccessible(true);
            android.database.sqlite.SQLiteDatabase db = (android.database.sqlite.SQLiteDatabase) f.get(provider);
            if (projection == null) projection = new String[] {"_id", group, "count"};
            StringBuilder cols = new StringBuilder();
            for (String c : projection) {
                if (cols.length() > 0) cols.append(", ");
                if ("count".equals(c) || "number_of_tracks".equals(c)) cols.append("COUNT(*) AS ").append(c);
                else if ("number_of_albums".equals(c)) cols.append("COUNT(DISTINCT album_id) AS ").append(c);
                else if ("_id".equals(c)) cols.append("MIN(_id) AS _id");
                else cols.append(c);
            }
            String where = "is_music=1 AND " + group + " IS NOT NULL AND " + group + " != ''";
            if (selection != null && selection.length() > 0) where += " AND (" + selection + ")";
            String sql = "SELECT " + cols + " FROM (SELECT * FROM audio_meta ORDER BY title_key) WHERE "
                    + where + " GROUP BY " + group
                    + (sortOrder != null && sortOrder.length() > 0 ? " ORDER BY " + sortOrder : "");
            android.database.Cursor c = db.rawQuery(sql, selectionArgs);
            c.setNotificationUri(provider.getContext().getContentResolver(), uri);
            return c;
        } catch (Exception e) {
            android.util.Log.w("musicport", "extraQuery " + uri, e);
            return new android.database.MatrixCursor(projection != null ? projection : new String[] {"_id"});
        }
    }

    public static String[] MusicProvider_fixProjection(Uri uri, String[] projection) {
        if (projection == null || uri == null) return projection;
        java.util.List<String> seg = uri.getPathSegments();
        // audio/albums[/#], audio/artists[/#[/albums]], audio/music_folders and audio/music_genres
        // are GROUP BY queries over audio_meta.
        boolean grouped = seg.size() >= 2 && "audio".equals(seg.get(0))
                && ("albums".equals(seg.get(1)) || "artists".equals(seg.get(1))
                    || "music_folders".equals(seg.get(1)) || "music_genres".equals(seg.get(1)));
        if (!grouped) return projection;
        // Samsung's album list used the album id as row _id (the UI loads album art by it).
        boolean albumList = (seg.size() == 2 && "albums".equals(seg.get(1)))
                || (seg.size() == 4 && "albums".equals(seg.get(3)));      // artists/#/albums
        boolean artistList = seg.size() == 2 && "artists".equals(seg.get(1));
        String[] out = projection.clone();
        for (int i = 0; i < out.length; i++) {
            String c = out[i];
            if (albumList && "_id".equals(c)) out[i] = "album_id AS _id";
            else if (artistList && "_id".equals(c)) out[i] = "artist_id AS _id";
            else if ("artist_count".equals(c)) out[i] = "count(distinct artist) AS artist_count";
            else if ("numsongs".equals(c)) out[i] = "count(*) AS numsongs";
            else if ("number_of_tracks".equals(c)) out[i] = "count(*) AS number_of_tracks";
            else if ("number_of_albums".equals(c)) out[i] = "count(distinct album_id) AS number_of_albums";
            else if ("count".equals(c)) out[i] = "count(*) AS count";
        }
        return out;
    }

    // ---- sync: recompute title/artist/album keys the way the app's search expects ----
    private static Method sKeyFor;

    private static final java.util.Map<Long, Long> sAlbumIds = new java.util.HashMap<>();
    private static final java.util.Map<Long, Long> sArtistIds = new java.util.HashMap<>();

    /** Reload MediaStore's track -> album/artist id maps. */
    private static synchronized boolean loadTrackIds() {
        Context ctx = appContext();
        if (ctx == null) return false;
        try (android.database.Cursor c = ctx.getContentResolver().query(
                android.provider.MediaStore.Audio.Media.EXTERNAL_CONTENT_URI,
                new String[]{"_id", "album_id", "artist_id"}, null, null, null)) {
            sAlbumIds.clear();
            sArtistIds.clear();
            while (c != null && c.moveToNext()) {
                sAlbumIds.put(c.getLong(0), c.getLong(1));
                sArtistIds.put(c.getLong(0), c.getLong(2));
            }
            return true;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** MediaStore album id of a track, from a map refreshed whenever a track is missing. */
    private static synchronized Long albumIdFor(Long trackId) {
        if (trackId == null) return null;
        if (!sAlbumIds.containsKey(trackId) && !loadTrackIds()) return null;
        return sAlbumIds.get(trackId);
    }

    /** MediaStore artist id of a track (64-bit, like album ids). */
    private static synchronized Long artistIdFor(Long trackId) {
        if (trackId == null) return null;
        if (!sArtistIds.containsKey(trackId) && !loadTrackIds()) return null;
        return sArtistIds.get(trackId);
    }

    private static boolean sIdsRepaired;

    /**
     * Libraries synced by earlier builds hold truncated (int) album/artist ids. Rewrite them once
     * per process from MediaStore; cheap (one UPDATE per track, in a transaction).
     */
    private static synchronized void repairIds(android.database.sqlite.SQLiteDatabase db) {
        if (sIdsRepaired || db == null) return;
        sIdsRepaired = true;
        if (!loadTrackIds()) return;
        try {
            db.beginTransaction();
            try {
                for (java.util.Map.Entry<Long, Long> e : sAlbumIds.entrySet()) {
                    Long artist = sArtistIds.get(e.getKey());
                    db.execSQL("UPDATE audio_meta SET album_id=?, album_group_id=?, artist_id=?, artist_group_id=? "
                            + "WHERE source_id=? AND (album_id IS NOT ? OR artist_id IS NOT ?)",
                            new Object[]{e.getValue(), e.getValue(), artist, artist, e.getKey(), e.getValue(), artist});
                }
                db.setTransactionSuccessful();
            } finally {
                db.endTransaction();
            }
        } catch (RuntimeException e) {
            android.util.Log.w("musicport", "repairIds", e);
        }
    }

    /**
     * Much of the app keeps album ids in an int; MediaStore's are 64-bit. Map a truncated id back
     * to the real album id before loading art (an id that's already real is returned as is).
     */
    public static synchronized long Album_fullId(long id) {
        for (int pass = 0; pass < 2; pass++) {
            for (Long album : sAlbumIds.values()) {
                if (album == id) return id;
            }
            for (Long album : sAlbumIds.values()) {
                if ((int) (long) album == (int) id) return album;
            }
            if (pass == 0) loadTrackIds();
        }
        return id;
    }

    public static void Media_fixKeys(ContentValues v) {
        try {
            if (sKeyFor == null) {
                sKeyFor = Class.forName("com.samsung.musicplus.provider.SecDatabaseUtils")
                        .getMethod("keyFor", String.class);
            }
            // Keep the own row id equal to MediaStore's: playlists and their members live in
            // MediaStore and refer to tracks by MediaStore id, as on the original device.
            if (v.containsKey("source_id") && !v.containsKey("_id")) {
                v.put("_id", v.getAsLong("source_id"));
            }
            // The app reads MediaStore's album_id with getInt(), but album ids are 64-bit hashes
            // on current Android; truncated ids find no album art. Store the real one.
            if (v.containsKey("source_id") && v.containsKey("album_id")) {
                Long album = albumIdFor(v.getAsLong("source_id"));
                if (album != null) {
                    v.put("album_id", album);
                    if (v.containsKey("album_group_id")) v.put("album_group_id", album);
                }
                Long artist = artistIdFor(v.getAsLong("source_id"));
                if (artist != null && v.containsKey("artist_id")) {
                    v.put("artist_id", artist);
                    if (v.containsKey("artist_group_id")) v.put("artist_group_id", artist);
                }
            }
            String[][] pairs = {{"title", "title_key"}, {"artist", "artist_key"}, {"album", "album_key"}};
            for (String[] p : pairs) {
                if (v.containsKey(p[0])) {
                    v.put(p[1], (String) sKeyFor.invoke(null, v.getAsString(p[0])));
                }
            }
        } catch (Throwable ignored) {
        }
    }

    // ---- android.os.SystemProperties (hidden; greylisted getters via reflection) ----
    private static Method sGet;

    private static String sysprop(String key) {
        try {
            if (sGet == null) {
                sGet = Class.forName("android.os.SystemProperties").getMethod("get", String.class);
            }
            Object v = sGet.invoke(null, key);
            return v == null ? "" : (String) v;
        } catch (Throwable t) {
            return "";
        }
    }

    public static String SystemProperties_get(String key) { return sysprop(key); }

    public static String SystemProperties_get(String key, String def) {
        String v = sysprop(key);
        return v.isEmpty() ? def : v;
    }

    public static boolean SystemProperties_getBoolean(String key, boolean def) {
        String v = sysprop(key);
        if (v.isEmpty()) return def;
        if (v.equals("1") || v.equalsIgnoreCase("true") || v.equalsIgnoreCase("y")
                || v.equalsIgnoreCase("yes") || v.equalsIgnoreCase("on")) return true;
        if (v.equals("0") || v.equalsIgnoreCase("false") || v.equalsIgnoreCase("n")
                || v.equalsIgnoreCase("no") || v.equalsIgnoreCase("off")) return false;
        return def;
    }

    public static int SystemProperties_getInt(String key, int def) {
        try { return Integer.parseInt(sysprop(key)); } catch (Throwable t) { return def; }
    }

    public static long SystemProperties_getLong(String key, long def) {
        try { return Long.parseLong(sysprop(key)); } catch (Throwable t) { return def; }
    }

    public static void SystemProperties_set(String key, String val) {}
}
