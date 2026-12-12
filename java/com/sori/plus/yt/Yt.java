package com.sori.plus.yt;

import com.sori.plus.net.Json;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.Proxy;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.GZIPInputStream;

/**
 * Mini yt-dlp: only what the app needs from YouTube Music.
 *  - catalogue (search, radio) through the YouTube Music web API (WEB_REMIX), as rustypipe does;
 *  - full-length audio through yt-dlp's JavaScript-free default client (visionos), which needs a
 *    visitor id from a YouTube page first.
 * Two routes: YouTube Music hides licensed songs from Cloudflare WARP addresses, so the catalogue
 * goes direct while audio (player requests and the streams themselves) goes through WARP when it
 * is on. A visitor id belongs to the address it was issued to, so each route keeps its own.
 */
public final class Yt {
    private static final String MUSIC = "https://music.youtube.com";
    private static final String REMIX_VERSION = "1.20260707.12.00";
    private static final String BROWSER_UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36";
    private static final String VISIONOS_UA = "Mozilla/5.0 (Macintosh; Intel Mac OS X 15_7_3) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Safari/605.1.15";
    private static final Pattern VISITOR = Pattern.compile("\"VISITOR_DATA\":\"([^\"]+)\"");

    public static final class Track {
        public String videoId, title, artist = "", album = "", thumb;
        public long durationMs;
        /** Set for songs read from an album page. */
        public String albumArtist;
        public int trackNo, year;

        public String toString() {
            return videoId + " | " + title + " | " + artist + " | " + album + " | " + durationMs / 1000 + "s";
        }
    }

    public static final class Stream {
        public String url, mime;
        public long size, expiresAt;
        public int itag;
        /** True if it came through WARP; a stream URL only works from the address that asked for it. */
        public boolean viaWarp;
        Route route;
    }

    /** One way out to YouTube: a proxy (null = direct) and the visitor id issued to it. */
    private static final class Route {
        final Proxy proxy;
        String visitor;
        long visitorAt;

        Route(Proxy proxy) {
            this.proxy = proxy;
        }
    }

    private final Route catalog = new Route(null);
    private volatile String cookie;
    private volatile Route audio;
    private final Map<String, String> filters = new java.util.concurrent.ConcurrentHashMap<String, String>();

    /** audioProxy: the WARP tunnel, or null to stream directly. */
    public Yt(Proxy audioProxy) {
        audio = new Route(audioProxy);
    }

    public void setAudioProxy(Proxy p) {
        audio = new Route(p);
    }

    // ---- catalogue ----

    /** Song search. The "Songs" filter value is read from YouTube's own filter chips, since it changes. */
    public List<Track> search(String query) throws IOException {
        List<Track> out = new ArrayList<Track>();
        for (Object r : searchRows(query, "Songs")) {
            Track t = listItem(r);
            if (t != null) out.add(t);
        }
        return out;
    }

    /** An album: from search (no tracks) or from its page. */
    public static final class Album {
        public String browseId, title, artist = "", thumb;
        public int year;
        public List<Track> tracks = new ArrayList<Track>();
    }

    public List<Album> searchAlbums(String query) throws IOException {
        List<Album> out = new ArrayList<Album>();
        for (Object r : searchRows(query, "Albums")) {
            String id = Json.str(r, "navigationEndpoint", "browseEndpoint", "browseId");
            if (id == null || !id.startsWith("MPRE")) continue;
            Album a = new Album();
            a.browseId = id;
            a.title = runs(Json.at(r, "flexColumns", 0, "musicResponsiveListItemFlexColumnRenderer", "text"));
            a.thumb = bestThumb(Json.at(r, "thumbnail", "musicThumbnailRenderer", "thumbnail", "thumbnails"));
            StringBuilder artists = new StringBuilder();
            for (Object run : Json.list(r, "flexColumns", 1, "musicResponsiveListItemFlexColumnRenderer", "text", "runs")) {
                String text = Json.str(run, "text");
                if (Json.str(run, "navigationEndpoint", "browseEndpoint", "browseId") != null) {
                    if (artists.length() > 0) artists.append(", ");
                    artists.append(text);
                } else if (text != null && text.matches("\\d{4}")) {
                    a.year = Integer.parseInt(text);
                }
            }
            a.artist = artists.toString();
            out.add(a);
        }
        return out;
    }

