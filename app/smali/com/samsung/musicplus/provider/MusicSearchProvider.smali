.class public Lcom/samsung/musicplus/provider/MusicSearchProvider;
.super Landroid/content/ContentProvider;
.source "MusicSearchProvider.java"


# static fields
.field private static final ALBUM_ART_PROJECTION:[Ljava/lang/String;

.field public static final ALBUM_PROJECTION:[Ljava/lang/String;

.field public static final ALBUM_SEARCH:I = 0x1

.field public static final ARTIST_PROJECTION:[Ljava/lang/String;

.field public static final ARTIST_SEARCH:I = 0x2

.field private static final AUTHORITY:Ljava/lang/String; = "com.sori.music.library.MusicSearchProvider"

.field private static final CLASSNAME:Ljava/lang/String;

.field private static final GLOBAL_SEARCH:I = 0x1

.field private static final GLOBAL_SEARCH_ColumnCount:I = 0x5

.field public static final PLAYLIST_SEARCH:I = 0x3

.field private static final REGEX_SEARCH:I = 0x3

.field private static final REGEX_SEARCH_ColumnCount:I = 0x7

.field private static final SUGGEST_COLUMNS:[Ljava/lang/String;

.field private static final TAG_SEARCH:I = 0x2

.field public static final TITLE_PROJECTION:[Ljava/lang/String;

.field public static final TITLE_SEARCH:I = 0x0

.field private static final URI_MATCHER:Landroid/content/UriMatcher;

.field private static final URI_PREFIX:Ljava/lang/String; = "android.resource://com.sec.android.app.music/"

.field private static final sArtworkUri:Landroid/net/Uri;


# instance fields
.field GlobalSearchTarget:[Ljava/lang/String;

.field SearchTarget:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 45
    const-class v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->CLASSNAME:Ljava/lang/String;

    .line 69
    const-string v0, "content://media/external/audio/albumart"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->sArtworkUri:Landroid/net/Uri;

    .line 71
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    .line 73
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v5

    const-string v1, "artist"

    aput-object v1, v0, v6

    const-string v1, "mime_type"

    aput-object v1, v0, v7

    sput-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->TITLE_PROJECTION:[Ljava/lang/String;

    .line 79
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v4

    const-string v1, "artist"

    aput-object v1, v0, v3

    const-string v1, "number_of_albums"

    aput-object v1, v0, v5

    const-string v1, "number_of_tracks"

    aput-object v1, v0, v6

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->ARTIST_PROJECTION:[Ljava/lang/String;

    .line 89
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v4

    const-string v1, "album"

    aput-object v1, v0, v3

    const-string v1, "artist"

    aput-object v1, v0, v5

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->ALBUM_PROJECTION:[Ljava/lang/String;

    .line 99
    sget-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library.MusicSearchProvider"

    const-string v2, "search_suggest_query"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 100
    sget-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library.MusicSearchProvider"

    const-string v2, "search_suggest_query/*"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 103
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v4

    const-string v1, "suggest_icon_1"

    aput-object v1, v0, v3

    const-string v1, "suggest_text_1"

    aput-object v1, v0, v5

    const-string v1, "suggest_text_2"

    aput-object v1, v0, v6

    const-string v1, "suggest_intent_data"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "suggest_intent_extra_data"

    aput-object v2, v0, v1

    sput-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->SUGGEST_COLUMNS:[Ljava/lang/String;

    .line 177
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "album_id"

    aput-object v1, v0, v4

    sput-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->ALBUM_ART_PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 7

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 43
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 110
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "title"

    aput-object v1, v0, v2

    const-string v1, "album"

    aput-object v1, v0, v3

    const-string v1, "artist"

    aput-object v1, v0, v4

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->GlobalSearchTarget:[Ljava/lang/String;

    .line 115
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "title"

    aput-object v1, v0, v2

    const-string v1, "album"

    aput-object v1, v0, v3

    const-string v1, "artist"

    aput-object v1, v0, v4

    const-string v1, "name"

    aput-object v1, v0, v5

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->SearchTarget:[Ljava/lang/String;

    return-void
.end method

.method private getGlobalSearchCursor(Ljava/lang/String;)Landroid/database/Cursor;
    .registers 16
    .param p1, "arg"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x3

    const/4 v13, 0x2

    const/4 v12, 0x1

    const/4 v11, 0x0

    .line 183
    const/4 v6, 0x0

    .line 185
    .local v6, "c":Landroid/database/Cursor;
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v0, "( "

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 187
    .local v9, "selection":Ljava/lang/StringBuilder;
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->GlobalSearchTarget:[Ljava/lang/String;

    array-length v8, v0

    .line 188
    .local v8, "length":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_10
    if-ge v7, v8, :cond_2a

    .line 189
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->GlobalSearchTarget:[Ljava/lang/String;

    aget-object v0, v0, v7

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    const-string v0, " Like ?"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    add-int/lit8 v0, v8, -0x1

    if-ge v7, v0, :cond_27

    .line 193
    const-string v0, " ) OR ( "

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    :cond_27
    add-int/lit8 v7, v7, 0x1

    goto :goto_10

    .line 196
    :cond_2a
    const-string v0, " )"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSearchProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "_id"

    aput-object v3, v2, v11

    const-string v3, "album_id"

    aput-object v3, v2, v12

    const-string v3, "title"

    aput-object v3, v2, v13

    const-string v3, "artist"

    aput-object v3, v2, v5

    const/4 v3, 0x4

    const-string v4, "album"

    aput-object v4, v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " ( "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ) AND "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "is_music"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "=1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "%"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "%"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v11

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "%"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "%"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v12

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "%"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "%"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v13

    const-string v5, "title_key"

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 210
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    .line 212
    invoke-direct {p0, v6}, Lcom/samsung/musicplus/provider/MusicSearchProvider;->getResultCursor(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method private getResultCursor(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 13
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 142
    const/4 v7, 0x0

    .line 144
    .local v7, "result":Landroid/database/MatrixCursor;
    const-string v8, "_id"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 145
    .local v4, "columnIdxID":I
    const-string v8, "album_id"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 146
    .local v2, "columnIdxAlbumID":I
    const-string v8, "title"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 147
    .local v5, "columnIdxTitle":I
    const-string v8, "artist"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 148
    .local v3, "columnIdxArtist":I
    const-string v8, "album"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 150
    .local v1, "columnIdxAlbum":I
    if-ltz v4, :cond_29

    if-ltz v1, :cond_29

    if-ltz v5, :cond_29

    if-ltz v3, :cond_29

    if-gez v1, :cond_2b

    .line 152
    :cond_29
    const/4 v8, 0x0

    .line 174
    :goto_2a
    return-object v8

    .line 154
    :cond_2b
    new-instance v7, Landroid/database/MatrixCursor;

    .end local v7    # "result":Landroid/database/MatrixCursor;
    sget-object v8, Lcom/samsung/musicplus/provider/MusicSearchProvider;->SUGGEST_COLUMNS:[Ljava/lang/String;

    invoke-direct {v7, v8}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 155
    .restart local v7    # "result":Landroid/database/MatrixCursor;
    new-instance v0, Ljava/util/ArrayList;

    const/4 v8, 0x5

    invoke-direct {v0, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 157
    .local v0, "column":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_39
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v8

    if-ge v6, v8, :cond_98

    .line 158
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 160
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    sget-object v8, Lcom/samsung/musicplus/provider/MusicSearchProvider;->sArtworkUri:Landroid/net/Uri;

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    invoke-static {v8, v9, v10}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " / "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    const-string v8, "global_search"

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    invoke-virtual {v7, v0}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    .line 168
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 157
    add-int/lit8 v6, v6, 0x1

    goto :goto_39

    .line 170
    :cond_98
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 172
    invoke-virtual {v7}, Landroid/database/MatrixCursor;->moveToFirst()Z

    move-object v8, v7

    .line 174
    goto :goto_2a
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5
    .param p1, "arg0"    # Landroid/net/Uri;
    .param p2, "arg1"    # Ljava/lang/String;
    .param p3, "arg2"    # [Ljava/lang/String;

    .prologue
    .line 122
    const/4 v0, 0x0

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 3
    .param p1, "arg0"    # Landroid/net/Uri;

    .prologue
    .line 127
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 4
    .param p1, "arg0"    # Landroid/net/Uri;
    .param p2, "arg1"    # Landroid/content/ContentValues;

    .prologue
    .line 132
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .registers 3

    .prologue
    .line 137
    sget-object v0, Lcom/samsung/musicplus/provider/MusicSearchProvider;->CLASSNAME:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    const/4 v0, 0x0

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .prologue
    .line 218
    sget-object v1, Lcom/samsung/musicplus/provider/MusicSearchProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "query uri : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    sget-object v1, Lcom/samsung/musicplus/provider/MusicSearchProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    .line 221
    .local v0, "match":I
    packed-switch v0, :pswitch_data_30

    .line 227
    const/4 v1, 0x0

    :goto_26
    return-object v1

    .line 223
    :pswitch_27
    const/4 v1, 0x0

    aget-object v1, p4, v1

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/provider/MusicSearchProvider;->getGlobalSearchCursor(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    goto :goto_26

    .line 221
    nop

    :pswitch_data_30
    .packed-switch 0x1
        :pswitch_27
    .end packed-switch
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 6
    .param p1, "arg0"    # Landroid/net/Uri;
    .param p2, "arg1"    # Landroid/content/ContentValues;
    .param p3, "arg2"    # Ljava/lang/String;
    .param p4, "arg3"    # [Ljava/lang/String;

    .prologue
    .line 232
    const/4 v0, 0x0

    return v0
.end method
