.class public Lcom/samsung/musicplus/player/NowPlayingCursor;
.super Landroid/database/AbstractCursor;
.source "NowPlayingCursor.java"


# static fields
.field private static final NOW_PLAYING_COLUMNS:[Ljava/lang/String;

.field private static final NOW_PLAYING_SIMPLE_COLUMNS:[Ljava/lang/String;


# instance fields
.field private mCurPos:I

.field private mCurrentPlaylistCursor:Landroid/database/Cursor;

.field private mCursorIdxs:[J

.field private mNowPlaying:[J

.field private mResolver:Landroid/content/ContentResolver;

.field private mService:Lcom/samsung/musicplus/service/IPlayerService;

.field private mSize:I

.field private mUri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 50
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v2

    const-string v1, "title"

    aput-object v1, v0, v3

    const-string v1, "artist"

    aput-object v1, v0, v4

    const-string v1, "duration"

    aput-object v1, v0, v5

    const-string v1, "album_id"

    aput-object v1, v0, v6

    sput-object v0, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_SIMPLE_COLUMNS:[Ljava/lang/String;

    .line 59
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v2

    const-string v1, "title"

    aput-object v1, v0, v3

    const-string v1, "artist"

    aput-object v1, v0, v4

    const-string v1, "duration"

    aput-object v1, v0, v5

    const-string v1, "album_id"

    aput-object v1, v0, v6

    const/4 v1, 0x5

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    sput-object v0, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_COLUMNS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/ContentResolver;Landroid/net/Uri;[J)V
    .registers 5
    .param p1, "resolver"    # Landroid/content/ContentResolver;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "list"    # [J

    .prologue
    .line 65
    invoke-direct {p0}, Landroid/database/AbstractCursor;-><init>()V

    .line 66
    iput-object p1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mResolver:Landroid/content/ContentResolver;

    .line 67
    iput-object p2, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mUri:Landroid/net/Uri;

    .line 69
    if-nez p3, :cond_d

    .line 70
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    .line 83
    :goto_c
    return-void

    .line 72
    :cond_d
    iput-object p3, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    .line 73
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    array-length v0, v0

    iput v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    .line 75
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/NowPlayingCursor;->getRealCursor([J)Landroid/database/Cursor;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    .line 76
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/NowPlayingCursor;->getRealCursorIndex(Landroid/database/Cursor;)[J

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCursorIdxs:[J

    .line 77
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCursorIdxs:[J

    array-length v0, v0

    goto :goto_c
.end method

.method public constructor <init>(Lcom/samsung/musicplus/service/IPlayerService;Landroid/content/ContentResolver;)V
    .registers 7
    .param p1, "service"    # Lcom/samsung/musicplus/service/IPlayerService;
    .param p2, "resolver"    # Landroid/content/ContentResolver;

    .prologue
    .line 87
    invoke-direct {p0}, Landroid/database/AbstractCursor;-><init>()V

    .line 89
    if-nez p1, :cond_13

    .line 90
    const-string v0, "NowPlayingCursor"

    const-string v1, "NowPlayingCursor : service is null."

    new-instance v2, Ljava/lang/Throwable;

    const-string v3, "NowPlayingCursor"

    invoke-direct {v2, v3}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 93
    :cond_13
    iput-object p1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    .line 94
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentBaseUri()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mUri:Landroid/net/Uri;

    .line 95
    iput-object p2, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mResolver:Landroid/content/ContentResolver;

    .line 96
    invoke-direct {p0}, Lcom/samsung/musicplus/player/NowPlayingCursor;->makeNowPlayingCursor2()V

    .line 98
    return-void
.end method

.method private dump()V
    .registers 5

    .prologue
    .line 325
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 326
    .local v1, "where":Ljava/lang/StringBuilder;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_8
    iget v2, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    if-ge v0, v2, :cond_21

    .line 327
    iget-object v2, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    aget-wide v2, v2, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 328
    iget v2, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_1e

    .line 329
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 332
    :cond_21
    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    const-string v2, "NowPlayingCursor: "

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    return-void
.end method

.method public static getNowPlayingArgs()Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    .registers 3

    .prologue
    .line 111
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;-><init>()V

    .line 113
    .local v0, "args":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    sget-object v1, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_COLUMNS:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iput-object v1, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->audioIdCol:Ljava/lang/String;

    .line 114
    sget-object v1, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_COLUMNS:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    iput-object v1, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text1Col:Ljava/lang/String;

    .line 115
    sget-object v1, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_COLUMNS:[Ljava/lang/String;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    iput-object v1, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text2Col:Ljava/lang/String;

    .line 116
    sget-object v1, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_COLUMNS:[Ljava/lang/String;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    iput-object v1, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->durationCol:Ljava/lang/String;

    .line 119
    sget-object v1, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_COLUMNS:[Ljava/lang/String;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    iput-object v1, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->samplingRateCol:Ljava/lang/String;

    .line 120
    sget-object v1, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_COLUMNS:[Ljava/lang/String;

    const/4 v2, 0x5

    aget-object v1, v1, v2

    iput-object v1, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->albumIdCol:Ljava/lang/String;

    .line 121
    sget-object v1, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_COLUMNS:[Ljava/lang/String;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    iput-object v1, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->bitDepthCol:Ljava/lang/String;

    .line 122
    return-object v0
.end method

.method private getRealCursor([J)Landroid/database/Cursor;
    .registers 12
    .param p1, "list"    # [J

    .prologue
    const/4 v4, 0x0

    .line 220
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mUri:Landroid/net/Uri;

    if-nez v0, :cond_d

    .line 222
    const-string v0, "MusicCursor"

    const-string v1, "getRealCursor() But uri is null, is service dying? or check service connection"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    :cond_c
    :goto_c
    return-object v4

    .line 227
    :cond_d
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 228
    .local v9, "where":Ljava/lang/StringBuilder;
    const-string v0, "_id IN ("

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    array-length v8, p1

    .line 230
    .local v8, "size":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_19
    if-ge v7, v8, :cond_2c

    .line 231
    aget-wide v0, p1, v7

    invoke-virtual {v9, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 232
    add-int/lit8 v0, v8, -0x1

    if-ge v7, v0, :cond_29

    .line 233
    const-string v0, ","

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    :cond_29
    add-int/lit8 v7, v7, 0x1

    goto :goto_19

    .line 236
    :cond_2c
    const-string v0, ")"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mUri:Landroid/net/Uri;

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingCursor;->getColumnNames()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "_id"

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 247
    .local v6, "c":Landroid/database/Cursor;
    if-eqz v6, :cond_c

    move-object v4, v6

    .line 250
    goto :goto_c
.end method

.method private getRealCursorIndex(Landroid/database/Cursor;)[J
    .registers 8
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 254
    if-nez p1, :cond_6

    .line 255
    const/4 v4, 0x0

    new-array v2, v4, [J

    .line 267
    :goto_5
    return-object v2

    .line 257
    :cond_6
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v3

    .line 258
    .local v3, "size":I
    new-array v2, v3, [J

    .line 259
    .local v2, "index":[J
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 260
    const-string v4, "_id"

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 262
    .local v0, "colidx":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_16
    if-ge v1, v3, :cond_24

    .line 263
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    aput-wide v4, v2, v1

    .line 264
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 262
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 266
    :cond_24
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    goto :goto_5
.end method

.method private makeNowPlayingCursor()V
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 146
    :try_start_1
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v4}, Lcom/samsung/musicplus/service/IPlayerService;->getQueue()[J

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_9} :catch_13

    .line 150
    :goto_9
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    array-length v4, v4

    iput v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    .line 154
    iget v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    if-nez v4, :cond_19

    .line 195
    :cond_12
    :goto_12
    return-void

    .line 147
    :catch_13
    move-exception v1

    .line 148
    .local v1, "ex":Landroid/os/RemoteException;
    new-array v4, v6, [J

    iput-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    goto :goto_9

    .line 158
    .end local v1    # "ex":Landroid/os/RemoteException;
    :cond_19
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/player/NowPlayingCursor;->getRealCursor([J)Landroid/database/Cursor;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    .line 159
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/player/NowPlayingCursor;->getRealCursorIndex(Landroid/database/Cursor;)[J

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCursorIdxs:[J

    .line 160
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCursorIdxs:[J

    array-length v3, v4

    .line 167
    .local v3, "size":I
    if-nez v3, :cond_3c

    .line 170
    :try_start_2e
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    const/4 v5, 0x0

    iget v6, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    invoke-interface {v4, v5, v6}, Lcom/samsung/musicplus/service/IPlayerService;->removeTracks(II)I
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_36} :catch_37

    goto :goto_12

    .line 171
    :catch_37
    move-exception v0

    .line 172
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_12

    .line 175
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_3c
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    iget-object v5, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCursorIdxs:[J

    invoke-direct {p0, v4, v5}, Lcom/samsung/musicplus/player/NowPlayingCursor;->removeDeletedItemsInDb([J[J)I

    move-result v2

    .line 176
    .local v2, "removednum":I
    if-lez v2, :cond_12

    .line 178
    :try_start_46
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v4}, Lcom/samsung/musicplus/service/IPlayerService;->getQueue()[J

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    .line 179
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    array-length v4, v4

    iput v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    .line 180
    iget v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    if-nez v4, :cond_12

    .line 181
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCursorIdxs:[J
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_46 .. :try_end_5a} :catch_5b

    goto :goto_12

    .line 184
    :catch_5b
    move-exception v0

    .line 185
    .restart local v0    # "e":Landroid/os/RemoteException;
    new-array v4, v6, [J

    iput-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    goto :goto_12
.end method

.method private makeNowPlayingCursor2()V
    .registers 3

    .prologue
    .line 127
    const/4 v1, 0x0

    new-array v1, v1, [J

    iput-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    .line 129
    :try_start_5
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_11

    .line 130
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->getOrganizedQueue()[J

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_11} :catch_1b

    .line 135
    :cond_11
    :goto_11
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    array-length v1, v1

    iput v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    .line 136
    iget v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    if-nez v1, :cond_20

    .line 142
    :goto_1a
    return-void

    .line 132
    :catch_1b
    move-exception v0

    .line 133
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_11

    .line 140
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_20
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/NowPlayingCursor;->getRealCursor([J)Landroid/database/Cursor;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    .line 141
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/NowPlayingCursor;->getRealCursorIndex(Landroid/database/Cursor;)[J

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCursorIdxs:[J

    goto :goto_1a
.end method

.method private removeDeletedItemsInDb([J[J)I
    .registers 13
    .param p1, "prevList"    # [J
    .param p2, "realList"    # [J

    .prologue
    const/4 v6, 0x0

    .line 203
    const/4 v3, 0x0

    .line 204
    .local v3, "removed":I
    :try_start_2
    array-length v7, p1

    add-int/lit8 v2, v7, -0x1

    .local v2, "i":I
    :goto_5
    if-ltz v2, :cond_37

    .line 205
    aget-wide v4, p1, v2

    .line 206
    .local v4, "trackid":J
    invoke-static {p2, v4, v5}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v0

    .line 207
    .local v0, "crsridx":I
    if-gez v0, :cond_2e

    .line 208
    const-string v7, "MusicNowPlaying"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "item no longer exists in db: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    iget-object v7, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v7, v4, v5}, Lcom/samsung/musicplus/service/IPlayerService;->removeTrack(J)I
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2c} :catch_31

    move-result v7

    add-int/2addr v3, v7

    .line 204
    :cond_2e
    add-int/lit8 v2, v2, -0x1

    goto :goto_5

    .line 213
    .end local v0    # "crsridx":I
    .end local v2    # "i":I
    .end local v4    # "trackid":J
    :catch_31
    move-exception v1

    .line 214
    .local v1, "ex":Landroid/os/RemoteException;
    new-array v7, v6, [J

    iput-object v7, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    move v3, v6

    .line 215
    .end local v1    # "ex":Landroid/os/RemoteException;
    .end local v3    # "removed":I
    :cond_37
    return v3
.end method


# virtual methods
.method public close()V
    .registers 2

    .prologue
    .line 429
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_9

    .line 430
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 432
    :cond_9
    return-void
.end method

.method public deactivate()V
    .registers 2

    .prologue
    .line 414
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_9

    .line 415
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->deactivate()V

    .line 417
    :cond_9
    return-void
.end method

.method public getColumnNames()[Ljava/lang/String;
    .registers 3

    .prologue
    .line 408
    sget-object v0, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_COLUMNS:[Ljava/lang/String;

    :goto_c
    return-object v0

    :cond_d
    sget-object v0, Lcom/samsung/musicplus/player/NowPlayingCursor;->NOW_PLAYING_SIMPLE_COLUMNS:[Ljava/lang/String;

    goto :goto_c
.end method

.method public getCount()I
    .registers 2

    .prologue
    .line 272
    iget v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    return v0
.end method

.method public getDouble(I)D
    .registers 4
    .param p1, "column"    # I

    .prologue
    .line 384
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_b

    .line 385
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v0

    .line 387
    :goto_a
    return-wide v0

    :cond_b
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    goto :goto_a
.end method

.method public getFloat(I)F
    .registers 3
    .param p1, "column"    # I

    .prologue
    .line 376
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_b

    .line 377
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getFloat(I)F

    move-result v0

    .line 379
    :goto_a
    return v0

    :cond_b
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_a
.end method

.method public getInt(I)I
    .registers 4
    .param p1, "column"    # I

    .prologue
    .line 357
    :try_start_0
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v1, p1}, Landroid/database/Cursor;->getInt(I)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_7

    move-result v1

    .line 360
    :goto_6
    return v1

    .line 358
    :catch_7
    move-exception v0

    .line 359
    .local v0, "ex":Ljava/lang/Exception;
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/NowPlayingCursor;->onChange(Z)V

    .line 360
    const/4 v1, 0x0

    goto :goto_6
.end method

.method public getLong(I)J
    .registers 5
    .param p1, "column"    # I

    .prologue
    .line 367
    :try_start_0
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v1, p1}, Landroid/database/Cursor;->getLong(I)J
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_7

    move-result-wide v1

    .line 370
    :goto_6
    return-wide v1

    .line 368
    :catch_7
    move-exception v0

    .line 369
    .local v0, "ex":Ljava/lang/Exception;
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/NowPlayingCursor;->onChange(Z)V

    .line 370
    const-wide/16 v1, 0x0

    goto :goto_6
.end method

.method public getShort(I)S
    .registers 3
    .param p1, "column"    # I

    .prologue
    .line 348
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_b

    .line 349
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getShort(I)S

    move-result v0

    .line 351
    :goto_a
    return v0

    :cond_b
    const/4 v0, -0x1

    goto :goto_a
.end method

.method public getString(I)Ljava/lang/String;
    .registers 4
    .param p1, "column"    # I

    .prologue
    .line 339
    :try_start_0
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v1, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_7

    move-result-object v1

    .line 342
    :goto_6
    return-object v1

    .line 340
    :catch_7
    move-exception v0

    .line 341
    .local v0, "ex":Ljava/lang/Exception;
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/NowPlayingCursor;->onChange(Z)V

    .line 342
    const-string v1, ""

    goto :goto_6
.end method

.method public getType(I)I
    .registers 3
    .param p1, "column"    # I

    .prologue
    .line 392
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_b

    .line 393
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getType(I)I

    move-result v0

    .line 395
    :goto_a
    return v0

    :cond_b
    const/4 v0, -0x1

    goto :goto_a
.end method

.method public isClosed()Z
    .registers 2

    .prologue
    .line 421
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_b

    .line 422
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    .line 424
    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x1

    goto :goto_a
.end method

.method public isNull(I)Z
    .registers 3
    .param p1, "column"    # I

    .prologue
    .line 400
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_b

    .line 401
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    .line 403
    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x1

    goto :goto_a
.end method

.method public moveItem(II)V
    .registers 5
    .param p1, "from"    # I
    .param p2, "to"    # I

    .prologue
    .line 317
    :try_start_0
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v0, p1, p2}, Lcom/samsung/musicplus/service/IPlayerService;->moveQueueItem(II)V

    .line 318
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v0}, Lcom/samsung/musicplus/service/IPlayerService;->getQueue()[J

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    .line 319
    const/4 v0, -0x1

    iget v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurPos:I

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/player/NowPlayingCursor;->onMove(II)Z
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_13} :catch_14

    .line 322
    :goto_13
    return-void

    .line 320
    :catch_14
    move-exception v0

    goto :goto_13
.end method

.method public onMove(II)Z
    .registers 8
    .param p1, "oldPosition"    # I
    .param p2, "newPosition"    # I

    .prologue
    const/4 v3, 0x1

    .line 277
    if-ne p1, p2, :cond_4

    .line 295
    :goto_3
    return v3

    .line 281
    :cond_4
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    if-eqz v4, :cond_15

    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCursorIdxs:[J

    if-eqz v4, :cond_15

    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    array-length v4, v4

    if-ge p2, v4, :cond_15

    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    if-nez v4, :cond_17

    .line 283
    :cond_15
    const/4 v3, 0x0

    goto :goto_3

    .line 290
    :cond_17
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    aget-wide v1, v4, p2

    .line 291
    .local v1, "newid":J
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCursorIdxs:[J

    invoke-static {v4, v1, v2}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v0

    .line 292
    .local v0, "crsridx":I
    iget-object v4, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurrentPlaylistCursor:Landroid/database/Cursor;

    invoke-interface {v4, v0}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 293
    iput p2, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurPos:I

    goto :goto_3
.end method

.method public removeItem(I)Z
    .registers 6
    .param p1, "which"    # I

    .prologue
    .line 300
    :try_start_0
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p1, p1}, Lcom/samsung/musicplus/service/IPlayerService;->removeTracks(II)I

    move-result v1

    if-nez v1, :cond_a

    .line 301
    const/4 v1, 0x0

    .line 312
    :goto_9
    return v1

    .line 303
    :cond_a
    move v0, p1

    .line 304
    .local v0, "i":I
    iget v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    .line 305
    :goto_11
    iget v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mSize:I

    if-ge v0, v1, :cond_22

    .line 306
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    iget-object v2, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mNowPlaying:[J

    add-int/lit8 v3, v0, 0x1

    aget-wide v2, v2, v3

    aput-wide v2, v1, v0

    .line 307
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 309
    :cond_22
    const/4 v1, -0x1

    iget v2, p0, Lcom/samsung/musicplus/player/NowPlayingCursor;->mCurPos:I

    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/player/NowPlayingCursor;->onMove(II)Z
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_28} :catch_2a

    .line 312
    .end local v0    # "i":I
    :goto_28
    const/4 v1, 0x1

    goto :goto_9

    .line 310
    :catch_2a
    move-exception v1

    goto :goto_28
.end method

.method public requery()Z
    .registers 2

    .prologue
    .line 436
    const/4 v0, 0x1

    return v0
.end method