    /** An album page: title, artist, year, cover and its songs in order. */
    public Album album(String browseId) throws IOException {
        Object j = music("browse", Json.obj("browseId", browseId));
        Album a = new Album();
        a.browseId = browseId;
        Object h = find(j, "musicResponsiveHeaderRenderer");
        if (h == null) h = find(j, "musicDetailHeaderRenderer");
        if (h == null) throw new IOException("album not found");
        a.title = runs(Json.at(h, "title"));
        String strap = runs(Json.at(h, "straplineTextOne"));
        if (strap != null) a.artist = strap;
        for (Object run : Json.list(h, "subtitle", "runs")) {
            String text = Json.str(run, "text");
            if (text != null && text.matches("\\d{4}")) a.year = Integer.parseInt(text);
            else if (strap == null && Json.str(run, "navigationEndpoint", "browseEndpoint", "browseId") != null) {
                a.artist = a.artist.isEmpty() ? text : a.artist + ", " + text;
            }
        }
        Object thumbs = Json.at(h, "thumbnail", "musicThumbnailRenderer", "thumbnail", "thumbnails");
        if (thumbs == null) thumbs = Json.at(h, "thumbnail", "croppedSquareThumbnailRenderer", "thumbnail", "thumbnails");
        a.thumb = bestThumb(thumbs);
        Object shelf = find(j, "musicShelfRenderer");
        int n = 0;
        for (Object it : Json.list(shelf, "contents")) {
            Object r = Json.at(it, "musicResponsiveListItemRenderer");
            Track t = listItem(r);
            if (t == null) continue; // greyed-out (unavailable) song
            n++;
            String idx = runs(Json.at(r, "index"));
            t.trackNo = idx != null && idx.matches("\\d+") ? Integer.parseInt(idx) : n;
            t.album = a.title;
            t.albumArtist = a.artist;
            t.year = a.year;
            if (t.artist == null || t.artist.isEmpty()) t.artist = a.artist;
            if (t.thumb == null) t.thumb = a.thumb;
            a.tracks.add(t);
        }
        return a;
    }

    /** Rows of one search category ("Songs", "Albums"), whose filter is read from the result chips. */
    private List<Object> searchRows(String query, String category) throws IOException {
        String filter = filters.get(category);
        Object j = null;
        if (filter == null) {
            j = music("search", Json.obj("query", query));
            Object list = Json.at(j, "contents", "tabbedSearchResultsRenderer", "tabs", 0, "tabRenderer", "content", "sectionListRenderer");
            for (Object c : Json.list(list, "header", "chipCloudRenderer", "chips")) {
                String id = Json.str(c, "chipCloudChipRenderer", "uniqueId");
                String params = Json.str(c, "chipCloudChipRenderer", "navigationEndpoint", "searchEndpoint", "params");
                if (id != null && params != null) filters.put(id, params);
            }
            filter = filters.get(category);
        }
        if (filter != null) j = music("search", Json.obj("query", query, "params", filter));
        List<Object> out = new ArrayList<Object>();
        for (Object sec : Json.list(j, "contents", "tabbedSearchResultsRenderer", "tabs", 0, "tabRenderer", "content", "sectionListRenderer", "contents")) {
            Object shelf = Json.at(sec, "musicShelfRenderer");
            if (shelf == null) shelf = Json.at(sec, "itemSectionRenderer");
            for (Object it : Json.list(shelf, "contents")) {
                Object r = Json.at(it, "musicResponsiveListItemRenderer");
                if (r != null) out.add(r);
            }
        }
        return out;
    }

