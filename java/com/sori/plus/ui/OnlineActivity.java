package com.sori.plus.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import com.sori.plus.Downloads;
import com.sori.plus.Importer;
import com.sori.plus.Library;
import com.sori.plus.Streaming;
import com.sori.plus.yt.Yt;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * YouTube Music search (opened by the app's search button). Songs: tap to play a song followed
 * by its radio, long-press to save or download. Albums: tap to open the album page (play,
 * shuffle, save, download; tap a song to play the album from it). The menu holds WARP, imports
 * and downloads.
 */
public class OnlineActivity extends Activity {
    private static final int BG = 0xff121212, TEXT = 0xfff5f5f5, SUB = 0xff9eabb5, ACCENT = 0xff33b5e5;
    private static final int MENU_WARP = 1, MENU_DOWNLOAD_ALL = 2, MENU_DELETE_DOWNLOADS = 3,
            MENU_IMPORT_LINK = 4, MENU_SIGN_IN = 5, MENU_IMPORT_LIBRARY = 6;

    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService work = Executors.newSingleThreadExecutor();
    private final ExecutorService images = Executors.newFixedThreadPool(4);
    private final LruCache<String, Bitmap> thumbs = new LruCache<String, Bitmap>(80);
    private final Yt yt = new Yt(null); // catalogue goes direct (YouTube Music hides songs from WARP)
    private final List<Yt.Track> results = new ArrayList<Yt.Track>();
    private final List<Yt.Album> albums = new ArrayList<Yt.Album>();
    private static final int SONGS = 0, ALBUMS = 1, ALBUM = 2;
    private int mode = SONGS;
    private Yt.Album openAlbum;
    private String lastQuery;
    private TextView songsTab, albumsTab;
    private ListView list;
    private View albumHeader;
    private ImageView headerArt;
    private TextView headerTitle, headerSub;
    private EditText query;
    private TextView status;
    private ProgressBar busy;
    private Adapter adapter;
    private int searchSerial;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        setTitle("YouTube Music");
        yt.setCookie(Importer.cookie(this));
        if (getActionBar() != null) getActionBar().setDisplayHomeAsUpEnabled(true);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(BG);

        query = new EditText(this);
        query.setHint("Search, or paste a playlist link");
        query.setTextColor(TEXT);
        query.setHintTextColor(SUB);
        query.setSingleLine(true);
        query.setImeOptions(EditorInfo.IME_ACTION_SEARCH);
        query.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
        query.setOnEditorActionListener(new TextView.OnEditorActionListener() {
            public boolean onEditorAction(TextView v, int action, KeyEvent e) {
                search(v.getText().toString());
                return true;
            }
        });
        LinearLayout.LayoutParams qp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        qp.setMargins(dp(12), dp(8), dp(12), 0);
        root.addView(query, qp);

        LinearLayout tabs = new LinearLayout(this);
        tabs.setPadding(dp(12), dp(4), dp(12), 0);
        songsTab = tab("Songs", SONGS);
        albumsTab = tab("Albums", ALBUMS);
        tabs.addView(songsTab);
        tabs.addView(albumsTab);
        root.addView(tabs);

        LinearLayout statusRow = new LinearLayout(this);
        statusRow.setGravity(Gravity.CENTER_VERTICAL);
        busy = new ProgressBar(this, null, android.R.attr.progressBarStyleSmall);
        busy.setVisibility(View.GONE);
        statusRow.addView(busy, new LinearLayout.LayoutParams(dp(20), dp(20)));
        status = new TextView(this);
        status.setTextColor(SUB);
        status.setPadding(dp(8), 0, 0, 0);
        status.setText("Tap a song to play it and its radio, or an album to open it. Long-press for more.");
        statusRow.addView(status);
        statusRow.setPadding(dp(16), dp(8), dp(16), dp(8));
        root.addView(statusRow);

        list = new ListView(this);
        list.setDivider(null);
        albumHeader = buildAlbumHeader();
        adapter = new Adapter();
        list.setAdapter(adapter);
        list.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            public void onItemClick(AdapterView<?> p, View v, int pos, long id) {
                Object o = p.getItemAtPosition(pos);
                if (o instanceof Yt.Album) open((Yt.Album) o);
                else if (o instanceof Yt.Track && mode == ALBUM) playAlbum(openAlbum, openAlbum.tracks.indexOf(o), false);
                else if (o instanceof Yt.Track) play((Yt.Track) o);
            }
        });
        list.setOnItemLongClickListener(new AdapterView.OnItemLongClickListener() {
            public boolean onItemLongClick(AdapterView<?> p, View v, int pos, long id) {
                Object o = p.getItemAtPosition(pos);
                if (o instanceof Yt.Album) albumActions((Yt.Album) o);
                else if (o instanceof Yt.Track) actions((Yt.Track) o);
                return o != null;
            }
        });
        updateTabs();
        root.addView(list, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        setContentView(root);

        work.execute(new Runnable() {
            public void run() {
                Library.hideLocal(getApplicationContext());
            }
        });
        query.requestFocus();
    }

    @Override
    protected void onDestroy() {
        work.shutdownNow();
        images.shutdownNow();
        super.onDestroy();
    }

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        MenuItem w = menu.add(0, MENU_WARP, 0, "Use Cloudflare WARP");
        w.setCheckable(true);
        w.setChecked(Streaming.warpEnabled(this));
        menu.add(0, MENU_IMPORT_LINK, 0, "Import playlist link…");
        menu.add(0, MENU_IMPORT_LIBRARY, 0, "Import my library");
        menu.add(0, MENU_SIGN_IN, 0, yt.signedIn() ? "Sign out of YouTube Music" : "Sign in to YouTube Music…");
        menu.add(0, MENU_DOWNLOAD_ALL, 0, "Download all saved songs");
        menu.add(0, MENU_DELETE_DOWNLOADS, 0, "Delete downloads");
        return true;
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem item) {
        if (item.getItemId() == android.R.id.home) {
            onBackPressed();
            return true;
        }
        if (item.getItemId() == MENU_WARP) {
            boolean on = !item.isChecked();
            item.setChecked(on);
            Streaming.setWarpEnabled(this, on);
            toast(on ? "WARP on: songs YouTube refuses through WARP play directly" : "WARP off: streaming directly");
            return true;
        }
        if (item.getItemId() == MENU_IMPORT_LINK) {
            ask("Import playlist", "Paste a YouTube or YouTube Music playlist link", false, new Answer() {
                public void got(String text) {
                    runImport(java.util.Collections.singletonList(text));
                }
            });
            return true;
        }
        if (item.getItemId() == MENU_SIGN_IN) {
            if (yt.signedIn()) {
                setCookie(null);
                toast("Signed out");
            } else {
                signIn();
            }
            return true;
        }
        if (item.getItemId() == MENU_IMPORT_LIBRARY) {
            if (!yt.signedIn()) signIn();
            else importLibrary();
            return true;
        }
        if (item.getItemId() == MENU_DOWNLOAD_ALL) {
            final Context app = getApplicationContext();
            work.execute(new Runnable() {
                public void run() {
                    final int n = Downloads.enqueue(app, Downloads.librarySongs(app));
                    main.post(new Runnable() {
                        public void run() {
                            toast(n == 0 ? "All saved songs are already downloaded" : "Downloading " + n + (n == 1 ? " song" : " songs"));
                        }
                    });
                }
            });
            return true;
        }
        if (item.getItemId() == MENU_DELETE_DOWNLOADS) {
            final long mb = Downloads.size(this) >> 20;
            new AlertDialog.Builder(this)
                    .setTitle("Delete downloads?")
                    .setMessage("Offline copies use " + mb + " MB. Songs stay in your library and stream again.")
                    .setPositiveButton("Delete", new DialogInterface.OnClickListener() {
                        public void onClick(DialogInterface d, int w) {
                            toast("Deleted " + Downloads.deleteAll(OnlineActivity.this) + " downloads");
                        }
                    })
                    .setNegativeButton(android.R.string.cancel, null)
                    .show();
            return true;
        }
        return super.onOptionsItemSelected(item);
    }

    private interface Answer {
        void got(String text);
    }

    private void ask(String title, String hint, boolean multiLine, final Answer a) {
        final EditText in = new EditText(this);
        in.setHint(hint);
        in.setSingleLine(!multiLine);
        if (multiLine) in.setMaxLines(4);
        int pad = (int) (20 * getResources().getDisplayMetrics().density);
        LinearLayout box = new LinearLayout(this);
        box.setPadding(pad, pad / 2, pad, 0);
        box.addView(in, new LinearLayout.LayoutParams(-1, -2));
        new AlertDialog.Builder(this).setTitle(title).setView(box)
                .setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        String t = in.getText().toString().trim();
                        if (!t.isEmpty()) a.got(t);
                    }
                })
                .setNegativeButton(android.R.string.cancel, null).show();
    }

    private void signIn() {
        new AlertDialog.Builder(this).setTitle("Sign in to YouTube Music")
                .setMessage("To import your liked songs and saved playlists, sign in to music.youtube.com in a desktop "
                        + "browser, open the developer tools (F12) → Network, reload, pick any request to music.youtube.com "
                        + "and copy the value of its Cookie request header. Paste it on the next screen.\n\n"
                        + "It is stored only on this phone, in the app's private storage, and only sent to YouTube Music "
                        + "when browsing your library. Signing out deletes it.")
                .setPositiveButton("Paste cookie", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        ask("Cookie header", "SAPISID=…; __Secure-3PAPISID=…; …", true, new Answer() {
                            public void got(String text) {
                                if (!text.contains("SAPISID=")) {
                                    toast("That cookie has no SAPISID: copy it from a signed-in music.youtube.com tab");
                                    return;
                                }
                                setCookie(text);
                                importLibrary();
                            }
                        });
                    }
                })
                .setNegativeButton(android.R.string.cancel, null).show();
    }

    private void setCookie(String c) {
        try {
            Importer.setCookie(this, c);
        } catch (Exception e) {
            toast("Couldn't save the cookie: " + e.getMessage());
        }
        yt.setCookie(c);
        invalidateOptionsMenu();
    }

    private void importLibrary() {
        setBusy(true, "Reading your library…");
        work.execute(new Runnable() {
            public void run() {
                try {
                    final List<String[]> lists = yt.libraryPlaylists();
                    main.post(new Runnable() {
                        public void run() {
                            setBusy(false, lists.size() + " playlists in your library");
                            final CharSequence[] names = new CharSequence[lists.size()];
                            final boolean[] picked = new boolean[lists.size()];
                            for (int i = 0; i < names.length; i++) {
                                names[i] = lists.get(i)[1];
                                picked[i] = true;
                            }
                            new AlertDialog.Builder(OnlineActivity.this).setTitle("Import playlists")
                                    .setMultiChoiceItems(names, picked, new DialogInterface.OnMultiChoiceClickListener() {
                                        public void onClick(DialogInterface d, int which, boolean on) {
                                            picked[which] = on;
                                        }
                                    })
                                    .setPositiveButton("Import", new DialogInterface.OnClickListener() {
                                        public void onClick(DialogInterface d, int w) {
                                            List<String> ids = new ArrayList<String>();
                                            for (int i = 0; i < picked.length; i++) if (picked[i]) ids.add(lists.get(i)[0]);
                                            runImport(ids);
                                        }
                                    })
                                    .setNegativeButton(android.R.string.cancel, null).show();
                        }
                    });
                } catch (final Exception e) {
                    android.util.Log.w("sori+", "library", e);
                    main.post(new Runnable() {
                        public void run() {
                            setBusy(false, "Couldn't read your library: " + e.getMessage() + " (the cookie may have expired; sign in again)");
                        }
                    });
                }
            }
        });
    }

    private void runImport(final List<String> playlists) {
        final Context app = getApplicationContext();
        setBusy(true, "Importing…");
        work.execute(new Runnable() {
            public void run() {
                int songs = 0, lists = 0;
                String error = null;
                for (String id : playlists) {
                    try {
                        songs += Importer.importPlaylist(app, yt, id, new Importer.Progress() {
                            public void update(final String text) {
                                main.post(new Runnable() {
                                    public void run() {
                                        setBusy(true, text);
                                    }
                                });
                            }
                        });
                        lists++;
                    } catch (Exception e) {
                        android.util.Log.w("sori+", "import " + id, e);
                        error = e.getMessage();
                    }
                }
                final String msg = lists == 0 ? "Import failed: " + error
                        : "Imported " + lists + (lists == 1 ? " playlist, " : " playlists, ") + songs + " songs"
                        + (error != null ? " (some failed: " + error + ")" : "");
                main.post(new Runnable() {
                    public void run() {
                        setBusy(false, msg);
                        toast(msg);
                    }
                });
            }
        });
    }

    private void download(final List<Yt.Track> tracks) {
        final Context app = getApplicationContext();
        work.execute(new Runnable() {
            public void run() {
                final int n = Downloads.enqueue(app, tracks);
                main.post(new Runnable() {
                    public void run() {
                        toast(n == 0 ? "Already downloaded" : "Downloading " + n + (n == 1 ? " song" : " songs"));
                    }
                });
            }
        });
    }

    private void search(final String q) {
        if (TextUtils.isEmpty(q.trim())) return;
        // A pasted playlist link imports the playlist.
        if (q.contains("list=") || q.trim().matches("(PL|OLAK5uy_|RDCLAK|VLPL)[A-Za-z0-9_-]{10,}")) {
            InputMethodManager k = (InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE);
            k.hideSoftInputFromWindow(query.getWindowToken(), 0);
            runImport(java.util.Collections.singletonList(q.trim()));
            return;
        }
        InputMethodManager imm = (InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE);
        imm.hideSoftInputFromWindow(query.getWindowToken(), 0);
        final int serial = ++searchSerial;
        lastQuery = q.trim();
        if (mode == ALBUM) showMode(ALBUMS);
        final boolean forAlbums = mode == ALBUMS;
        setBusy(true, "Searching…");
        work.execute(new Runnable() {
            public void run() {
                try {
                    final List<Yt.Track> songs = forAlbums ? null : yt.search(lastQuery);
                    final List<Yt.Album> found = forAlbums ? yt.searchAlbums(lastQuery) : null;
                    main.post(new Runnable() {
                        public void run() {
                            if (serial != searchSerial) return;
                            if (forAlbums) {
                                albums.clear();
                                albums.addAll(found);
                                setBusy(false, found.isEmpty() ? "No albums found" : found.size() + " albums");
                            } else {
                                results.clear();
                                results.addAll(songs);
                                setBusy(false, songs.isEmpty() ? "No songs found" : songs.size() + " songs");
                            }
                            adapter.notifyDataSetChanged();
                            list.setSelection(0);
                        }
                    });
                } catch (final Exception e) {
                    fail(e);
                }
            }
        });
    }

    // ---- albums ----

    private TextView tab(String label, final int m) {
        TextView t = new TextView(this);
        t.setText(label);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
        t.setPadding(dp(14), dp(8), dp(14), dp(8));
        t.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (mode == m) return;
                showMode(m);
                // Re-run the search for the other category when it has no results for it yet.
                if (lastQuery != null && (m == SONGS ? results.isEmpty() : albums.isEmpty())) search(lastQuery);
                else if (lastQuery != null) setBusy(false, m == SONGS ? results.size() + " songs" : albums.size() + " albums");
            }
        });
        return t;
    }

    private void showMode(int m) {
        if (mode == ALBUM && m != ALBUM) list.removeHeaderView(albumHeader);
        if (m == ALBUM && mode != ALBUM) list.addHeaderView(albumHeader, null, false);
        mode = m;
        updateTabs();
        adapter.notifyDataSetChanged();
    }

    private void updateTabs() {
        boolean albumsOn = mode != SONGS;
        songsTab.setTextColor(albumsOn ? SUB : ACCENT);
        albumsTab.setTextColor(albumsOn ? ACCENT : SUB);
        songsTab.setTypeface(null, albumsOn ? android.graphics.Typeface.NORMAL : android.graphics.Typeface.BOLD);
        albumsTab.setTypeface(null, albumsOn ? android.graphics.Typeface.BOLD : android.graphics.Typeface.NORMAL);
    }

    @Override
    public void onBackPressed() {
        if (mode == ALBUM) {
            showMode(ALBUMS);
            setBusy(false, albums.size() + " albums");
            return;
        }
        super.onBackPressed();
    }

    private View buildAlbumHeader() {
        LinearLayout h = new LinearLayout(this);
        h.setOrientation(LinearLayout.VERTICAL);
        h.setPadding(dp(16), dp(8), dp(16), dp(8));
        LinearLayout top = new LinearLayout(this);
        top.setGravity(Gravity.CENTER_VERTICAL);
        headerArt = new ImageView(this);
        headerArt.setScaleType(ImageView.ScaleType.CENTER_CROP);
        headerArt.setBackgroundColor(0xff2a2a2a);
        top.addView(headerArt, new LinearLayout.LayoutParams(dp(112), dp(112)));
        LinearLayout texts = new LinearLayout(this);
        texts.setOrientation(LinearLayout.VERTICAL);
        texts.setPadding(dp(14), 0, 0, 0);
        headerTitle = new TextView(this);
        headerTitle.setTextColor(TEXT);
        headerTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20);
        headerTitle.setMaxLines(3);
        headerTitle.setEllipsize(TextUtils.TruncateAt.END);
        headerSub = new TextView(this);
        headerSub.setTextColor(ACCENT);
        headerSub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        headerSub.setPadding(0, dp(4), 0, 0);
        texts.addView(headerTitle);
        texts.addView(headerSub);
        top.addView(texts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        h.addView(top);
        LinearLayout buttons = new LinearLayout(this);
        buttons.setPadding(0, dp(10), 0, 0);
        String[] labels = {"Play", "Shuffle", "Save", "Download"};
        for (int i = 0; i < labels.length; i++) {
            final int which = i;
            TextView b = new TextView(this);
            b.setText(labels[i]);
            b.setTextColor(i == 0 ? 0xff000000 : ACCENT);
            b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
            b.setGravity(Gravity.CENTER);
            b.setPadding(0, dp(9), 0, dp(9));
            android.graphics.drawable.GradientDrawable bg = new android.graphics.drawable.GradientDrawable();
            bg.setCornerRadius(dp(18));
            if (i == 0) bg.setColor(ACCENT);
            else bg.setStroke(dp(1), ACCENT);
            b.setBackground(bg);
            b.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if (openAlbum == null || openAlbum.tracks.isEmpty()) return;
                    if (which == 0) playAlbum(openAlbum, 0, false);
                    else if (which == 1) playAlbum(openAlbum, 0, true);
                    else if (which == 2) saveAlbum(openAlbum);
                    else download(new ArrayList<Yt.Track>(openAlbum.tracks));
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1);
            lp.setMargins(i == 0 ? 0 : dp(4), 0, i == labels.length - 1 ? 0 : dp(4), 0);
            buttons.addView(b, lp);
        }
        h.addView(buttons);
        return h;
    }

    private void open(final Yt.Album a) {
        setBusy(true, "Opening " + a.title + "…");
        work.execute(new Runnable() {
            public void run() {
                try {
                    final Yt.Album full = yt.album(a.browseId);
                    if (full.thumb == null) full.thumb = a.thumb;
                    main.post(new Runnable() {
                        public void run() {
                            openAlbum = full;
                            headerTitle.setText(full.title);
                            long total = 0;
                            for (Yt.Track t : full.tracks) total += t.durationMs;
                            StringBuilder sub = new StringBuilder(full.artist);
                            if (full.year > 0) sub.append(" • ").append(full.year);
                            sub.append("\n").append(full.tracks.size()).append(full.tracks.size() == 1 ? " song" : " songs");
                            if (total > 0) sub.append(" • ").append((total + 30000) / 60000).append(" min");
                            headerSub.setText(sub);
                            headerArt.setImageBitmap(null);
                            loadThumb(headerArt, full.thumb);
                            showMode(ALBUM);
                            list.setSelection(0);
                            setBusy(false, "Tap a song to play the album from it");
                        }
                    });
                } catch (Exception e) {
                    fail(e);
                }
            }
        });
    }

    private void albumActions(final Yt.Album a) {
        new AlertDialog.Builder(this).setTitle(a.title)
                .setItems(new CharSequence[] {"Open", "Play album", "Save album to library", "Download album"}, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, final int which) {
                        if (which == 0) {
                            open(a);
                            return;
                        }
                        setBusy(true, "Reading " + a.title + "…");
                        work.execute(new Runnable() {
                            public void run() {
                                try {
                                    final Yt.Album full = yt.album(a.browseId);
                                    main.post(new Runnable() {
                                        public void run() {
                                            setBusy(false, full.tracks.size() + " songs");
                                            if (which == 1) playAlbum(full, 0, false);
                                            else if (which == 2) saveAlbum(full);
                                            else download(new ArrayList<Yt.Track>(full.tracks));
                                        }
                                    });
                                } catch (Exception e) {
                                    fail(e);
                                }
                            }
                        });
                    }
                }).show();
    }

    /** Queue the album (no radio), starting at a song; shuffled starts anywhere. */
    private void playAlbum(final Yt.Album a, final int from, final boolean shuffle) {
        if (a == null || a.tracks.isEmpty() || from < 0) return;
        setBusy(true, "Starting " + a.title + "…");
        final Context app = getApplicationContext();
        work.execute(new Runnable() {
            public void run() {
                List<Yt.Track> order = new ArrayList<Yt.Track>(a.tracks);
                int start = from;
                if (shuffle) {
                    java.util.Collections.shuffle(order);
                    start = 0;
                }
                long[] ids = Library.putAll(app, order, false);
                final boolean ok = openList(app, ids, start);
                final String title = order.get(start).title;
                main.post(new Runnable() {
                    public void run() {
                        setBusy(false, ok ? "Playing " + title + " from " + a.title : "The player isn't ready yet; try again");
                    }
                });
            }
        });
    }

    private void saveAlbum(final Yt.Album a) {
        final Context app = getApplicationContext();
        work.execute(new Runnable() {
            public void run() {
                Library.putAll(app, a.tracks, true);
                main.post(new Runnable() {
                    public void run() {
                        toast("Saved " + a.title + " (" + a.tracks.size() + " songs)");
                    }
                });
            }
        });
    }

    private void play(final Yt.Track t) {
        setBusy(true, "Starting " + t.title + "…");
        final Context app = getApplicationContext();
        work.execute(new Runnable() {
            public void run() {
                try {
                    List<Yt.Track> queue = new ArrayList<Yt.Track>();
                    queue.add(t);
                    try {
                        for (Yt.Track r : yt.radio(t.videoId)) {
                            if (!r.videoId.equals(t.videoId)) queue.add(r);
                        }
                    } catch (Exception e) {
                        // no radio: just the song
                    }
                    long[] ids = new long[queue.size()];
                    ids[0] = Library.put(app, t, false);
                    for (int i = 1; i < ids.length; i++) ids[i] = Library.put(app, queue.get(i), false);
                    final boolean ok = openList(app, ids, 0);
                    final int n = ids.length - 1;
                    main.post(new Runnable() {
                        public void run() {
                            setBusy(false, ok ? "Playing " + t.title + (n > 0 ? " + " + n + " radio songs" : "") : "The player isn't ready yet; try again");
                        }
                    });
                } catch (Exception e) {
                    fail(e);
                }
            }
        });
    }

    private void actions(final Yt.Track t) {
        new AlertDialog.Builder(this)
                .setTitle(t.title)
                .setItems(new CharSequence[] {"Play with radio", "Save to library", "Save all results to library", "Download for offline", "Download all results"}, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        if (which == 0) play(t);
                        else if (which == 1) save(java.util.Collections.singletonList(t));
                        else if (which == 2) save(new ArrayList<Yt.Track>(mode == ALBUM && openAlbum != null ? openAlbum.tracks : results));
                        else if (which == 3) download(java.util.Collections.singletonList(t));
                        else download(new ArrayList<Yt.Track>(mode == ALBUM && openAlbum != null ? openAlbum.tracks : results));
                    }
                }).show();
    }

    private void save(final List<Yt.Track> tracks) {
        final Context app = getApplicationContext();
        work.execute(new Runnable() {
            public void run() {
                Library.putAll(app, tracks, true);
                main.post(new Runnable() {
                    public void run() {
                        toast(tracks.size() == 1 ? "Saved " + tracks.get(0).title : "Saved " + tracks.size() + " songs");
                    }
                });
            }
        });
    }

    /** ServiceUtils.openList(context, 0x20001, null, ids, 0): the same call the app's own search makes. */
    private static boolean openList(Context c, long[] ids, int position) {
        try {
            Class<?> su = Class.forName("com.samsung.musicplus.util.ServiceUtils");
            java.lang.reflect.Field svc = su.getDeclaredField("sService");
            svc.setAccessible(true);
            if (svc.get(null) == null) return false;
            Object r = su.getMethod("openList", Context.class, int.class, String.class, long[].class, int.class)
                    .invoke(null, c, 0x20001, null, ids, position);
            return Boolean.TRUE.equals(r);
        } catch (Throwable e) {
            android.util.Log.w("sori+", "openList", e);
            return false;
        }
    }

    private void fail(final Exception e) {
        android.util.Log.w("sori+", "online", e);
        main.post(new Runnable() {
            public void run() {
                setBusy(false, "Couldn't reach YouTube Music: " + e.getMessage());
            }
        });
    }

    private void setBusy(boolean b, String msg) {
        busy.setVisibility(b ? View.VISIBLE : View.GONE);
        status.setText(msg);
    }

    private void toast(String s) {
        Toast.makeText(this, s, Toast.LENGTH_SHORT).show();
    }

    private int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }

    private static String time(long ms) {
        long s = ms / 1000;
        return s / 60 + ":" + (s % 60 < 10 ? "0" : "") + s % 60;
    }

    private final class Adapter extends BaseAdapter {
        public int getCount() {
            return mode == ALBUMS ? albums.size() : mode == ALBUM ? (openAlbum == null ? 0 : openAlbum.tracks.size()) : results.size();
        }

        public Object getItem(int i) {
            return mode == ALBUMS ? albums.get(i) : mode == ALBUM ? openAlbum.tracks.get(i) : results.get(i);
        }

        public long getItemId(int i) {
            return i;
        }

        public View getView(int i, View v, ViewGroup parent) {
            Row row;
            if (v == null) {
                row = new Row(OnlineActivity.this);
                v = row.root;
                v.setTag(row);
            } else {
                row = (Row) v.getTag();
            }
            Object o = getItem(i);
            if (o instanceof Yt.Album) {
                Yt.Album a = (Yt.Album) o;
                row.number.setVisibility(View.GONE);
                row.art.setVisibility(View.VISIBLE);
                row.title.setText(a.title);
                row.sub.setText(a.year > 0 ? a.artist + " • " + a.year : a.artist);
                row.time.setText("");
                loadThumb(row.art, a.thumb);
                return v;
            }
            Yt.Track t = (Yt.Track) o;
            row.title.setText(t.title);
            boolean inAlbum = mode == ALBUM;
            row.number.setVisibility(inAlbum ? View.VISIBLE : View.GONE);
            row.art.setVisibility(inAlbum ? View.GONE : View.VISIBLE);
            row.number.setText(String.valueOf(t.trackNo));
            StringBuilder sub = new StringBuilder(t.artist);
            if (!inAlbum && !TextUtils.isEmpty(t.album)) sub.append(" • ").append(t.album);
            row.sub.setText(sub);
            row.time.setText(t.durationMs > 0 ? time(t.durationMs) : "");
            if (!inAlbum) loadThumb(row.art, t.thumb);
            return v;
        }
    }

    private final class Row {
        final LinearLayout root;
        final ImageView art;
        final TextView title, sub, time, number;

        Row(Context c) {
            root = new LinearLayout(c);
            root.setGravity(Gravity.CENTER_VERTICAL);
            root.setPadding(dp(12), dp(6), dp(16), dp(6));
            art = new ImageView(c);
            art.setScaleType(ImageView.ScaleType.CENTER_CROP);
            art.setBackgroundColor(0xff2a2a2a);
            root.addView(art, new LinearLayout.LayoutParams(dp(52), dp(52)));
            number = new TextView(c);
            number.setTextColor(SUB);
            number.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
            number.setGravity(Gravity.CENTER);
            number.setVisibility(View.GONE);
            root.addView(number, new LinearLayout.LayoutParams(dp(36), dp(48)));
            LinearLayout texts = new LinearLayout(c);
            texts.setOrientation(LinearLayout.VERTICAL);
            texts.setPadding(dp(12), 0, dp(8), 0);
            title = new TextView(c);
            title.setTextColor(TEXT);
            title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
            title.setSingleLine(true);
            title.setEllipsize(TextUtils.TruncateAt.END);
            sub = new TextView(c);
            sub.setTextColor(ACCENT);
            sub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            sub.setSingleLine(true);
            sub.setEllipsize(TextUtils.TruncateAt.END);
            texts.addView(title);
            texts.addView(sub);
            root.addView(texts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
            time = new TextView(c);
            time.setTextColor(SUB);
            time.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            root.addView(time);
        }
    }

    private void loadThumb(final ImageView iv, final String url) {
        iv.setTag(url);
        Bitmap cached = url == null ? null : thumbs.get(url);
        iv.setImageBitmap(cached);
        if (cached != null || url == null) return;
        images.execute(new Runnable() {
            public void run() {
                try {
                    HttpURLConnection h = (HttpURLConnection) new URL(url).openConnection();
                    h.setConnectTimeout(10000);
                    h.setReadTimeout(10000);
                    InputStream in = h.getInputStream();
                    BitmapFactory.Options o = new BitmapFactory.Options();
                    o.inSampleSize = 4; // 544px thumbs -> list size
                    final Bitmap b = BitmapFactory.decodeStream(in, null, o);
                    in.close();
                    if (b == null) return;
                    thumbs.put(url, b);
                    main.post(new Runnable() {
                        public void run() {
                            if (url.equals(iv.getTag())) iv.setImageBitmap(b);
                        }
                    });
                } catch (Exception ignored) {
                }
            }
        });
    }
}
