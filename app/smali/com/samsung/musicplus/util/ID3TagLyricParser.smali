.class public Lcom/samsung/musicplus/util/ID3TagLyricParser;
.super Ljava/lang/Object;
.source "ID3TagLyricParser.java"

# interfaces
.implements Lcom/samsung/musicplus/util/LyricsLoader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/util/ID3TagLyricParser$1;,
        Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;,
        Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;,
        Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;,
        Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;
    }
.end annotation


# static fields
.field private static final ID3_HEADER_IDENTIFIER:Ljava/lang/String; = "494433"

.field private static final SHOW_ID3TAG_LOG:Z = false

.field private static final TAG:Ljava/lang/String; = "MusicLyric"

.field private static sAllTagSize:I

.field private static sFile:Ljava/io/RandomAccessFile;

.field private static sIsCancel:Z

.field private static sLyricParser:Lcom/samsung/musicplus/util/ID3TagLyricParser;

.field private static sMajorVersion:B


# instance fields
.field private mLyricParserHandler:Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;

.field private mLyricThread:Landroid/os/HandlerThread;

.field private mUiUpdateHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 100
    const/4 v0, 0x0

    sput-boolean v0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sIsCancel:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/util/ID3TagLyricParser;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/util/ID3TagLyricParser;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mUiUpdateHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/util/ID3TagLyricParser;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/util/ID3TagLyricParser;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->getLyricFromFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/samsung/musicplus/util/ID3TagLyricParser;
    .registers 3
    .param p0, "c"    # Landroid/content/Context;

    .prologue
    .line 111
    sget-object v0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sLyricParser:Lcom/samsung/musicplus/util/ID3TagLyricParser;

    if-nez v0, :cond_18

    .line 112
    const-class v1, Lcom/samsung/musicplus/util/ID3TagLyricParser;

    monitor-enter v1

    .line 113
    :try_start_7
    sget-object v0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sLyricParser:Lcom/samsung/musicplus/util/ID3TagLyricParser;

    if-nez v0, :cond_17

    .line 114
    new-instance v0, Lcom/samsung/musicplus/util/ID3TagLyricParser;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ID3TagLyricParser;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sLyricParser:Lcom/samsung/musicplus/util/ID3TagLyricParser;

    .line 115
    sget-object v0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sLyricParser:Lcom/samsung/musicplus/util/ID3TagLyricParser;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->start(Landroid/content/Context;)V

    .line 117
    :cond_17
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_1b

    .line 119
    :cond_18
    sget-object v0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sLyricParser:Lcom/samsung/musicplus/util/ID3TagLyricParser;

    return-object v0

    .line 117
    :catchall_1b
    move-exception v0

    :try_start_1c
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw v0
.end method