    /** "Up next" radio for a song (YouTube Music's automix). The first entry is the song itself. */
    public List<Track> radio(String videoId) throws IOException {
        Object j = music("next", Json.obj("videoId", videoId, "playlistId", "RDAMVM" + videoId, "params", "wAEB8gECeAE%3D",
                "enablePersistentPlaylistPanel", true, "isAudioOnly", true, "tunerSettingValue", "AUTOMIX_SETTING_NORMAL"));
        List<Track> out = new ArrayList<Track>();
        Object tabs = Json.at(j, "contents", "singleColumnMusicWatchNextResultsRenderer", "tabbedRenderer", "watchNextTabbedResultsRenderer", "tabs");
        for (Object it : Json.list(tabs, 0, "tabRenderer", "content", "musicQueueRenderer", "content", "playlistPanelRenderer", "contents")) {
            Object r = Json.at(it, "playlistPanelVideoRenderer");
            if (r == null) r = Json.at(it, "playlistPanelVideoWrapperRenderer", "primaryRenderer", "playlistPanelVideoRenderer");
            if (r == null || Json.str(r, "videoId") == null) continue;
            Track t = new Track();
            t.videoId = Json.str(r, "videoId");
            t.title = runs(Json.at(r, "title"));
            t.durationMs = parseDuration(runs(Json.at(r, "lengthText")));
            t.thumb = bestThumb(Json.at(r, "thumbnail", "thumbnails"));
            StringBuilder artists = new StringBuilder();
            for (Object run : Json.list(r, "longBylineText", "runs")) {
                String type = Json.str(run, "navigationEndpoint", "browseEndpoint", "browseEndpointContextSupportedConfigs", "browseEndpointContextMusicConfig", "pageType");
                String text = Json.str(run, "text");
                if ("MUSIC_PAGE_TYPE_ARTIST".equals(type) || "MUSIC_PAGE_TYPE_USER_CHANNEL".equals(type)) {
                    if (artists.length() > 0) artists.append(", ");
                    artists.append(text);
                } else if ("MUSIC_PAGE_TYPE_ALBUM".equals(type)) {
                    t.album = text;
                }
            }
            if (artists.length() == 0) {
                String by = runs(Json.at(r, "shortBylineText"));
                if (by != null) artists.append(by);
            }
            t.artist = artists.toString();
            out.add(t);
        }
        return out;
    }

    private Track listItem(Object r) {
        if (r == null) return null;
        String vid = Json.str(r, "playlistItemData", "videoId");
        if (vid == null) vid = Json.str(r, "flexColumns", 0, "musicResponsiveListItemFlexColumnRenderer", "text", "runs", 0, "navigationEndpoint", "watchEndpoint", "videoId");
        if (vid == null) return null;
        Track t = new Track();
        t.videoId = vid;
        t.title = runs(Json.at(r, "flexColumns", 0, "musicResponsiveListItemFlexColumnRenderer", "text"));
        t.thumb = bestThumb(Json.at(r, "thumbnail", "musicThumbnailRenderer", "thumbnail", "thumbnails"));
        StringBuilder artists = new StringBuilder();
        for (Object run : Json.list(r, "flexColumns", 1, "musicResponsiveListItemFlexColumnRenderer", "text", "runs")) {
            String text = Json.str(run, "text");
            String type = Json.str(run, "navigationEndpoint", "browseEndpoint", "browseEndpointContextSupportedConfigs", "browseEndpointContextMusicConfig", "pageType");
            if ("MUSIC_PAGE_TYPE_ARTIST".equals(type) || "MUSIC_PAGE_TYPE_USER_CHANNEL".equals(type)) {
                if (artists.length() > 0) artists.append(", ");
                artists.append(text);
            } else if ("MUSIC_PAGE_TYPE_ALBUM".equals(type)) {
                t.album = text;
            } else if (text != null && text.matches("\\d+(:\\d\\d)+")) {
                t.durationMs = parseDuration(text);
            }
        }
        if (artists.length() == 0) {
            // Unlinked artist: the first run before the " • " separator.
            String first = Json.str(r, "flexColumns", 1, "musicResponsiveListItemFlexColumnRenderer", "text", "runs", 0, "text");
            if (first != null && !first.contains("•")) artists.append(first);
        }
        t.artist = artists.toString();
        if (t.durationMs == 0) {
            String fixed = runs(Json.at(r, "fixedColumns", 0, "musicResponsiveListItemFixedColumnRenderer", "text"));
            t.durationMs = parseDuration(fixed);
        }
        return t;
    }

