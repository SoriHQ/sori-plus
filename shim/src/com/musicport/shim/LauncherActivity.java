package com.musicport.shim;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.ComponentName;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.IntentSender;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.provider.MediaStore;
import android.provider.Settings;
import android.widget.Toast;

import java.util.ArrayList;

/**
 * Launcher entry point added by the port: the original (API 18) app never asks for runtime
 * permissions, so request storage access first, then hand off to the real main activity.
 */
public class LauncherActivity extends Activity {
    private static final int REQ = 1;
    private static final int REQ_RECLAIM = 2;
    private static final String FAVORITES = "FavoriteList#328795!432@1341";
    private static final String NOW_PLAYING = "now playing list 0123456789";
    /** Favourite track ids saved from an orphaned favourites playlist while it is being replaced. */
    private long[] mSavedFavorites;
    private static final String MAIN = "com.samsung.musicplus.MusicMainActivity";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // Apps targeting < API 33 can't request POST_NOTIFICATIONS themselves; Android shows the
        // prompt once the app owns a notification channel, so create one up front.
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            NotificationManager nm = getSystemService(NotificationManager.class);
            if (nm != null && nm.getNotificationChannel("playback") == null) {
                nm.createNotificationChannel(new NotificationChannel(
                        "playback", "Playback", NotificationManager.IMPORTANCE_LOW));
            }
        }
        if (checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE)
                == PackageManager.PERMISSION_GRANTED
                && checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE)
                == PackageManager.PERMISSION_GRANTED) {
            reclaimInternalPlaylists();
        } else {
            requestPermissions(new String[]{
                    Manifest.permission.READ_EXTERNAL_STORAGE,
                    // Same group as READ, so no extra prompt; needed to edit the app's own
                    // playlist files (stock MediaStore won't remove/reorder members for us).
                    Manifest.permission.WRITE_EXTERNAL_STORAGE,
                    Manifest.permission.READ_PHONE_STATE}, REQ);
        }
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] results) {
        if (checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE)
                == PackageManager.PERMISSION_GRANTED) {
            reclaimInternalPlaylists();
        } else {
            Toast.makeText(this, "Music needs access to your audio files.", Toast.LENGTH_LONG).show();
            finish();
        }
    }

    /**
     * The app keeps its favourites and now-playing queue as MediaStore playlists. Android 11+ lets an
     * app change only the media it owns, and an uninstall orphans them, so after a reinstall the app
     * would crash each time it updates them. Ask (system dialog) to delete orphaned copies, keeping
     * the favourite tracks, and recreate them owned by this install.
     */
    private void reclaimInternalPlaylists() {
        if (android.os.Build.VERSION.SDK_INT < 30) {
            maybeAskNotifications();
            return;
        }
        ContentResolver res = getContentResolver();
        ArrayList<Uri> stale = new ArrayList<>();
        try (Cursor c = res.query(MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI,
                new String[]{"_id", "name"}, "name IN (?, ?)", new String[]{FAVORITES, NOW_PLAYING}, null)) {
            while (c != null && c.moveToNext()) {
                long id = c.getLong(0);
                String name = c.getString(1);
                Uri uri = MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI.buildUpon()
                        .appendPath(String.valueOf(id)).build();
                if (isWritable(res, uri, name)) continue;
                stale.add(uri);
                if (FAVORITES.equals(name)) mSavedFavorites = members(res, id);
            }
        } catch (RuntimeException e) {
            stale.clear();
        }
        if (stale.isEmpty()) {
            maybeAskNotifications();
            return;
        }
        try {
            IntentSender sender = MediaStore.createDeleteRequest(res, stale).getIntentSender();
            Toast.makeText(this, "Allow Music to replace its old favourites and queue playlists.",
                    Toast.LENGTH_LONG).show();
            startIntentSenderForResult(sender, REQ_RECLAIM, null, 0, 0, 0);
        } catch (Exception e) {
            maybeAskNotifications();
        }
    }

    private static boolean isWritable(ContentResolver res, Uri uri, String name) {
        ContentValues v = new ContentValues();
        v.put("name", name);
        try {
            res.update(uri, v, null, null);
            return true;
        } catch (SecurityException e) {
            return false;
        } catch (RuntimeException e) {
            return true; // some other failure: leave it alone
        }
    }

    private static long[] members(ContentResolver res, long playlistId) {
        try (Cursor c = res.query(MediaStore.Audio.Playlists.Members.getContentUri("external", playlistId),
                new String[]{"audio_id"}, null, null, "play_order")) {
            if (c == null) return null;
            long[] ids = new long[c.getCount()];
            for (int i = 0; c.moveToNext(); i++) ids[i] = c.getLong(0);
            return ids;
        } catch (RuntimeException e) {
            return null;
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        if (requestCode != REQ_RECLAIM) {
            super.onActivityResult(requestCode, resultCode, data);
            return;
        }
        if (resultCode == RESULT_OK && mSavedFavorites != null && mSavedFavorites.length > 0) {
            // Recreate the favourites list now so its tracks survive; the app recreates the
            // now-playing list (and an empty favourites list) by itself when missing.
            try {
                ContentResolver res = getContentResolver();
                ContentValues v = new ContentValues();
                v.put("name", FAVORITES);
                Uri pl = res.insert(MediaStore.Audio.Playlists.EXTERNAL_CONTENT_URI, v);
                if (pl != null) {
                    long id = Long.parseLong(pl.getLastPathSegment());
                    ContentValues[] rows = new ContentValues[mSavedFavorites.length];
                    for (int i = 0; i < rows.length; i++) {
                        rows[i] = new ContentValues();
                        rows[i].put("audio_id", mSavedFavorites[i]);
                        rows[i].put("play_order", i + 1);
                    }
                    res.bulkInsert(MediaStore.Audio.Playlists.Members.getContentUri("external", id), rows);
                }
            } catch (RuntimeException ignored) {
            }
        }
        maybeAskNotifications();
    }

    /** Ask once to enable notifications (playback controls); Android won't prompt this old-target app itself. */
    private void maybeAskNotifications() {
        SharedPreferences prefs = getSharedPreferences("musicport", MODE_PRIVATE);
        NotificationManager nm = getSystemService(NotificationManager.class);
        if (android.os.Build.VERSION.SDK_INT < 33 || nm == null || nm.areNotificationsEnabled()
                || prefs.getBoolean("asked_notifications", false)) {
            launchMain();
            return;
        }
        prefs.edit().putBoolean("asked_notifications", true).apply();
        new AlertDialog.Builder(this)
                .setTitle("Show playback controls?")
                .setMessage("Music shows its controls in a notification. Turn on notifications for Music in the next screen.")
                .setPositiveButton("Open settings", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int w) {
                        launchMain();
                        Intent s = new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS);
                        s.putExtra(Settings.EXTRA_APP_PACKAGE, getPackageName());
                        s.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                        try { startActivity(s); } catch (RuntimeException ignored) { }
                    }
                })
                .setNegativeButton("Not now", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int w) { launchMain(); }
                })
                .setOnCancelListener(new DialogInterface.OnCancelListener() {
                    @Override public void onCancel(DialogInterface d) { launchMain(); }
                })
                .show();
    }

    private void launchMain() {
        // The app keeps its own copy of the library (MusicProvider). It normally re-syncs only when
        // MediaStore changes; ask for a sync on every launch so songs added while it was not running
        // (or before first launch) show up. scan_type 1 == "sync from MediaStore" (init or diff).
        try {
            Intent sync = new Intent();
            sync.setClassName(this, "com.samsung.musicplus.provider.MusicSyncService");
            sync.putExtra("scan_type", 1);
            startService(sync);
        } catch (RuntimeException ignored) {
        }
        Intent i = new Intent(Intent.ACTION_MAIN);
        i.addCategory(Intent.CATEGORY_DEFAULT);
        i.setComponent(new ComponentName(this, MAIN));
        i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        startActivity(i);
        finish();
    }
}
