package com.musicport.shim;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.media.MediaMetadata;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.KeyEvent;

/**
 * Replaces the app's RemoteControlClient / registerMediaButtonEventReceiver plumbing, which no
 * longer delivers media keys on modern Android, with a real MediaSession. Keys and transport
 * controls are forwarded as ACTION_MEDIA_BUTTON broadcasts to the app's own MediaButtonReceiver,
 * so the original playback logic stays in charge. RCC state/metadata calls are mirrored here.
 */
public final class MediaBridge {
    private static MediaSession sSession;
    private static ComponentName sReceiver;
    private static MediaMetadata.Builder sMeta = new MediaMetadata.Builder();
    private static int sState = PlaybackState.STATE_NONE;
    private static long sPosition = PlaybackState.PLAYBACK_POSITION_UNKNOWN;
    private static float sSpeed = 1f;

    private static final long ACTIONS = PlaybackState.ACTION_PLAY | PlaybackState.ACTION_PAUSE
            | PlaybackState.ACTION_PLAY_PAUSE | PlaybackState.ACTION_STOP
            | PlaybackState.ACTION_SKIP_TO_NEXT | PlaybackState.ACTION_SKIP_TO_PREVIOUS
            | PlaybackState.ACTION_FAST_FORWARD | PlaybackState.ACTION_REWIND;

    private MediaBridge() {}

    static Context context() {
        try {
            return (Context) Class.forName("android.app.ActivityThread")
                    .getMethod("currentApplication").invoke(null);
        } catch (Throwable t) {
            return null;
        }
    }

    static synchronized MediaSession session() {
        if (sSession == null) {
            Context c = context();
            if (c == null) return null;
            sSession = new MediaSession(c, "MusicLegacy");
            sSession.setFlags(MediaSession.FLAG_HANDLES_MEDIA_BUTTONS
                    | MediaSession.FLAG_HANDLES_TRANSPORT_CONTROLS);
            sSession.setCallback(new Callback(), new Handler(Looper.getMainLooper()));
            pushState();
        }
        return sSession;
    }

    static synchronized void setReceiver(ComponentName cn) {
        sReceiver = cn;
        MediaSession s = session();
        if (s != null) s.setActive(true);
    }

    static synchronized void setActive(boolean active) {
        MediaSession s = active ? session() : sSession;
        if (s != null) s.setActive(active);
    }

    // ---- RemoteControlClient mirroring ----
    static synchronized void setState(int rccState, long position, float speed) {
        sState = mapState(rccState);
        sPosition = position;
        sSpeed = speed;
        pushState();
    }

    static synchronized void clearMetadata() {
        sMeta = new MediaMetadata.Builder();
    }

    static synchronized void putString(int key, String value) {
        String k = stringKey(key);
        if (k != null) sMeta.putString(k, value);
    }

    static synchronized void putLong(int key, long value) {
        String k = longKey(key);
        if (k != null) sMeta.putLong(k, value);
    }