    // ---- library import ----

    /** A YouTube Music playlist: title and songs. */
    public static final class Playlist {
        public String id, title;
        public List<Track> tracks = new ArrayList<Track>();
    }

    /**
     * Sign in with the Cookie header of a music.youtube.com browser session (needs SAPISID or
     * __Secure-3PAPISID); null signs out. Only catalogue requests carry it, never stream ones.
     */
    public void setCookie(String cookie) {
        this.cookie = cookie == null || cookie.trim().isEmpty() ? null : cookie.trim().replaceFirst("(?i)^cookie:\\s*", "");
    }

    public boolean signedIn() {
        return cookie != null;
    }

    /** A playlist's songs (all pages). Accepts an id or any YouTube / YouTube Music playlist link. */
    public Playlist playlist(String idOrUrl) throws IOException {
        String id = playlistId(idOrUrl);
        if (id == null) throw new IOException("not a playlist link");
        Playlist pl = new Playlist();
        pl.id = id;
        Object j = music("browse", Json.obj("browseId", "VL" + id));
        Object header = find(j, "musicResponsiveHeaderRenderer");
        if (header == null) header = find(j, "musicDetailHeaderRenderer");
        if (header == null) header = find(j, "musicEditablePlaylistDetailHeaderRenderer");
        pl.title = header == null ? null : runs(Json.at(header, "title"));
        if (pl.title == null && header != null) pl.title = runs(Json.at(header, "header", "musicResponsiveHeaderRenderer", "title"));
        if (pl.title == null) pl.title = "LM".equals(id) ? "Liked music" : "Imported playlist";
        Object shelf = find(j, "musicPlaylistShelfRenderer");
        if (shelf == null) shelf = find(j, "musicShelfRenderer");
        if (shelf == null) throw new IOException(cookie == null ? "playlist not found (private playlists need sign-in)" : "playlist not found");
        List<Object> items = Json.list(shelf, "contents");
        for (int page = 0; page < 100; page++) {
            for (Object it : items) {
                Track t = listItem(Json.at(it, "musicResponsiveListItemRenderer"));
                if (t != null) pl.tracks.add(t);
            }
            String token = continuation(items);
            if (token == null) token = Json.str(shelf, "continuations", 0, "nextContinuationData", "continuation");
            if (token == null) break;
            Object next = music("browse", Json.obj("continuation", token));
            Object more = Json.at(next, "onResponseReceivedActions", 0, "appendContinuationItemsAction", "continuationItems");
            if (more instanceof List) {
                items = Json.list(next, "onResponseReceivedActions", 0, "appendContinuationItemsAction", "continuationItems");
                shelf = null;
            } else {
                shelf = Json.at(next, "continuationContents", "musicPlaylistShelfContinuation");
                if (shelf == null) break;
                items = Json.list(shelf, "contents");
            }
        }
        return pl;
    }

    /** The signed-in account's saved playlists: {id, title} pairs (Liked music first). */
    public List<String[]> libraryPlaylists() throws IOException {
        if (cookie == null) throw new IOException("not signed in");
        Object j = music("browse", Json.obj("browseId", "FEmusic_liked_playlists"));
        List<Object> items = new ArrayList<Object>();
        findAll(j, "musicTwoRowItemRenderer", items);
        List<String[]> out = new ArrayList<String[]>();
        java.util.Set<String> seen = new java.util.HashSet<String>();
        for (Object r : items) {
            String browse = Json.str(r, "navigationEndpoint", "browseEndpoint", "browseId");
            if (browse == null || !browse.startsWith("VL")) continue;
            String id = browse.substring(2);
            if (seen.add(id)) out.add(new String[] {id, runs(Json.at(r, "title"))});
        }
        if (seen.add("LM")) out.add(0, new String[] {"LM", "Liked music"});
        return out;
    }