.method private static getLyric()Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 276
    new-instance v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;

    invoke-direct {v3, v4}, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;-><init>(Lcom/samsung/musicplus/util/ID3TagLyricParser$1;)V

    .line 278
    .local v3, "tag":Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;
    :goto_6
    sget-object v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v6, v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->type:[B

    invoke-virtual {v5, v6}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_15

    .line 279
    sget-boolean v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sIsCancel:Z

    if-eqz v5, :cond_16

    .line 326
    :cond_15
    :goto_15
    return-object v4

    .line 286
    :cond_16
    sget-object v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v6, v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->size:[B

    invoke-virtual {v5, v6}, Ljava/io/RandomAccessFile;->read([B)I

    .line 288
    const/4 v2, 0x0

    .line 290
    .local v2, "size":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1f
    iget-object v5, v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->size:[B

    array-length v5, v5

    if-ge v0, v5, :cond_56

    .line 291
    sget-boolean v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sIsCancel:Z

    if-nez v5, :cond_15

    .line 297
    sget-byte v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sMajorVersion:B

    const/4 v6, 0x3

    if-ne v5, v6, :cond_40

    .line 298
    iget-object v5, v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->size:[B

    aget-byte v5, v5, v0

    and-int/lit16 v5, v5, 0xff

    iget-object v6, v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->size:[B

    array-length v6, v6

    add-int/lit8 v7, v0, 0x1

    sub-int/2addr v6, v7

    mul-int/lit8 v6, v6, 0x8

    shl-int/2addr v5, v6

    or-int/2addr v2, v5

    .line 290
    :cond_3d
    :goto_3d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 299
    :cond_40
    sget-byte v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sMajorVersion:B

    const/4 v6, 0x4

    if-ne v5, v6, :cond_3d

    .line 301
    iget-object v5, v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->size:[B

    aget-byte v5, v5, v0

    and-int/lit8 v5, v5, 0x7f

    iget-object v6, v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->size:[B

    array-length v6, v6

    add-int/lit8 v7, v0, 0x1

    sub-int/2addr v6, v7

    mul-int/lit8 v6, v6, 0x7

    shl-int/2addr v5, v6

    or-int/2addr v2, v5

    goto :goto_3d

    .line 305
    :cond_56
    iget-object v5, v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->type:[B

    const-string v6, "ISO-8859-1"

    invoke-static {v5, v6}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toString([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 311
    .local v1, "id3tag":Ljava/lang/String;
    if-nez v2, :cond_62

    .line 312
    const/16 v2, 0x8

    .line 315
    :cond_62
    sget v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sAllTagSize:I

    sub-int/2addr v5, v2

    sput v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sAllTagSize:I

    const/4 v6, 0x1

    if-lt v5, v6, :cond_15

    .line 319
    sget-object v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v6, v3, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->flag:[B

    invoke-virtual {v5, v6}, Ljava/io/RandomAccessFile;->read([B)I

    .line 321
    const-string v5, "USLT"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7e

    .line 322
    invoke-static {v2}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->parsingLyric(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_15

    .line 324
    :cond_7e
    sget-object v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v5, v2}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    goto :goto_6
.end method

.method private declared-synchronized getLyricFromFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    invoke-static {p1}, Lcom/sori/plus/Lyrics;->forPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :sori_plus_no_yt_lyric

    return-object v0

    :sori_plus_no_yt_lyric

    const/4 v1, 0x0

    .line 214
    monitor-enter p0

    if-nez p1, :cond_d

    .line 215
    :try_start_4
    const-string v2, "MusicLyric"

    const-string v3, "getLyricFromFile() - path is null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_47

    .line 237
    :cond_b
    :goto_b
    monitor-exit p0

    return-object v1

    .line 220
    :cond_d
    :try_start_d
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    invoke-direct {v2, p1, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    .line 221
    invoke-static {}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->isId3Tag()Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 223
    const/4 v2, 0x0

    sput-boolean v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sIsCancel:Z

    .line 224
    invoke-static {}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->getLyric()Ljava/lang/String;
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_22} :catch_6e
    .catchall {:try_start_d .. :try_end_22} :catchall_ad

    move-result-object v1

    .line 230
    :try_start_23
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    if-eqz v2, :cond_b

    .line 231
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_2c} :catch_2d
    .catchall {:try_start_23 .. :try_end_2c} :catchall_47

    goto :goto_b

    .line 233
    :catch_2d
    move-exception v0

    .line 234
    .local v0, "e":Ljava/io/IOException;
    :try_start_2e
    const-string v2, "MusicLyric"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IOException when closing file : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catchall {:try_start_2e .. :try_end_46} :catchall_47

    goto :goto_b

    .line 214
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_47
    move-exception v1

    monitor-exit p0

    throw v1

    .line 230
    :cond_4a
    :try_start_4a
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    if-eqz v2, :cond_b

    .line 231
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_53} :catch_54
    .catchall {:try_start_4a .. :try_end_53} :catchall_47

    goto :goto_b

    .line 233
    :catch_54
    move-exception v0

    .line 234
    .restart local v0    # "e":Ljava/io/IOException;
    :try_start_55
    const-string v2, "MusicLyric"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IOException when closing file : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6d
    .catchall {:try_start_55 .. :try_end_6d} :catchall_47

    goto :goto_b

    .line 226
    .end local v0    # "e":Ljava/io/IOException;
    :catch_6e
    move-exception v0

    .line 227
    .restart local v0    # "e":Ljava/io/IOException;
    :try_start_6f
    const-string v2, "MusicLyric"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IOException when get lyric from file : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_87
    .catchall {:try_start_6f .. :try_end_87} :catchall_ad

    .line 230
    :try_start_87
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    if-eqz v2, :cond_b

    .line 231
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_87 .. :try_end_90} :catch_92
    .catchall {:try_start_87 .. :try_end_90} :catchall_47

    goto/16 :goto_b

    .line 233
    :catch_92
    move-exception v0

    .line 234
    :try_start_93
    const-string v2, "MusicLyric"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IOException when closing file : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ab
    .catchall {:try_start_93 .. :try_end_ab} :catchall_47

    goto/16 :goto_b

    .line 229
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_ad
    move-exception v1

    .line 230
    :try_start_ae
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    if-eqz v2, :cond_b7

    .line 231
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b7
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b7} :catch_b8
    .catchall {:try_start_ae .. :try_end_b7} :catchall_47

    .line 235
    :cond_b7
    :goto_b7
    :try_start_b7
    throw v1

    .line 233
    :catch_b8
    move-exception v0

    .line 234
    .restart local v0    # "e":Ljava/io/IOException;
    const-string v2, "MusicLyric"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IOException when closing file : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d1
    .catchall {:try_start_b7 .. :try_end_d1} :catchall_47

    goto :goto_b7
.end method

.method private static isDescripto([B)Z
    .registers 3
    .param p0, "input"    # [B

    .prologue
    .line 401
    invoke-static {p0}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toHexString([B)Ljava/lang/String;

    move-result-object v0

    .line 402
    .local v0, "descripto":Ljava/lang/String;
    const-string v1, "FFFE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "FEFF"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    :cond_14
    const/4 v1, 0x1

    :goto_15
    return v1

    :cond_16
    const/4 v1, 0x0

    goto :goto_15
.end method

.method private static isId3Tag()Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v7, 0x0

    .line 243
    const/4 v2, 0x0

    .line 244
    .local v2, "isId3Tag":Z
    new-instance v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;-><init>(Lcom/samsung/musicplus/util/ID3TagLyricParser$1;)V

    .line 245
    .local v0, "header":Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;
    sput-byte v7, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sMajorVersion:B

    .line 246
    sget-object v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 248
    sget-object v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v4, v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->identifier:[B

    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->read([B)I

    .line 249
    const-string v3, "494433"

    iget-object v4, v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->identifier:[B

    invoke-static {v4}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toHexString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_61

    .line 251
    sget-object v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v4, v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->version:[B

    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->read([B)I

    .line 252
    sget-object v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v4, v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->flags:[B

    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->read([B)I

    .line 253
    sget-object v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v4, v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->size:[B

    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->read([B)I

    .line 255
    sput v7, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sAllTagSize:I

    .line 256
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3e
    iget-object v3, v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->size:[B

    array-length v3, v3

    if-ge v1, v3, :cond_5a

    .line 257
    sget v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sAllTagSize:I

    iget-object v4, v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->size:[B

    aget-byte v4, v4, v1

    and-int/lit8 v4, v4, 0x7f

    iget-object v5, v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->size:[B

    array-length v5, v5

    add-int/lit8 v6, v1, 0x1

    sub-int/2addr v5, v6

    mul-int/lit8 v5, v5, 0x7

    shl-int/2addr v4, v5

    or-int/2addr v3, v4

    sput v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sAllTagSize:I

    .line 256
    add-int/lit8 v1, v1, 0x1

    goto :goto_3e

    .line 259
    :cond_5a
    iget-object v3, v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->version:[B

    aget-byte v3, v3, v7

    sput-byte v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sMajorVersion:B

    .line 267
    const/4 v2, 0x1

    .line 272
    .end local v1    # "i":I
    :cond_61
    return v2
.end method

.method private static isKiesLyric([B)Z
    .registers 12
    .param p0, "content"    # [B

    .prologue
    const/16 v10, 0x10

    const/16 v9, 0x8

    const/4 v8, 0x2

    .line 437
    const/4 v3, 0x0

    .line 439
    .local v3, "isKiesLyric":Z
    array-length v6, p0

    if-le v6, v9, :cond_45

    const/4 v6, 0x0

    aget-byte v6, p0, v6

    if-nez v6, :cond_45

    const/4 v6, 0x1

    aget-byte v6, p0, v6

    const/16 v7, 0x5b

    if-ne v6, v7, :cond_45

    aget-byte v6, p0, v8

    const/16 v7, 0x4d

    if-ne v6, v7, :cond_45

    const/4 v6, 0x3

    aget-byte v6, p0, v6

    const/16 v7, 0x5f

    if-ne v6, v7, :cond_45

    const/4 v6, 0x4

    aget-byte v6, p0, v6

    const/16 v7, 0x43

    if-ne v6, v7, :cond_45

    const/4 v6, 0x5

    aget-byte v6, p0, v6

    const/16 v7, 0x49

    if-ne v6, v7, :cond_45

    const/4 v6, 0x6

    aget-byte v6, p0, v6

    const/16 v7, 0x54

    if-ne v6, v7, :cond_45

    const/4 v6, 0x7

    aget-byte v6, p0, v6

    const/16 v7, 0x59

    if-ne v6, v7, :cond_45

    aget-byte v6, p0, v9

    const/16 v7, 0x5d

    if-ne v6, v7, :cond_45

    .line 442
    const/4 v3, 0x1

    .line 446
    :cond_45
    array-length v6, p0

    if-le v6, v10, :cond_73

    .line 448
    :try_start_48
    const-string v6, "EUC-KR"

    invoke-static {p0, v6}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toString([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 449
    .local v5, "strContent":Ljava/lang/String;
    if-eqz v5, :cond_74

    .line 450
    const-string v6, "["

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 451
    .local v4, "start":I
    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 452
    .local v1, "end":I
    if-lez v4, :cond_73

    if-lez v1, :cond_73

    if-ge v4, v1, :cond_73

    sub-int v6, v1, v4

    if-lt v6, v8, :cond_73

    .line 453
    add-int/lit8 v2, v1, 0x1

    .local v2, "i":I
    :goto_68
    if-ge v2, v10, :cond_73

    .line 454
    aget-byte v6, p0, v2
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_6c} :catch_76

    if-nez v6, :cond_72

    .line 455
    const/4 v3, 0x1

    .line 453
    add-int/lit8 v2, v2, 0x1

    goto :goto_68

    .line 457
    :cond_72
    const/4 v3, 0x0

    .line 469
    .end local v1    # "end":I
    .end local v2    # "i":I
    .end local v4    # "start":I
    .end local v5    # "strContent":Ljava/lang/String;
    :cond_73
    :goto_73
    return v3

    .line 463
    .restart local v5    # "strContent":Ljava/lang/String;
    :cond_74
    const/4 v3, 0x0

    goto :goto_73

    .line 465
    .end local v5    # "strContent":Ljava/lang/String;
    :catch_76
    move-exception v0

    .line 466
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_73
.end method

.method private static isNull([B)Z
    .registers 3
    .param p0, "input"    # [B

    .prologue
    .line 407
    const-string v0, "0000"

    invoke-static {p0}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private static nonUnicodeParsing(Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;I)Ljava/lang/String;
    .registers 7
    .param p0, "tag"    # Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 412
    sget-object v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v4, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->nonUnicodDescripto:[B

    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->read([B)I

    .line 414
    iget-object v3, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->nonUnicodDescripto:[B

    array-length v3, v3

    sub-int v1, p1, v3

    .line 415
    .local v1, "contentSize":I
    if-gtz v1, :cond_10

    .line 416
    const/4 v2, 0x0

    .line 433
    :cond_f
    :goto_f
    return-object v2

    .line 419
    :cond_10
    new-array v0, v1, [B

    .line 421
    .local v0, "content":[B
    sget-object v3, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, v0}, Ljava/io/RandomAccessFile;->read([B)I

    .line 423
    const/4 v2, 0x0

    .line 424
    .local v2, "lyric":Ljava/lang/String;
    invoke-static {v0}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->isKiesLyric([B)Z

    move-result v3

    if-nez v3, :cond_f

    .line 425
    const-string v3, "EUC-KR"

    invoke-static {v0, v3}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toStringWithNewLine([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_f
.end method

.method private parserCancel()V
    .registers 2

    .prologue
    .line 206
    const/4 v0, 0x1

    sput-boolean v0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sIsCancel:Z

    .line 207
    return-void
.end method

.method private static parsingLyric(I)Ljava/lang/String;
    .registers 5
    .param p0, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 330
    new-instance v1, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;-><init>(Lcom/samsung/musicplus/util/ID3TagLyricParser$1;)V

    .line 332
    .local v1, "tag":Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v3, v1, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->encoding:[B

    invoke-virtual {v2, v3}, Ljava/io/RandomAccessFile;->read([B)I

    .line 333
    sget-object v2, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    iget-object v3, v1, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->language:[B

    invoke-virtual {v2, v3}, Ljava/io/RandomAccessFile;->read([B)I

    .line 334
    const/4 v0, 0x0

    .line 336
    .local v0, "lyric":Ljava/lang/String;
    const-string v2, "01"

    iget-object v3, v1, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->encoding:[B

    invoke-static {v3}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 337
    iget-object v2, v1, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->encoding:[B

    array-length v2, v2

    iget-object v3, v1, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->language:[B

    array-length v3, v3

    add-int/2addr v2, v3

    sub-int v2, p0, v2

    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->unicodeParsing(Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;I)Ljava/lang/String;

    move-result-object v0

    .line 341
    :cond_30
    :goto_30
    return-object v0

    .line 338
    :cond_31
    const-string v2, "00"

    iget-object v3, v1, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->encoding:[B

    invoke-static {v3}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 339
    iget-object v2, v1, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->encoding:[B

    array-length v2, v2

    iget-object v3, v1, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->language:[B

    array-length v3, v3

    add-int/2addr v2, v3

    sub-int v2, p0, v2

    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->nonUnicodeParsing(Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_30
.end method

.method private start(Landroid/content/Context;)V
    .registers 5
    .param p1, "c"    # Landroid/content/Context;

    .prologue
    .line 126
    const-string v0, "MusicLyric"

    const-string v1, "ID3TagParser start creating"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "lyric worker"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mLyricThread:Landroid/os/HandlerThread;

    .line 128
    iget-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mLyricThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 129
    new-instance v0, Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;

    iget-object v1, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mLyricThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;-><init>(Lcom/samsung/musicplus/util/ID3TagLyricParser;Landroid/os/Looper;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mLyricParserHandler:Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;

    .line 130
    const-string v0, "MusicLyric"

    const-string v1, "ID3TagParser end creating"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    return-void
.end method

.method public static toHexString(B)Ljava/lang/String;
    .registers 4
    .param p0, "b"    # B

    .prologue
    const/16 v2, 0x10

    .line 498
    new-instance v0, Ljava/lang/StringBuffer;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 499
    .local v0, "result":Ljava/lang/StringBuffer;
    and-int/lit16 v1, p0, 0xf0

    shr-int/lit8 v1, v1, 0x4

    invoke-static {v1, v2}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 500
    and-int/lit8 v1, p0, 0xf

    invoke-static {v1, v2}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 501
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static toHexString([B)Ljava/lang/String;
    .registers 8
    .param p0, "bytes"    # [B

    .prologue
    const/16 v6, 0x10

    .line 519
    if-nez p0, :cond_6

    .line 520
    const/4 v5, 0x0

    .line 528
    :goto_5
    return-object v5

    .line 523
    :cond_6
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    .line 524
    .local v4, "result":Ljava/lang/StringBuffer;
    move-object v0, p0

    .local v0, "arr$":[B
    array-length v3, v0

    .local v3, "len$":I
    const/4 v2, 0x0

    .local v2, "i$":I
    :goto_e
    if-ge v2, v3, :cond_29

    aget-byte v1, v0, v2

    .line 525
    .local v1, "b":B
    and-int/lit16 v5, v1, 0xf0

    shr-int/lit8 v5, v5, 0x4

    invoke-static {v5, v6}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 526
    and-int/lit8 v5, v1, 0xf

    invoke-static {v5, v6}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 524
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 528
    .end local v1    # "b":B
    :cond_29
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_5
.end method

.method public static toString(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 6
    .param p0, "stream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 591
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 592
    .local v0, "br":Ljava/io/BufferedReader;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 593
    .local v2, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 594
    .local v1, "line":Ljava/lang/String;
    :goto_10
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2d

    .line 595
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10

    .line 597
    :cond_2d
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 598
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method public static toString([BLjava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p0, "bytes"    # [B
    .param p1, "enc"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 560
    const/4 v2, 0x0

    .line 562
    .local v2, "reader":Ljava/io/BufferedReader;
    :try_start_1
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v5, v6, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v3, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_10
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_10} :catch_2d

    .line 567
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .local v3, "reader":Ljava/io/BufferedReader;
    const/4 v1, 0x0

    .line 568
    .local v1, "line":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 571
    .local v4, "sb":Ljava/lang/StringBuilder;
    :goto_16
    :try_start_16
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 572
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1f} :catch_20
    .catchall {:try_start_16 .. :try_end_1f} :catchall_37

    goto :goto_16

    .line 574
    :catch_20
    move-exception v0

    .line 575
    .local v0, "e":Ljava/io/IOException;
    :try_start_21
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_37

    .line 577
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 580
    .end local v0    # "e":Ljava/io/IOException;
    :goto_27
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v2, v3

    .end local v1    # "line":Ljava/lang/String;
    .end local v3    # "reader":Ljava/io/BufferedReader;
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .restart local v2    # "reader":Ljava/io/BufferedReader;
    :goto_2c
    return-object v5

    .line 563
    :catch_2d
    move-exception v0

    .line 564
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 565
    const/4 v5, 0x0

    goto :goto_2c

    .line 577
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "line":Ljava/lang/String;
    .restart local v3    # "reader":Ljava/io/BufferedReader;
    .restart local v4    # "sb":Ljava/lang/StringBuilder;
    :cond_33
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    goto :goto_27

    :catchall_37
    move-exception v5

    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    throw v5
.end method

.method public static toStringWithNewLine([BLjava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p0, "bytes"    # [B
    .param p1, "enc"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 535
    const/4 v2, 0x0

    .line 537
    .local v2, "reader":Ljava/io/BufferedReader;
    :try_start_1
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v5, v6, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v3, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_10
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_10} :catch_40

    .line 542
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .local v3, "reader":Ljava/io/BufferedReader;
    const/4 v1, 0x0

    .line 543
    .local v1, "line":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 546
    .local v4, "sb":Ljava/lang/StringBuilder;
    :goto_16
    :try_start_16
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_46

    .line 547
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_32} :catch_33
    .catchall {:try_start_16 .. :try_end_32} :catchall_53

    goto :goto_16

    .line 550
    :catch_33
    move-exception v0

    .line 551
    .local v0, "e":Ljava/io/IOException;
    :try_start_34
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_53

    .line 553
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 556
    .end local v0    # "e":Ljava/io/IOException;
    :goto_3a
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v2, v3

    .end local v1    # "line":Ljava/lang/String;
    .end local v3    # "reader":Ljava/io/BufferedReader;
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .restart local v2    # "reader":Ljava/io/BufferedReader;
    :goto_3f
    return-object v5

    .line 538
    :catch_40
    move-exception v0

    .line 539
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 540
    const/4 v5, 0x0

    goto :goto_3f

    .line 549
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "line":Ljava/lang/String;
    .restart local v3    # "reader":Ljava/io/BufferedReader;
    .restart local v4    # "sb":Ljava/lang/StringBuilder;
    :cond_46
    :try_start_46
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_4f} :catch_33
    .catchall {:try_start_46 .. :try_end_4f} :catchall_53

    .line 553
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    goto :goto_3a

    :catchall_53
    move-exception v5

    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    throw v5
.end method

.method private static unicodeParsing(Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;I)Ljava/lang/String;
    .registers 11
    .param p0, "tag"    # Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 345
    const/4 v4, 0x2

    new-array v3, v4, [B

    .line 346
    .local v3, "tempDescripto":[B
    :cond_4
    :goto_4
    sget-object v4, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v4, v3}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_39

    .line 347
    sget-boolean v4, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sIsCancel:Z

    if-eqz v4, :cond_12

    .line 397
    :cond_11
    :goto_11
    return-object v2

    .line 353
    :cond_12
    array-length v4, v3

    sub-int/2addr p1, v4

    .line 357
    invoke-static {v3}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->isDescripto([B)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 358
    invoke-virtual {v3}, [B->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    iput-object v4, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->unicodDescripto:[B

    goto :goto_4

    .line 361
    :cond_23
    invoke-static {v3}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->isNull([B)Z

    move-result v4

    if-nez v4, :cond_4

    .line 366
    array-length v4, v3

    add-int/2addr p1, v4

    .line 367
    sget-object v4, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    sget-object v5, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v5

    array-length v7, v3

    int-to-long v7, v7

    sub-long/2addr v5, v7

    invoke-virtual {v4, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 371
    :cond_39
    if-lez p1, :cond_11

    .line 375
    new-array v0, p1, [B

    .line 377
    .local v0, "content":[B
    sget-object v4, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sFile:Ljava/io/RandomAccessFile;

    invoke-virtual {v4, v0}, Ljava/io/RandomAccessFile;->read([B)I

    .line 379
    const/4 v2, 0x0

    .line 385
    .local v2, "lyric":Ljava/lang/String;
    iget-object v4, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->unicodDescripto:[B

    invoke-static {v4}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    .line 386
    .local v1, "descripto":Ljava/lang/String;
    const-string v4, "FFFE"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_58

    .line 387
    const-string v4, "UTF-16LE"

    invoke-static {v0, v4}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toStringWithNewLine([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_11

    .line 388
    :cond_58
    const-string v4, "FEFF"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 389
    const-string v4, "UTF-16BE"

    invoke-static {v0, v4}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->toStringWithNewLine([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_11
.end method


# virtual methods
.method public getLyricInBackgroud(Ljava/lang/String;)V
    .registers 5
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    const/16 v2, 0x190

    .line 147
    iget-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mLyricParserHandler:Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;->removeMessages(I)V

    .line 148
    invoke-direct {p0}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->parserCancel()V

    .line 149
    iget-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mLyricParserHandler:Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;

    iget-object v1, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mLyricParserHandler:Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;

    invoke-virtual {v1, v2, p1}, Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;->sendMessage(Landroid/os/Message;)Z

    .line 150
    return-void
.end method

.method public loadLyrics(Landroid/os/Handler;Ljava/lang/String;)V
    .registers 3
    .param p1, "uiHandler"    # Landroid/os/Handler;
    .param p2, "path"    # Ljava/lang/String;

    .prologue
    .line 479
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->setCallbackHandler(Landroid/os/Handler;)V

    .line 480
    invoke-virtual {p0, p2}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->getLyricInBackgroud(Ljava/lang/String;)V

    .line 481
    return-void
.end method

.method public quit()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 195
    iput-object v1, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mUiUpdateHandler:Landroid/os/Handler;

    .line 196
    iget-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mLyricParserHandler:Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/util/ID3TagLyricParser$LyricParseHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 197
    iget-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mLyricThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 198
    sput-object v1, Lcom/samsung/musicplus/util/ID3TagLyricParser;->sLyricParser:Lcom/samsung/musicplus/util/ID3TagLyricParser;

    .line 199
    return-void
.end method

.method public release()V
    .registers 1

    .prologue
    .line 474
    invoke-virtual {p0}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->quit()V

    .line 475
    return-void
.end method

.method public setCallbackHandler(Landroid/os/Handler;)V
    .registers 2
    .param p1, "h"    # Landroid/os/Handler;

    .prologue
    .line 138
    iput-object p1, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser;->mUiUpdateHandler:Landroid/os/Handler;

    .line 139
    return-void
.end method
