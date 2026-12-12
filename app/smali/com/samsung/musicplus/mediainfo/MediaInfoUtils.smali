.class public Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;
.super Ljava/lang/Object;
.source "MediaInfoUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    }
.end annotation


# static fields
.field private static final BIT_DEPTH:Ljava/lang/String; = "bit_depth"

.field private static final CHOOSER_THEME_DEVICE_DEFAULT:I = 0x1

.field private static final CHOOSER_THEME_DEVICE_DEFAULT_LIGHT:I = 0x2

.field private static final GENRE_NAME:Ljava/lang/String; = "genre_name"

.field private static final MEDIA_META_DATA_COLS:[Ljava/lang/String;

.field private static final SAMPLING_RATE:Ljava/lang/String; = "sampling_rate"

.field private static sMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 40
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "_id"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "title"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "artist"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "album"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "genre_name"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "track"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "year"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "mime_type"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "_size"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "_data"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "album_id"

    aput-object v2, v0, v1

    sput-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    return-void
.end method

.method public static adjustMetaData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p0, "title"    # Ljava/lang/String;
    .param p1, "artist"    # Ljava/lang/String;
    .param p2, "album"    # Ljava/lang/String;

    .prologue
    .line 117
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->sMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    iput-object p0, v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->title:Ljava/lang/String;

    .line 118
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->sMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    iput-object p1, v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->artist:Ljava/lang/String;

    .line 119
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->sMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    iput-object p2, v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->album:Ljava/lang/String;

    .line 120
    return-void
.end method

.method public static getAlbumArt(Landroid/content/Context;J)Landroid/graphics/Bitmap;
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "albumId"    # J

    .prologue
    .line 162
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0c015d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 164
    .local v1, "size":I
    invoke-static {p0, p1, p2, v1, v1}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkQuick(Landroid/content/Context;JII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 165
    .local v0, "bm":Landroid/graphics/Bitmap;
    return-object v0
.end method

.method public static getFileSize(Landroid/content/Context;J)[Ljava/lang/String;
    .registers 15
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "size"    # J

    .prologue
    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 181
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v3, "0.##"

    invoke-direct {v0, v3}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    .line 182
    .local v0, "df":Ljava/text/DecimalFormat;
    long-to-double v1, p1

    .line 184
    .local v1, "result":D
    long-to-double v3, p1

    const-wide/high16 v5, 0x4130000000000000L    # 1048576.0

    div-double v1, v3, v5

    cmpl-double v3, v1, v10

    if-ltz v3, :cond_3b

    .line 185
    new-array v3, v9, [Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0e0071

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0e009b

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    .line 195
    :goto_3a
    return-object v3

    .line 189
    :cond_3b
    long-to-double v3, p1

    const-wide/high16 v5, 0x4090000000000000L    # 1024.0

    div-double v1, v3, v5

    cmpl-double v3, v1, v10

    if-ltz v3, :cond_69

    .line 190
    new-array v3, v9, [Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0e0072

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0e009c

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    goto :goto_3a

    .line 195
    :cond_69
    new-array v3, v9, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const v5, 0x7f0e0073

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const v5, 0x7f0e009d

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    goto :goto_3a
.end method

.method public static getMetaData()Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    .registers 1

    .prologue
    .line 81
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->sMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    return-object v0
.end method

.method public static getMetaData(Landroid/content/Context;Landroid/net/Uri;)Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 85
    const/4 v7, 0x0

    .line 86
    .local v7, "data":Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    const/4 v6, 0x0

    .line 88
    .local v6, "c":Landroid/database/Cursor;
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 89
    if-eqz v6, :cond_e7

    .line 90
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_e7

    .line 91
    new-instance v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    invoke-direct {v8}, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;-><init>()V
    :try_end_1d
    .catchall {:try_start_2 .. :try_end_1d} :catchall_ef

    .line 92
    .end local v7    # "data":Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    .local v8, "data":Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    :try_start_1d
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->title:Ljava/lang/String;

    .line 93
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->artist:Ljava/lang/String;

    .line 94
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->album:Ljava/lang/String;

    .line 95
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->genre:Ljava/lang/String;

    .line 96
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->duration:J

    .line 97
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/4 v1, 0x6

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->track:Ljava/lang/String;

    .line 98
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/4 v1, 0x7

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->year:Ljava/lang/String;

    .line 99
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/16 v1, 0x8

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->mimeType:Ljava/lang/String;

    .line 100
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/16 v1, 0x9

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->bitDepth:I

    .line 101
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/16 v1, 0xa

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->samplingRate:I

    .line 102
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/16 v1, 0xb

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->size:J

    .line 103
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/16 v1, 0xc

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->data:Ljava/lang/String;

    .line 104
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->MEDIA_META_DATA_COLS:[Ljava/lang/String;

    const/16 v1, 0xd

    aget-object v0, v0, v1

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v8, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->albumId:J
    :try_end_e6
    .catchall {:try_start_1d .. :try_end_e6} :catchall_f6

    move-object v7, v8

    .line 108
    .end local v8    # "data":Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    .restart local v7    # "data":Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    :cond_e7
    if-eqz v6, :cond_ec

    .line 109
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 112
    :cond_ec
    sput-object v7, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->sMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    .line 113
    return-object v7

    .line 108
    :catchall_ef
    move-exception v0

    :goto_f0
    if-eqz v6, :cond_f5

    .line 109
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_f5
    throw v0

    .line 108
    .end local v7    # "data":Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    .restart local v8    # "data":Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    :catchall_f6
    move-exception v0

    move-object v7, v8

    .end local v8    # "data":Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    .restart local v7    # "data":Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    goto :goto_f0
.end method

.method public static getTrackLength(Landroid/content/Context;J)Ljava/lang/String;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "duration"    # J

    .prologue
    .line 169
    const-wide/16 v0, 0x3e8

    div-long v0, p1, v0

    invoke-static {p0, v0, v1}, Lcom/samsung/musicplus/util/UiUtils;->makeTimeString(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static searchMediaInfo(Landroid/app/Activity;Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;)V
    .registers 10
    .param p0, "a"    # Landroid/app/Activity;
    .param p1, "metaData"    # Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    .prologue
    const v7, 0x7f0e00c7

    const/high16 v6, 0x10000000

    .line 132
    const-string v2, "audio/*"

    .line 133
    .local v2, "mime":Ljava/lang/String;
    const/4 v3, 0x0

    .line 135
    .local v3, "title":Ljava/lang/String;
    if-eqz p1, :cond_31

    .line 136
    iget-object v4, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->artist:Ljava/lang/String;

    if-eqz v4, :cond_8d

    iget-object v4, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->artist:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_8d

    .line 137
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v5, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->artist:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    iget-object v5, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->title:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 144
    :cond_31
    :goto_31
    if-nez v3, :cond_50

    .line 145
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ">"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 148
    :cond_50
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.intent.action.MEDIA_SEARCH"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 149
    .local v0, "i":Landroid/content/Intent;
    invoke-virtual {v0, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 150
    const-string v4, "query"

    invoke-virtual {v0, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 151
    const-string v5, "android.intent.extra.title"

    if-nez p1, :cond_90

    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_67
    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 153
    const-string v4, "android.intent.extra.focus"

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 154
    const-string v5, "theme"

    invoke-static {}, Lcom/samsung/musicplus/util/UiUtils;->isWhiteTheme()Z

    move-result v4

    if-eqz v4, :cond_93

    const/4 v4, 0x2

    :goto_78
    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 156
    const v4, 0x7f0e00d7

    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    .line 157
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {v1, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 158
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 159
    return-void

    .line 140
    .end local v0    # "i":Landroid/content/Intent;
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_8d
    iget-object v3, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->title:Ljava/lang/String;

    goto :goto_31

    .line 151
    .restart local v0    # "i":Landroid/content/Intent;
    :cond_90
    iget-object v4, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->title:Ljava/lang/String;

    goto :goto_67

    .line 154
    :cond_93
    const/4 v4, 0x1

    goto :goto_78
.end method