    static String playlistId(String s) {
        if (s == null) return null;
        s = s.trim();
        Matcher m = Pattern.compile("[?&]list=([A-Za-z0-9_-]+)").matcher(s);
        if (m.find()) return m.group(1);
        m = Pattern.compile("browse/VL([A-Za-z0-9_-]+)").matcher(s);
        if (m.find()) return m.group(1);
        if (s.startsWith("VL")) s = s.substring(2);
        return s.matches("[A-Za-z0-9_-]{2,}") ? s : null;
    }

    private static String continuation(List<Object> items) {
        if (items.isEmpty()) return null;
        Object last = items.get(items.size() - 1);
        String t = Json.str(last, "continuationItemRenderer", "continuationEndpoint", "continuationCommand", "token");
        return t;
    }

    /** First value under key, depth-first, anywhere in a response. */
    static Object find(Object o, String key) {
        if (o instanceof Map) {
            Map<?, ?> m = (Map<?, ?>) o;
            if (m.containsKey(key)) return m.get(key);
            for (Object v : m.values()) {
                Object r = find(v, key);
                if (r != null) return r;
            }
        } else if (o instanceof List) {
            for (Object v : (List<?>) o) {
                Object r = find(v, key);
                if (r != null) return r;
            }
        }
        return null;
    }

    static void findAll(Object o, String key, List<Object> out) {
        if (o instanceof Map) {
            for (Map.Entry<?, ?> e : ((Map<?, ?>) o).entrySet()) {
                if (key.equals(e.getKey())) out.add(e.getValue());
                else findAll(e.getValue(), key, out);
            }
        } else if (o instanceof List) {
            for (Object v : (List<?>) o) findAll(v, key, out);
        }
    }

    private void authorize(HttpURLConnection c) throws IOException {
        if (cookie == null) return;
        Matcher m = Pattern.compile("(?:^|;\\s*)(?:__Secure-3PAPISID|SAPISID)=([^;]+)").matcher(cookie);
        if (!m.find()) throw new IOException("the cookie has no SAPISID: copy it from a signed-in music.youtube.com tab");
        long ts = System.currentTimeMillis() / 1000;
        String hash;
        try {
            byte[] d = java.security.MessageDigest.getInstance("SHA-1").digest((ts + " " + m.group(1) + " " + MUSIC).getBytes("UTF-8"));
            StringBuilder h = new StringBuilder();
            for (byte b : d) h.append(String.format("%02x", b & 0xff));
            hash = h.toString();
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new IOException(e);
        }
        c.setRequestProperty("Cookie", cookie);
        c.setRequestProperty("Authorization", "SAPISIDHASH " + ts + "_" + hash);
        c.setRequestProperty("X-Origin", MUSIC);
        c.setRequestProperty("X-Goog-AuthUser", "0");
    }

    // ---- audio ----

    /**
     * Resolve a full-length audio stream (prefers AAC/m4a, which every Android MediaPlayer seeks
     * well). Through WARP first when it is on; YouTube refuses most licensed songs to WARP
     * addresses, so those fall back to the direct route.
     */
    public Stream stream(String videoId) throws IOException {
        Route a = audio;
        if (a.proxy == null) return stream(videoId, catalog);
        try {
            return stream(videoId, a);
        } catch (IOException e) {
            return stream(videoId, catalog);
        }
    }

    /**
     * A download from {@code failed} was refused (googlevideo answers 403 for a while to some
     * address/visitor pairs). Resolve again with a fresh visitor id, other route first, and keep
     * the first stream whose first byte actually downloads.
     */
    public Stream restream(String videoId, Stream failed) throws IOException {
        Route a = audio;
        if (failed != null && failed.route != null) failed.route.visitor = null;
        java.util.List<Route> order = new java.util.ArrayList<Route>();
        if (a.proxy != null) order.add(a);
        order.add(catalog);
        if (failed != null && order.size() > 1 && order.get(0) == failed.route) java.util.Collections.reverse(order);
        IOException last = null;
        Stream fallback = null;
        for (Route r : order) {
            try {
                Stream s = stream(videoId, r);
                if (fallback == null) fallback = s;
                HttpURLConnection c = openStream(s, 0, 0);
                try {
                    int code = c.getResponseCode();
                    if (code == 206 || code == 200) return s;
                    last = new IOException("upstream HTTP " + code);
                } finally {
                    c.disconnect();
                }
                r.visitor = null;
            } catch (IOException e) {
                last = e;
            }
        }
        if (fallback != null) return fallback;
        throw last;
    }