    static synchronized void putBitmap(int key, Bitmap bmp) {
        if (key != 100) return; // MetadataEditor.BITMAP_KEY_ARTWORK
        if (bmp != null && !bmp.isRecycled()) {
            int max = Math.max(bmp.getWidth(), bmp.getHeight());
            if (max > 320) { // keep the binder transaction small
                float f = 320f / max;
                bmp = Bitmap.createScaledBitmap(bmp, Math.max(1, (int) (bmp.getWidth() * f)),
                        Math.max(1, (int) (bmp.getHeight() * f)), true);
            }
        } else {
            bmp = null;
        }
        sMeta.putBitmap(MediaMetadata.METADATA_KEY_ART, bmp);
        sMeta.putBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART, bmp);
    }

    static synchronized void applyMetadata() {
        MediaSession s = session();
        if (s == null) return;
        try {
            s.setMetadata(sMeta.build());
        } catch (RuntimeException ignored) {
        }
    }

    private static void pushState() {
        if (sSession == null) return;
        PlaybackState.Builder b = new PlaybackState.Builder().setActions(ACTIONS);
        b.setState(sState, sPosition, sSpeed, SystemClock.elapsedRealtime());
        sSession.setPlaybackState(b.build());
    }

    /** RemoteControlClient.PLAYSTATE_* -> PlaybackState.STATE_*. */
    private static int mapState(int s) {
        switch (s) {
            case 1: return PlaybackState.STATE_STOPPED;
            case 2: return PlaybackState.STATE_PAUSED;
            case 3: return PlaybackState.STATE_PLAYING;
            case 4: return PlaybackState.STATE_FAST_FORWARDING;
            case 5: return PlaybackState.STATE_REWINDING;
            case 6: return PlaybackState.STATE_SKIPPING_TO_NEXT;
            case 7: return PlaybackState.STATE_SKIPPING_TO_PREVIOUS;
            case 8: return PlaybackState.STATE_BUFFERING;
            case 9: return PlaybackState.STATE_ERROR;
            default: return PlaybackState.STATE_NONE;
        }
    }

    /** MediaMetadataRetriever.METADATA_KEY_* (used by MetadataEditor) -> MediaMetadata keys. */
    private static String stringKey(int k) {
        switch (k) {
            case 1: return MediaMetadata.METADATA_KEY_ALBUM;
            case 2: return MediaMetadata.METADATA_KEY_ARTIST;
            case 3: return MediaMetadata.METADATA_KEY_AUTHOR;
            case 4: return MediaMetadata.METADATA_KEY_COMPOSER;
            case 5: return MediaMetadata.METADATA_KEY_DATE;
            case 6: return MediaMetadata.METADATA_KEY_GENRE;
            case 7: return MediaMetadata.METADATA_KEY_TITLE;
            case 11: return MediaMetadata.METADATA_KEY_WRITER;
            case 13: return MediaMetadata.METADATA_KEY_ALBUM_ARTIST;
            default: return null;
        }
    }

    private static String longKey(int k) {
        switch (k) {
            case 0: return MediaMetadata.METADATA_KEY_TRACK_NUMBER;
            case 8: return MediaMetadata.METADATA_KEY_YEAR;
            case 9: return MediaMetadata.METADATA_KEY_DURATION;
            case 10: return MediaMetadata.METADATA_KEY_NUM_TRACKS;
            case 14: return MediaMetadata.METADATA_KEY_DISC_NUMBER;
            default: return null;
        }
    }

    // ---- key forwarding ----
    static void forward(KeyEvent ke) {
        Context c = context();
        ComponentName cn = sReceiver;
        if (c == null || cn == null || ke == null) return;
        Intent i = new Intent(Intent.ACTION_MEDIA_BUTTON);
        i.setComponent(cn);
        i.putExtra(Intent.EXTRA_KEY_EVENT, ke);
        c.sendBroadcast(i);
    }

    static void tap(int keyCode) {
        long now = SystemClock.uptimeMillis();
        forward(new KeyEvent(now, now, KeyEvent.ACTION_DOWN, keyCode, 0));
        forward(new KeyEvent(now, now, KeyEvent.ACTION_UP, keyCode, 0));
    }

    private static final class Callback extends MediaSession.Callback {
        @Override
        public boolean onMediaButtonEvent(Intent mediaButtonIntent) {
            KeyEvent ke = mediaButtonIntent.getParcelableExtra(Intent.EXTRA_KEY_EVENT);
            if (ke == null) return false;
            forward(ke);
            return true;
        }

        @Override public void onPlay() { tap(KeyEvent.KEYCODE_MEDIA_PLAY); }
        @Override public void onPause() { tap(KeyEvent.KEYCODE_MEDIA_PAUSE); }
        @Override public void onStop() { tap(KeyEvent.KEYCODE_MEDIA_STOP); }
        @Override public void onSkipToNext() { tap(KeyEvent.KEYCODE_MEDIA_NEXT); }
        @Override public void onSkipToPrevious() { tap(KeyEvent.KEYCODE_MEDIA_PREVIOUS); }
        @Override public void onFastForward() { tap(KeyEvent.KEYCODE_MEDIA_FAST_FORWARD); }
        @Override public void onRewind() { tap(KeyEvent.KEYCODE_MEDIA_REWIND); }
    }
}