    private Stream stream(String videoId, Route route) throws IOException {
        String vd = visitor(route);
        Map<String, Object> client = Json.obj("clientName", "VISIONOS", "clientVersion", "1.02", "deviceMake", "Apple",
                "deviceModel", "RealityDevice17,1", "osName", "visionOS", "osVersion", "26.5.23O471", "hl", "en", "gl", "US",
                "visitorData", vd);
        Map<String, Object> body = Json.obj("context", Json.obj("client", client), "videoId", videoId,
                "contentCheckOk", true, "racyCheckOk", true);
        HttpURLConnection c = open(route, "https://www.youtube.com/youtubei/v1/player?prettyPrint=false", VISIONOS_UA);
        c.setRequestProperty("X-YouTube-Client-Name", "101");
        c.setRequestProperty("X-YouTube-Client-Version", "1.02");
        c.setRequestProperty("X-Goog-Visitor-Id", vd);
        Object j = Json.parse(post(c, Json.write(body)));
        String status = Json.str(j, "playabilityStatus", "status");
        if (!"OK".equals(status)) {
            route.visitor = null; // try a fresh visitor id next time
            String why = Json.str(j, "playabilityStatus", "reason");
            throw new IOException("YouTube: " + (why != null ? why : status));
        }
        Stream best = null;
        int bestRank = -1;
        for (Object f : Json.list(j, "streamingData", "adaptiveFormats")) {
            String mime = Json.str(f, "mimeType");
            String url = Json.str(f, "url");
            if (mime == null || url == null || !mime.startsWith("audio/") || Json.at(f, "drmFamilies") != null) continue;
            int itag = (int) num(Json.at(f, "itag"));
            long bitrate = num(Json.at(f, "bitrate"));
            // Original-language track first; then AAC 140 > opus 251 > the rest by bitrate.
            boolean original = Json.at(f, "audioTrack") == null || Boolean.TRUE.equals(Json.at(f, "audioTrack", "audioIsDefault"));
            int rank = (original ? 1 << 30 : 0) + (itag == 140 ? 1 << 28 : itag == 251 ? 1 << 27 : 0) + (int) Math.min(bitrate / 1000, 1 << 20);
            if (rank > bestRank) {
                bestRank = rank;
                best = new Stream();
                best.url = url;
                best.mime = mime;
                best.itag = itag;
                best.size = num(Json.at(f, "contentLength"));
                best.route = route;
                best.viaWarp = route.proxy != null;
            }
        }
        if (best == null) throw new IOException("YouTube: no audio stream");
        Matcher m = Pattern.compile("[?&]expire=(\\d+)").matcher(best.url);
        best.expiresAt = m.find() ? Long.parseLong(m.group(1)) * 1000 : System.currentTimeMillis() + 3600_000L;
        return best;
    }

    /** HTTP GET of part of a stream (through the proxy). */
    public HttpURLConnection openStream(Stream s, long from, long to) throws IOException {
        HttpURLConnection c = open(s.route, s.url, VISIONOS_UA);
        c.setRequestProperty("Range", "bytes=" + from + "-" + to);
        return c;
    }

    // ---- plumbing ----

    private String visitor(Route r) throws IOException {
        synchronized (r) {
            if (r.visitor != null && System.currentTimeMillis() - r.visitorAt < 6 * 3600_000L) return r.visitor;
        }
        HttpURLConnection c = open(r, "https://www.youtube.com/", BROWSER_UA);
        c.setRequestProperty("Accept-Language", "en-US,en;q=0.9");
        String page = read(c);
        Matcher m = VISITOR.matcher(page);
        if (!m.find()) throw new IOException("YouTube: no visitor id");
        synchronized (r) {
            r.visitor = m.group(1).replace("\\u003d", "=").replace("%3D", "=");
            r.visitorAt = System.currentTimeMillis();
            return r.visitor;
        }
    }

    private Object music(String endpoint, Map<String, Object> body) throws IOException {
        String vd = visitor(catalog);
        body.put("context", Json.obj("client", Json.obj("clientName", "WEB_REMIX", "clientVersion", REMIX_VERSION,
                "hl", "en", "gl", "US", "visitorData", vd)));
        HttpURLConnection c = open(catalog, MUSIC + "/youtubei/v1/" + endpoint + "?prettyPrint=false", BROWSER_UA);
        c.setRequestProperty("Origin", MUSIC);
        c.setRequestProperty("Referer", MUSIC + "/");
        c.setRequestProperty("X-YouTube-Client-Name", "67");
        c.setRequestProperty("X-YouTube-Client-Version", REMIX_VERSION);
        c.setRequestProperty("X-Goog-Visitor-Id", vd);
        authorize(c);
        return Json.parse(post(c, Json.write(body)));
    }

    private static HttpURLConnection open(Route r, String url, String ua) throws IOException {
        Proxy p = r.proxy;
        HttpURLConnection c = (HttpURLConnection) (p == null ? new URL(url).openConnection() : new URL(url).openConnection(p));
        c.setConnectTimeout(20000);
        c.setReadTimeout(20000);
        c.setRequestProperty("User-Agent", ua);
        c.setRequestProperty("Accept-Encoding", "gzip");
        return c;
    }

    private static String post(HttpURLConnection c, String json) throws IOException {
        c.setRequestMethod("POST");
        c.setDoOutput(true);
        c.setRequestProperty("Content-Type", "application/json");
        OutputStream o = c.getOutputStream();
        o.write(json.getBytes("UTF-8"));
        o.close();
        return read(c);
    }

    static String read(HttpURLConnection c) throws IOException {
        int code = c.getResponseCode();
        InputStream in = code >= 400 ? c.getErrorStream() : c.getInputStream();
        if (in == null) throw new IOException("HTTP " + code);
        if ("gzip".equalsIgnoreCase(c.getContentEncoding())) in = new GZIPInputStream(in);
        ByteArrayOutputStream b = new ByteArrayOutputStream();
        try {
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) b.write(buf, 0, n);
        } finally {
            in.close();
        }
        if (code >= 400) throw new IOException("HTTP " + code + " from " + c.getURL().getHost());
        return b.toString("UTF-8");
    }

    static String runs(Object text) {
        if (text == null) return null;
        String simple = Json.str(text, "simpleText");
        if (simple != null) return simple;
        StringBuilder b = new StringBuilder();
        for (Object r : Json.list(text, "runs")) {
            String t = Json.str(r, "text");
            if (t != null) b.append(t);
        }
        return b.toString();
    }

    static String bestThumb(Object thumbs) {
        String best = null;
        long w = -1;
        if (thumbs instanceof List) {
            for (Object t : (List<?>) thumbs) {
                long tw = num(Json.at(t, "width"));
                if (tw > w) {
                    w = tw;
                    best = Json.str(t, "url");
                }
            }
        }
        if (best != null && best.contains("googleusercontent.com") && best.matches(".*=w\\d+-h\\d+.*")) {
            best = best.replaceAll("=w\\d+-h\\d+", "=w544-h544");
        }
        return best;
    }

    static long parseDuration(String s) {
        if (s == null || !s.matches("\\d+(:\\d\\d)+")) return 0;
        long total = 0;
        for (String part : s.split(":")) total = total * 60 + Long.parseLong(part);
        return total * 1000;
    }

    static long num(Object o) {
        if (o instanceof Number) return ((Number) o).longValue();
        if (o instanceof String) {
            try {
                return Long.parseLong((String) o);
            } catch (NumberFormatException e) {
                return 0;
            }
        }
        return 0;
    }

    static String enc(String s) {
        try {
            return URLEncoder.encode(s, "UTF-8");
        } catch (java.io.UnsupportedEncodingException e) {
            throw new RuntimeException(e);
        }
    }
}
