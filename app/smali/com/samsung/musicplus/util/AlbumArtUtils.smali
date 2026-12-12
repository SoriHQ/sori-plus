.class public Lcom/samsung/musicplus/util/AlbumArtUtils;
.super Ljava/lang/Object;
.source "AlbumArtUtils.java"


# static fields
.field private static final ALBUM_ART_CACHE_SIZE:I = 0x3

.field public static final DEFAULT_ALBUM_ART_ARTIST:I = 0x7f020026

.field public static final DEFAULT_ALBUM_ART_LARGE:I = 0x7f020028

.field public static final DEFAULT_ALBUM_ART_MEDIUM:I = 0x7f020029

.field public static final DEFAULT_ALBUM_ART_SMALL:I = 0x7f02002a

.field public static final DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

.field private static final GRID_ALBUM_ART_CACHE_SIZE:I = 0x3c

.field private static final LIST_ALBUM_ART_CACHE_SIZE:I = 0xc8

.field public static final MEDIA_PROVIDER_ALBUM_ART:Ljava/lang/String; = "content://media/external/audio/albumart"

.field public static final MUSICPLUS_ALBUM_ART:Ljava/lang/String;

.field private static final NETWORK_ALBUM_ART_CACHE_SIZE:I = 0x64

.field private static final PLAYLIST_IMAGE_VOLUMEPATH:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "MusicAlbumUtils"

.field public static final THUMBNAIL_COLUMN:Ljava/lang/String; = "mini_thumb_data"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final URI_ARTWORK:Landroid/net/Uri;

.field private static final USER_PLAYLIST_ARTWORK_URI:Landroid/net/Uri;

.field public static final USER_PLAYLIST_ARTWORK_URI_STRING:Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static sArtCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/Long;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static sGridArtCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/Long;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static sNetworkArtChache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static sSingleArtChache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static sSlinkArtCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/Long;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/16 v2, 0xc8

    .line 69
    sget-object v0, Lcom/samsung/musicplus/provider/MusicContents$Audio$AlbumArt;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->MUSICPLUS_ALBUM_ART:Ljava/lang/String;

    .line 80
    const-string v0, "content://media/external/audio/albumart"

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    .line 83
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->URI_ARTWORK:Landroid/net/Uri;

    .line 85
    sget-object v0, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->USER_PLAYLIST_ARTWORK_URI:Landroid/net/Uri;

    .line 91
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->USER_PLAYLIST_ARTWORK_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->USER_PLAYLIST_ARTWORK_URI_STRING:Ljava/lang/String;

    .line 117
    new-instance v0, Landroid/util/LruCache;

    invoke-direct {v0, v2}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sArtCache:Landroid/util/LruCache;

    .line 120
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x3c

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sGridArtCache:Landroid/util/LruCache;

    .line 123
    new-instance v0, Landroid/util/LruCache;

    invoke-direct {v0, v2}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sSlinkArtCache:Landroid/util/LruCache;

    .line 126
    new-instance v0, Landroid/util/LruCache;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sSingleArtChache:Landroid/util/LruCache;

    .line 129
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sNetworkArtChache:Landroid/util/LruCache;

    .line 719
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/playlistImage"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->PLAYLIST_IMAGE_VOLUMEPATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearAlbumArtCache()V
    .registers 1

    .prologue
    .line 204
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sArtCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 205
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sGridArtCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 206
    return-void
.end method

.method public static clearCaches()V
    .registers 0

    .prologue
    .line 192
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtUtils;->clearAlbumArtCache()V

    .line 193
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtUtils;->clearNetworkAlbumArtCache()V

    .line 194
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtUtils;->clearSingleArtCache()V

    .line 195
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtUtils;->clearSlinkArtCAche()V

    .line 196
    return-void
.end method

.method public static clearNetworkAlbumArtCache()V
    .registers 1

    .prologue
    .line 217
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sNetworkArtChache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 218
    return-void
.end method

.method public static clearSingleArtCache()V
    .registers 1

    .prologue
    .line 209
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sSingleArtChache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 210
    return-void
.end method

.method public static clearSlinkArtCAche()V
    .registers 1

    .prologue
    .line 213
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sSlinkArtCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 214
    return-void
.end method

.method public static convertDrawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 9
    .param p0, "drawable"    # Landroid/graphics/drawable/Drawable;

    .prologue
    const/4 v0, 0x0

    const/4 v5, 0x1

    const/4 v7, 0x0

    .line 755
    if-nez p0, :cond_6

    .line 785
    .end local p0    # "drawable":Landroid/graphics/drawable/Drawable;
    :cond_5
    :goto_5
    return-object v0

    .line 760
    .restart local p0    # "drawable":Landroid/graphics/drawable/Drawable;
    :cond_6
    instance-of v6, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v6, :cond_11

    .line 761
    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    .end local p0    # "drawable":Landroid/graphics/drawable/Drawable;
    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_5

    .line 762
    .restart local p0    # "drawable":Landroid/graphics/drawable/Drawable;
    :cond_11
    instance-of v6, p0, Landroid/graphics/drawable/TransitionDrawable;

    if-eqz v6, :cond_22

    .line 763
    check-cast p0, Landroid/graphics/drawable/TransitionDrawable;

    .end local p0    # "drawable":Landroid/graphics/drawable/Drawable;
    invoke-static {p0}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getBitmapDrawOfTransitionDraw(Landroid/graphics/drawable/TransitionDrawable;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v2

    .line 764
    .local v2, "d":Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v2, :cond_5

    .line 765
    invoke-virtual {v2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_5

    .line 775
    .end local v2    # "d":Landroid/graphics/drawable/BitmapDrawable;
    .restart local p0    # "drawable":Landroid/graphics/drawable/Drawable;
    :cond_22
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v4

    .line 776
    .local v4, "width":I
    if-lez v4, :cond_48

    .line 777
    :goto_28
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    .line 778
    .local v3, "height":I
    if-lez v3, :cond_4a

    .line 780
    :goto_2e
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v3, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 781
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 782
    .local v1, "canvas":Landroid/graphics/Canvas;
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v6

    invoke-virtual {p0, v7, v7, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 783
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_5

    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v1    # "canvas":Landroid/graphics/Canvas;
    .end local v3    # "height":I
    :cond_48
    move v4, v5

    .line 776
    goto :goto_28

    .restart local v3    # "height":I
    :cond_4a
    move v3, v5

    .line 778
    goto :goto_2e
.end method

.method public static getArtCacheKey(ILjava/lang/Object;I)Ljava/lang/String;
    .registers 4
    .param p0, "listType"    # I
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "size"    # I

    .prologue
    .line 289
    invoke-static {p0}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtWorkUri(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtCacheKey(Ljava/lang/String;Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getArtCacheKey(Ljava/lang/String;Ljava/lang/Object;I)Ljava/lang/String;
    .registers 5
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "size"    # I

    .prologue
    .line 301
    if-nez p0, :cond_4

    .line 303
    const/4 v1, 0x0

    .line 316
    :goto_3
    return-object v1

    .line 305
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 306
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "content://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 307
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    const/16 v1, 0x5c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 309
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 314
    :goto_1c
    const/16 v1, 0x3f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 315
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 316
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 312
    :cond_29
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1c
.end method

.method public static getArtWorkUri(I)Ljava/lang/String;
    .registers 2
    .param p0, "listType"    # I

    .prologue
    .line 275
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    .line 276
    .local v0, "artUri":Ljava/lang/String;
    return-object v0
.end method

.method public static getArtworkBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;I)Landroid/graphics/Bitmap;
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/Object;
    .param p3, "size"    # I

    .prologue
    .line 330
    const/4 v6, 0x0

    .line 331
    .local v6, "b":Landroid/graphics/Bitmap;
    const-string v0, "content://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 334
    check-cast p2, Ljava/lang/Long;

    .end local p2    # "key":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 336
    .local v2, "id":J
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->USER_PLAYLIST_ARTWORK_URI_STRING:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 337
    invoke-static {p0, v2, v3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getUserPlayListArtworkPath(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v7

    .line 338
    .local v7, "path":Ljava/lang/String;
    invoke-static {v7, p3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getLocalArtworkQuick(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 352
    .end local v2    # "id":J
    .end local v7    # "path":Ljava/lang/String;
    :cond_1f
    :goto_1f
    return-object v6

    .line 340
    .restart local v2    # "id":J
    :cond_20
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    move-object v0, p0

    move v4, p3

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkQucikWithUri(Landroid/content/Context;Landroid/net/Uri;JII)Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_1f

    .line 342
    .end local v2    # "id":J
    .restart local p2    # "key":Ljava/lang/Object;
    :cond_2c
    const-string v0, "http:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 344
    invoke-static {p1, p3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getNetworkArtworkQuick(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_1f

    .line 345
    :cond_39
    const-string v0, "file:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 347
    invoke-static {p1, p3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getLocalArtworkQuick(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_1f

    .line 348
    :cond_46
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 350
    invoke-static {p1, p3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getLocalArtworkQuick(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_1f
.end method

.method private static getArtworkQucikWithUri(Landroid/content/Context;Landroid/net/Uri;JII)Landroid/graphics/Bitmap;
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "id"    # J
    .param p4, "w"    # I
    .param p5, "h"    # I

    .prologue
    .line 368
    invoke-static/range {p0 .. p5}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkQuickInternal(Landroid/content/Context;Landroid/net/Uri;JII)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static getArtworkQuick(Landroid/content/Context;JII)Landroid/graphics/Bitmap;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "albumId"    # J
    .param p3, "w"    # I
    .param p4, "h"    # I

    .prologue
    .line 383
    sget-object v1, Lcom/samsung/musicplus/util/AlbumArtUtils;->URI_ARTWORK:Landroid/net/Uri;

    move-object v0, p0

    move-wide v2, p1

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkQuickInternal(Landroid/content/Context;Landroid/net/Uri;JII)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private static getArtworkQuickInternal(Landroid/content/Context;Landroid/net/Uri;JII)Landroid/graphics/Bitmap;
    .registers 16
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "baseUri"    # Landroid/net/Uri;
    .param p2, "albumId"    # J
    .param p4, "w"    # I
    .param p5, "h"    # I

    .prologue
    invoke-static {p0, p2, p3, p4, p5}, Lcom/sori/plus/Streaming;->art(Landroid/content/Context;JII)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :sori_plus_no_stream_art

    return-object v0

    :sori_plus_no_stream_art

    invoke-static/range {p2 .. p3}, Lcom/sori/shim/S;->Album_fullId(J)J

    move-result-wide p2

    .line 399
    const-string v7, "MusicAlbumUtils"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getArtworkQuickInternal baseUri: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " w : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " h : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    const-wide/16 v7, 0x0

    cmp-long v7, p2, v7

    if-gez v7, :cond_56

    .line 403
    const-string v7, "MusicAlbumUtils"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getArtworkQuickInternal() "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " albumId "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    const/4 v0, 0x0

    .line 528
    :cond_55
    :goto_55
    return-object v0

    .line 411
    :cond_56
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 412
    .local v4, "res":Landroid/content/ContentResolver;
    invoke-static {p1, p2, p3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v6

    .line 413
    .local v6, "uri":Landroid/net/Uri;
    if-eqz v6, :cond_e2

    .line 478
    const/4 v2, 0x0

    .line 480
    .local v2, "in":Ljava/io/InputStream;
    :try_start_61
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 484
    .local v3, "options":Landroid/graphics/BitmapFactory$Options;
    sget-object v7, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v7, v3, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 485
    const/4 v7, 0x0

    iput-boolean v7, v3, Landroid/graphics/BitmapFactory$Options;->inDither:Z

    .line 486
    const/4 v7, 0x1

    iput-boolean v7, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 487
    invoke-virtual {v4, v6}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 488
    const/4 v7, 0x0

    invoke-static {v2, v7, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_78
    .catch Ljava/io/FileNotFoundException; {:try_start_61 .. :try_end_78} :catch_c0
    .catch Ljava/lang/IllegalStateException; {:try_start_61 .. :try_end_78} :catch_ea
    .catchall {:try_start_61 .. :try_end_78} :catchall_112

    .line 490
    :try_start_78
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7b
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_7b} :catch_bb
    .catch Ljava/io/FileNotFoundException; {:try_start_78 .. :try_end_7b} :catch_c0
    .catch Ljava/lang/IllegalStateException; {:try_start_78 .. :try_end_7b} :catch_ea
    .catchall {:try_start_78 .. :try_end_7b} :catchall_112

    .line 495
    :goto_7b
    :try_start_7b
    iget v7, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v8, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {p4, v7, v8}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getSampleSize(III)I

    move-result v7

    iput v7, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 496
    const/4 v7, 0x0

    iput-boolean v7, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 497
    invoke-virtual {v4, v6}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 498
    const/4 v7, 0x0

    invoke-static {v2, v7, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 500
    .local v0, "b":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_b0

    const/4 v7, -0x1

    if-eq p4, v7, :cond_b0

    .line 502
    iget v7, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-ne v7, p4, :cond_a1

    iget v7, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-eq v7, p5, :cond_b0

    const/4 v7, -0x1

    if-eq p4, v7, :cond_b0

    .line 503
    :cond_a1
    const/4 v7, 0x1

    invoke-static {v0, p4, p5, v7}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 506
    .local v5, "tmp":Landroid/graphics/Bitmap;
    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_af

    .line 507
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_af
    .catch Ljava/io/FileNotFoundException; {:try_start_7b .. :try_end_af} :catch_c0
    .catch Ljava/lang/IllegalStateException; {:try_start_7b .. :try_end_af} :catch_ea
    .catchall {:try_start_7b .. :try_end_af} :catchall_112

    .line 509
    :cond_af
    move-object v0, v5

    .line 520
    .end local v5    # "tmp":Landroid/graphics/Bitmap;
    :cond_b0
    if-eqz v2, :cond_55

    .line 521
    :try_start_b2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_b5
    .catch Ljava/io/IOException; {:try_start_b2 .. :try_end_b5} :catch_b6

    goto :goto_55

    .line 523
    :catch_b6
    move-exception v1

    .line 524
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_55

    .line 491
    .end local v0    # "b":Landroid/graphics/Bitmap;
    .end local v1    # "e":Ljava/io/IOException;
    :catch_bb
    move-exception v1

    .line 492
    .restart local v1    # "e":Ljava/io/IOException;
    :try_start_bc
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_bf
    .catch Ljava/io/FileNotFoundException; {:try_start_bc .. :try_end_bf} :catch_c0
    .catch Ljava/lang/IllegalStateException; {:try_start_bc .. :try_end_bf} :catch_ea
    .catchall {:try_start_bc .. :try_end_bf} :catchall_112

    goto :goto_7b

    .line 513
    .end local v1    # "e":Ljava/io/IOException;
    .end local v3    # "options":Landroid/graphics/BitmapFactory$Options;
    :catch_c0
    move-exception v1

    .line 514
    .local v1, "e":Ljava/io/FileNotFoundException;
    :try_start_c1
    const-string v7, "MusicAlbumUtils"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getArtworkQuick "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_dd
    .catchall {:try_start_c1 .. :try_end_dd} :catchall_112

    .line 520
    if-eqz v2, :cond_e2

    .line 521
    :try_start_df
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_e2
    .catch Ljava/io/IOException; {:try_start_df .. :try_end_e2} :catch_e5

    .line 528
    .end local v1    # "e":Ljava/io/FileNotFoundException;
    .end local v2    # "in":Ljava/io/InputStream;
    :cond_e2
    :goto_e2
    const/4 v0, 0x0

    goto/16 :goto_55

    .line 523
    .restart local v1    # "e":Ljava/io/FileNotFoundException;
    .restart local v2    # "in":Ljava/io/InputStream;
    :catch_e5
    move-exception v1

    .line 524
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_e2

    .line 515
    .end local v1    # "e":Ljava/io/IOException;
    :catch_ea
    move-exception v1

    .line 517
    .local v1, "e":Ljava/lang/IllegalStateException;
    :try_start_eb
    const-string v7, "MusicAlbumUtils"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getArtworkQuick "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v1}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_107
    .catchall {:try_start_eb .. :try_end_107} :catchall_112

    .line 520
    if-eqz v2, :cond_e2

    .line 521
    :try_start_109
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_10c
    .catch Ljava/io/IOException; {:try_start_109 .. :try_end_10c} :catch_10d

    goto :goto_e2

    .line 523
    :catch_10d
    move-exception v1

    .line 524
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_e2

    .line 519
    .end local v1    # "e":Ljava/io/IOException;
    :catchall_112
    move-exception v7

    .line 520
    if-eqz v2, :cond_118

    .line 521
    :try_start_115
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_118
    .catch Ljava/io/IOException; {:try_start_115 .. :try_end_118} :catch_119

    .line 525
    :cond_118
    :goto_118
    throw v7

    .line 523
    :catch_119
    move-exception v1

    .line 524
    .restart local v1    # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_118
.end method

.method private static getBitmapDrawOfTransitionDraw(Landroid/graphics/drawable/TransitionDrawable;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 7
    .param p0, "td"    # Landroid/graphics/drawable/TransitionDrawable;

    .prologue
    .line 791
    invoke-virtual {p0}, Landroid/graphics/drawable/TransitionDrawable;->getNumberOfLayers()I

    move-result v2

    .line 792
    .local v2, "total":I
    const-string v3, "CLASSNAME"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "TransitionDrawable NumberOfLayers : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 795
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1d
    if-ge v1, v2, :cond_2d

    .line 796
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/TransitionDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 797
    .local v0, "d":Landroid/graphics/drawable/Drawable;
    instance-of v3, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v3, :cond_2a

    .line 798
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 801
    .end local v0    # "d":Landroid/graphics/drawable/Drawable;
    :goto_29
    return-object v0

    .line 795
    .restart local v0    # "d":Landroid/graphics/drawable/Drawable;
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 801
    .end local v0    # "d":Landroid/graphics/drawable/Drawable;
    :cond_2d
    const/4 v0, 0x0

    goto :goto_29
.end method

.method private static getBitmapOptions(Ljava/lang/String;)Landroid/graphics/BitmapFactory$Options;
    .registers 11
    .param p0, "imageUrl"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    .line 624
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 625
    .local v4, "options":Landroid/graphics/BitmapFactory$Options;
    const/4 v0, 0x0

    .line 627
    .local v0, "bis":Ljava/io/BufferedInputStream;
    :try_start_7
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 628
    .local v5, "url":Ljava/net/URL;
    sget-object v6, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {v5, v6}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v2

    .line 629
    .local v2, "conn":Ljava/net/URLConnection;
    invoke-virtual {v2}, Ljava/net/URLConnection;->connect()V

    .line 630
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v1, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_1e} :catch_4d
    .catchall {:try_start_7 .. :try_end_1e} :catchall_77

    .line 633
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .local v1, "bis":Ljava/io/BufferedInputStream;
    const/4 v6, 0x1

    :try_start_1f
    iput-boolean v6, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 634
    const/4 v6, 0x0

    invoke-static {v1, v6, v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_25} :catch_a1
    .catchall {:try_start_1f .. :try_end_25} :catchall_9e

    .line 639
    iput-boolean v7, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 641
    if-eqz v1, :cond_2c

    .line 642
    :try_start_29
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2c} :catch_2e

    :cond_2c
    move-object v0, v1

    .line 648
    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .end local v2    # "conn":Ljava/net/URLConnection;
    .end local v5    # "url":Ljava/net/URL;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    :cond_2d
    :goto_2d
    return-object v4

    .line 644
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .restart local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v2    # "conn":Ljava/net/URLConnection;
    .restart local v5    # "url":Ljava/net/URL;
    :catch_2e
    move-exception v3

    .line 645
    .local v3, "e":Ljava/io/IOException;
    const-string v6, "MusicAlbumUtils"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "AS: getBitmapSize - IOException: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    .line 647
    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_2d

    .line 635
    .end local v2    # "conn":Ljava/net/URLConnection;
    .end local v3    # "e":Ljava/io/IOException;
    .end local v5    # "url":Ljava/net/URL;
    :catch_4d
    move-exception v3

    .line 636
    .restart local v3    # "e":Ljava/io/IOException;
    :goto_4e
    :try_start_4e
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_77

    .line 639
    iput-boolean v7, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 641
    if-eqz v0, :cond_2d

    .line 642
    :try_start_55
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_58} :catch_59

    goto :goto_2d

    .line 644
    :catch_59
    move-exception v3

    .line 645
    const-string v6, "MusicAlbumUtils"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "AS: getBitmapSize - IOException: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2d

    .line 639
    .end local v3    # "e":Ljava/io/IOException;
    :catchall_77
    move-exception v6

    :goto_78
    iput-boolean v7, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 641
    if-eqz v0, :cond_7f

    .line 642
    :try_start_7c
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_7f} :catch_80

    .line 646
    :cond_7f
    :goto_7f
    throw v6

    .line 644
    :catch_80
    move-exception v3

    .line 645
    .restart local v3    # "e":Ljava/io/IOException;
    const-string v7, "MusicAlbumUtils"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "AS: getBitmapSize - IOException: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7f

    .line 639
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .end local v3    # "e":Ljava/io/IOException;
    .restart local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v2    # "conn":Ljava/net/URLConnection;
    .restart local v5    # "url":Ljava/net/URL;
    :catchall_9e
    move-exception v6

    move-object v0, v1

    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_78

    .line 635
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .restart local v1    # "bis":Ljava/io/BufferedInputStream;
    :catch_a1
    move-exception v3

    move-object v0, v1

    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_4e
.end method

.method public static getCachedArtwork(J)Landroid/graphics/drawable/Drawable;
    .registers 4
    .param p0, "artIndex"    # J

    .prologue
    .line 163
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sArtCache:Landroid/util/LruCache;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public static getCachedNetworkAlbumArt(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 2
    .param p0, "uri"    # Ljava/lang/String;

    .prologue
    .line 182
    if-eqz p0, :cond_a

    const-string v0, ""

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 183
    :cond_a
    const/4 v0, 0x0

    .line 185
    :goto_b
    return-object v0

    :cond_c
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sNetworkArtChache:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    goto :goto_b
.end method

.method public static getCachedSlinkArtwork(J)Landroid/graphics/drawable/Drawable;
    .registers 4
    .param p0, "artIndex"    # J

    .prologue
    .line 178
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sSlinkArtCache:Landroid/util/LruCache;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public static getGridCachedArtwork(J)Landroid/graphics/drawable/Drawable;
    .registers 4
    .param p0, "artIndex"    # J

    .prologue
    .line 167
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sGridArtCache:Landroid/util/LruCache;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method private static getLocalArtworkQuick(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 12
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "targetSize"    # I

    .prologue
    const/4 v6, 0x0

    .line 577
    const-string v7, "MusicAlbumUtils"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getLocalArtworkQuick path: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " target size : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    if-eqz p0, :cond_2d

    const-string v7, ""

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2f

    :cond_2d
    move-object v2, v6

    .line 612
    .end local p0    # "path":Ljava/lang/String;
    :cond_2e
    :goto_2e
    return-object v2

    .line 582
    .restart local p0    # "path":Ljava/lang/String;
    :cond_2f
    const/4 v0, 0x0

    .line 584
    .local v0, "bis":Ljava/io/BufferedInputStream;
    :try_start_30
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v7}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_3a
    .catch Ljava/io/FileNotFoundException; {:try_start_30 .. :try_end_3a} :catch_a4
    .catchall {:try_start_30 .. :try_end_3a} :catchall_d2

    .line 588
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .local v1, "bis":Ljava/io/BufferedInputStream;
    :try_start_3a
    const-string v7, "file://"

    invoke-virtual {p0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_90

    .end local p0    # "path":Ljava/lang/String;
    :goto_42
    invoke-static {p0}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getBitmapOptions(Ljava/lang/String;)Landroid/graphics/BitmapFactory$Options;

    move-result-object v4

    .line 590
    .local v4, "options":Landroid/graphics/BitmapFactory$Options;
    iget v7, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v8, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {p1, v7, v8}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getSampleSize(III)I

    move-result v7

    iput v7, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 591
    const/4 v7, 0x0

    iput-boolean v7, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 593
    const/4 v7, 0x0

    invoke-static {v1, v7, v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 594
    .local v2, "bm":Landroid/graphics/Bitmap;
    if-eqz v2, :cond_6c

    const/4 v7, -0x1

    if-eq p1, v7, :cond_6c

    .line 595
    const/4 v7, 0x1

    invoke-static {v2, p1, p1, v7}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 597
    .local v5, "resizeBm":Landroid/graphics/Bitmap;
    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6b

    .line 598
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_6b
    .catch Ljava/io/FileNotFoundException; {:try_start_3a .. :try_end_6b} :catch_fa
    .catchall {:try_start_3a .. :try_end_6b} :catchall_f7

    .line 600
    :cond_6b
    move-object v2, v5

    .line 607
    .end local v5    # "resizeBm":Landroid/graphics/Bitmap;
    :cond_6c
    if-eqz v1, :cond_2e

    .line 609
    :try_start_6e
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_71
    .catch Ljava/io/IOException; {:try_start_6e .. :try_end_71} :catch_72

    goto :goto_2e

    .line 610
    :catch_72
    move-exception v3

    .line 611
    .local v3, "e":Ljava/io/IOException;
    const-string v6, "MusicAlbumUtils"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "IOException occured:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2e

    .line 588
    .end local v2    # "bm":Landroid/graphics/Bitmap;
    .end local v3    # "e":Ljava/io/IOException;
    .end local v4    # "options":Landroid/graphics/BitmapFactory$Options;
    .restart local p0    # "path":Ljava/lang/String;
    :cond_90
    :try_start_90
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "file://"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_a2
    .catch Ljava/io/FileNotFoundException; {:try_start_90 .. :try_end_a2} :catch_fa
    .catchall {:try_start_90 .. :try_end_a2} :catchall_f7

    move-result-object p0

    goto :goto_42

    .line 603
    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    :catch_a4
    move-exception v3

    .line 604
    .end local p0    # "path":Ljava/lang/String;
    .local v3, "e":Ljava/io/FileNotFoundException;
    :goto_a5
    :try_start_a5
    const-string v7, "MusicAlbumUtils"

    const-string v8, "getPlayListArtwork file not found!"

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_ac
    .catchall {:try_start_a5 .. :try_end_ac} :catchall_d2

    .line 607
    if-eqz v0, :cond_b1

    .line 609
    :try_start_ae
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b1} :catch_b4

    .end local v3    # "e":Ljava/io/FileNotFoundException;
    :cond_b1
    :goto_b1
    move-object v2, v6

    .line 612
    goto/16 :goto_2e

    .line 610
    .restart local v3    # "e":Ljava/io/FileNotFoundException;
    :catch_b4
    move-exception v3

    .line 611
    .local v3, "e":Ljava/io/IOException;
    const-string v7, "MusicAlbumUtils"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "IOException occured:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b1

    .line 607
    .end local v3    # "e":Ljava/io/IOException;
    :catchall_d2
    move-exception v6

    :goto_d3
    if-eqz v0, :cond_d8

    .line 609
    :try_start_d5
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_d8
    .catch Ljava/io/IOException; {:try_start_d5 .. :try_end_d8} :catch_d9

    .line 612
    :cond_d8
    :goto_d8
    throw v6

    .line 610
    :catch_d9
    move-exception v3

    .line 611
    .restart local v3    # "e":Ljava/io/IOException;
    const-string v7, "MusicAlbumUtils"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "IOException occured:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d8

    .line 607
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .end local v3    # "e":Ljava/io/IOException;
    .restart local v1    # "bis":Ljava/io/BufferedInputStream;
    :catchall_f7
    move-exception v6

    move-object v0, v1

    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_d3

    .line 603
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .restart local v1    # "bis":Ljava/io/BufferedInputStream;
    :catch_fa
    move-exception v3

    move-object v0, v1

    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_a5
.end method

.method public static getNetworkArtworkQuick(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 14
    .param p0, "link"    # Ljava/lang/String;
    .param p1, "targetSize"    # I

    .prologue
    const/4 v8, 0x0

    .line 675
    const-string v9, "MusicAlbumUtils"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getNetworkArtworkQuick link: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " target size : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 676
    if-eqz p0, :cond_2d

    const-string v9, ""

    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2f

    :cond_2d
    move-object v2, v8

    .line 715
    :goto_2e
    return-object v2

    .line 681
    :cond_2f
    const/4 v0, 0x0

    .line 683
    .local v0, "bis":Ljava/io/BufferedInputStream;
    :try_start_30
    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 684
    .local v7, "url":Ljava/net/URL;
    sget-object v9, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {v7, v9}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v3

    .line 685
    .local v3, "conn":Ljava/net/URLConnection;
    invoke-virtual {v3}, Ljava/net/URLConnection;->connect()V

    .line 687
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-virtual {v3}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v1, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_47} :catch_b4
    .catchall {:try_start_30 .. :try_end_47} :catchall_119

    .line 690
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .local v1, "bis":Ljava/io/BufferedInputStream;
    :try_start_47
    invoke-static {p0}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getBitmapOptions(Ljava/lang/String;)Landroid/graphics/BitmapFactory$Options;

    move-result-object v5

    .line 692
    .local v5, "options":Landroid/graphics/BitmapFactory$Options;
    iget v9, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v10, v5, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {p1, v9, v10}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getSampleSize(III)I

    move-result v9

    iput v9, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 694
    const/4 v9, 0x0

    invoke-static {v1, v9, v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 695
    .local v2, "bm":Landroid/graphics/Bitmap;
    if-eqz v2, :cond_6e

    const/4 v9, -0x1

    if-eq p1, v9, :cond_6e

    .line 697
    const/4 v9, 0x1

    invoke-static {v2, p1, p1, v9}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 698
    .local v6, "resizeBm":Landroid/graphics/Bitmap;
    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6d

    .line 699
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_6d} :catch_163
    .catchall {:try_start_47 .. :try_end_6d} :catchall_160

    .line 701
    :cond_6d
    move-object v2, v6

    .line 709
    .end local v6    # "resizeBm":Landroid/graphics/Bitmap;
    :cond_6e
    if-eqz v1, :cond_73

    .line 710
    :try_start_70
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_73
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_73} :catch_96

    .line 715
    :cond_73
    :goto_73
    const-string v8, "MusicAlbumUtils"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getNetworkArtworkQuick end link: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " target size : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2e

    .line 712
    :catch_96
    move-exception v4

    .line 713
    .local v4, "e":Ljava/io/IOException;
    const-string v8, "MusicAlbumUtils"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getNetworkArtworkQuick: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v4}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_73

    .line 704
    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .end local v2    # "bm":Landroid/graphics/Bitmap;
    .end local v3    # "conn":Ljava/net/URLConnection;
    .end local v4    # "e":Ljava/io/IOException;
    .end local v5    # "options":Landroid/graphics/BitmapFactory$Options;
    .end local v7    # "url":Ljava/net/URL;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    :catch_b4
    move-exception v4

    .line 705
    .restart local v4    # "e":Ljava/io/IOException;
    :goto_b5
    :try_start_b5
    const-string v9, "MusicAlbumUtils"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getNetworkArtworkQuick: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v4}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d1
    .catchall {:try_start_b5 .. :try_end_d1} :catchall_119

    .line 709
    if-eqz v0, :cond_d6

    .line 710
    :try_start_d3
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_d6
    .catch Ljava/io/IOException; {:try_start_d3 .. :try_end_d6} :catch_fb

    .line 715
    :cond_d6
    :goto_d6
    const-string v9, "MusicAlbumUtils"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getNetworkArtworkQuick end link: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " target size : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v8

    goto/16 :goto_2e

    .line 712
    :catch_fb
    move-exception v4

    .line 713
    const-string v9, "MusicAlbumUtils"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getNetworkArtworkQuick: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v4}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d6

    .line 708
    .end local v4    # "e":Ljava/io/IOException;
    :catchall_119
    move-exception v8

    .line 709
    :goto_11a
    if-eqz v0, :cond_11f

    .line 710
    :try_start_11c
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_11f
    .catch Ljava/io/IOException; {:try_start_11c .. :try_end_11f} :catch_142

    .line 715
    :cond_11f
    :goto_11f
    const-string v9, "MusicAlbumUtils"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getNetworkArtworkQuick end link: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " target size : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    throw v8

    .line 712
    :catch_142
    move-exception v4

    .line 713
    .restart local v4    # "e":Ljava/io/IOException;
    const-string v9, "MusicAlbumUtils"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getNetworkArtworkQuick: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v4}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11f

    .line 708
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v3    # "conn":Ljava/net/URLConnection;
    .restart local v7    # "url":Ljava/net/URL;
    :catchall_160
    move-exception v8

    move-object v0, v1

    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_11a

    .line 704
    .end local v0    # "bis":Ljava/io/BufferedInputStream;
    .restart local v1    # "bis":Ljava/io/BufferedInputStream;
    :catch_163
    move-exception v4

    move-object v0, v1

    .end local v1    # "bis":Ljava/io/BufferedInputStream;
    .restart local v0    # "bis":Ljava/io/BufferedInputStream;
    goto/16 :goto_b5
.end method

.method private static getSampleSize(III)I
    .registers 10
    .param p0, "targetSize"    # I
    .param p1, "w"    # I
    .param p2, "h"    # I

    .prologue
    .line 660
    const/4 v0, 0x1

    .line 665
    .local v0, "sampelSize":I
    mul-int/lit8 v1, p0, 0x2

    if-ge p1, v1, :cond_9

    mul-int/lit8 v1, p0, 0x2

    if-lt p2, v1, :cond_28

    .line 666
    :cond_9
    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    int-to-double v3, p0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-double v5, v5

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->log(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    move-result-wide v5

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    int-to-double v3, v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-int v0, v1

    .line 670
    :cond_28
    const-string v1, "MusicAlbumUtils"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getInSampleSize - sampleSize is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 671
    return v0
.end method

.method public static getSingleArtCache(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 2
    .param p0, "uri"    # Ljava/lang/String;

    .prologue
    .line 171
    if-eqz p0, :cond_a

    const-string v0, ""

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 172
    :cond_a
    const/4 v0, 0x0

    .line 174
    :goto_b
    return-object v0

    :cond_c
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sSingleArtChache:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    goto :goto_b
.end method

.method public static getUserPlayListArtwork(Landroid/content/Context;J)Landroid/graphics/drawable/Drawable;
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pid"    # J

    .prologue
    .line 533
    invoke-static {p0, p1, p2}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getUserPlayListArtworkPath(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    .line 535
    .local v1, "path":Ljava/lang/String;
    const-string v4, "MusicAlbumUtils"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getPlayListArtwork path : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 536
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0c0013

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 539
    .local v3, "targetSize":I
    invoke-static {v1, v3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getLocalArtworkQuick(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 540
    .local v0, "b":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_37

    .line 541
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 542
    .local v2, "res":Landroid/content/res/Resources;
    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v4, v2, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 544
    .end local v2    # "res":Landroid/content/res/Resources;
    :goto_36
    return-object v4

    :cond_37
    const/4 v4, 0x0

    goto :goto_36
.end method

.method private static getUserPlayListArtworkPath(Landroid/content/Context;J)Ljava/lang/String;
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pid"    # J

    .prologue
    const/4 v8, 0x0

    .line 548
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->USER_PLAYLIST_ARTWORK_URI:Landroid/net/Uri;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 550
    .local v1, "uri":Landroid/net/Uri;
    const/4 v7, 0x0

    .line 551
    .local v7, "path":Ljava/lang/String;
    const/4 v6, 0x0

    .line 553
    .local v6, "c":Landroid/database/Cursor;
    :try_start_d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "mini_thumb_data"

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 557
    if-eqz v6, :cond_36

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 558
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_2c
    .catchall {:try_start_d .. :try_end_2c} :catchall_3d

    move-result-object v7

    .line 559
    if-nez v7, :cond_36

    .line 564
    if-eqz v6, :cond_34

    .line 565
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_34
    move-object v0, v8

    .line 568
    :goto_35
    return-object v0

    .line 564
    :cond_36
    if-eqz v6, :cond_3b

    .line 565
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_3b
    move-object v0, v7

    .line 568
    goto :goto_35

    .line 564
    :catchall_3d
    move-exception v0

    if-eqz v6, :cond_43

    .line 565
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_43
    throw v0
.end method

.method static isCached(Ljava/lang/String;Ljava/lang/Object;Z)Z
    .registers 6
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "artKey"    # Ljava/lang/Object;
    .param p2, "isListView"    # Z

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 221
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_33

    .line 223
    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 224
    if-eqz p2, :cond_1d

    .line 225
    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->sArtCache:Landroid/util/LruCache;

    check-cast p1, Ljava/lang/Long;

    .end local p1    # "artKey":Ljava/lang/Object;
    invoke-virtual {v2, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1b

    .line 238
    :cond_1a
    :goto_1a
    return v0

    :cond_1b
    move v0, v1

    .line 225
    goto :goto_1a

    .line 227
    .restart local p1    # "artKey":Ljava/lang/Object;
    :cond_1d
    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->sGridArtCache:Landroid/util/LruCache;

    check-cast p1, Ljava/lang/Long;

    .end local p1    # "artKey":Ljava/lang/Object;
    invoke-virtual {v2, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1a

    move v0, v1

    goto :goto_1a

    .line 229
    .restart local p1    # "artKey":Ljava/lang/Object;
    :cond_29
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->USER_PLAYLIST_ARTWORK_URI_STRING:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    :cond_31
    move v0, v1

    .line 238
    goto :goto_1a

    .line 232
    :cond_33
    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_31

    .line 233
    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->sNetworkArtChache:Landroid/util/LruCache;

    invoke-virtual {v2, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1a

    move v0, v1

    goto :goto_1a
.end method

.method private static makeArtCacheWithIndex(Ljava/lang/String;JLandroid/graphics/drawable/Drawable;Z)V
    .registers 6
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "index"    # J
    .param p3, "d"    # Landroid/graphics/drawable/Drawable;
    .param p4, "isListView"    # Z

    .prologue
    .line 256
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 257
    if-eqz p4, :cond_e

    .line 258
    invoke-static {p1, p2, p3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->makeCache(JLandroid/graphics/drawable/Drawable;)V

    .line 265
    :cond_d
    :goto_d
    return-void

    .line 260
    :cond_e
    invoke-static {p1, p2, p3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->makeGridCache(JLandroid/graphics/drawable/Drawable;)V

    goto :goto_d

    .line 262
    :cond_12
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->USER_PLAYLIST_ARTWORK_URI_STRING:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_d
.end method

.method private static makeArtCacheWithUri(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 3
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "d"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 133
    const-string v0, "http:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 134
    invoke-static {p0, p1}, Lcom/samsung/musicplus/util/AlbumArtUtils;->makeCacheNetworkArtwork(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    .line 140
    :cond_b
    :goto_b
    return-void

    .line 135
    :cond_c
    const-string v0, "file:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 137
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_b
.end method

.method private static makeCache(JLandroid/graphics/drawable/Drawable;)V
    .registers 5
    .param p0, "artIndex"    # J
    .param p2, "d"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 143
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sArtCache:Landroid/util/LruCache;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    return-void
.end method

.method static makeCache(Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/Object;Z)V
    .registers 6
    .param p0, "d"    # Landroid/graphics/drawable/Drawable;
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "artKey"    # Ljava/lang/Object;
    .param p3, "isListView"    # Z

    .prologue
    .line 242
    if-nez p0, :cond_3

    .line 253
    .end local p2    # "artKey":Ljava/lang/Object;
    :cond_2
    :goto_2
    return-void

    .line 245
    .restart local p2    # "artKey":Ljava/lang/Object;
    :cond_3
    instance-of v0, p2, Ljava/lang/Long;

    if-eqz v0, :cond_11

    .line 247
    check-cast p2, Ljava/lang/Long;

    .end local p2    # "artKey":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {p1, v0, v1, p0, p3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->makeArtCacheWithIndex(Ljava/lang/String;JLandroid/graphics/drawable/Drawable;Z)V

    goto :goto_2

    .line 248
    .restart local p2    # "artKey":Ljava/lang/Object;
    :cond_11
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 249
    check-cast p2, Ljava/lang/String;

    .end local p2    # "artKey":Ljava/lang/Object;
    invoke-static {p2, p0}, Lcom/samsung/musicplus/util/AlbumArtUtils;->makeArtCacheWithUri(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    goto :goto_2
.end method

.method static makeCacheNetworkArtwork(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 3
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "d"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 157
    if-eqz p1, :cond_7

    .line 158
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sNetworkArtChache:Landroid/util/LruCache;

    invoke-virtual {v0, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    :cond_7
    return-void
.end method

.method private static makeGridCache(JLandroid/graphics/drawable/Drawable;)V
    .registers 5
    .param p0, "artIndex"    # J
    .param p2, "d"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 147
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sGridArtCache:Landroid/util/LruCache;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    return-void
.end method

.method static makeSingleCacheArtwork(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 3
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "d"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 151
    if-eqz p1, :cond_7

    .line 152
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sSingleArtChache:Landroid/util/LruCache;

    invoke-virtual {v0, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    :cond_7
    return-void
.end method

.method public static removeCache(J)V
    .registers 4
    .param p0, "artIndex"    # J

    .prologue
    .line 199
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sArtCache:Landroid/util/LruCache;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    sget-object v0, Lcom/samsung/musicplus/util/AlbumArtUtils;->sGridArtCache:Landroid/util/LruCache;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    return-void
.end method

.method public static savePlayListArtwork(Landroid/graphics/Bitmap;Ljava/lang/String;)Ljava/lang/String;
    .registers 11
    .param p0, "bm"    # Landroid/graphics/Bitmap;
    .param p1, "pid"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 723
    new-instance v1, Ljava/io/File;

    sget-object v6, Lcom/samsung/musicplus/util/AlbumArtUtils;->PLAYLIST_IMAGE_VOLUMEPATH:Ljava/lang/String;

    invoke-direct {v1, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 724
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_14

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_23

    .line 725
    :cond_14
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v6

    if-nez v6, :cond_23

    .line 726
    const-string v6, "MusicAlbumUtils"

    const-string v7, "sevePlayListArtwork mkdir error"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v4, v5

    .line 751
    :cond_22
    :goto_22
    return-object v4

    .line 730
    :cond_23
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/samsung/musicplus/util/AlbumArtUtils;->PLAYLIST_IMAGE_VOLUMEPATH:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 731
    .local v4, "path":Ljava/lang/String;
    const/4 v2, 0x0

    .line 733
    .local v2, "fos":Ljava/io/FileOutputStream;
    :try_start_41
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_46} :catch_78
    .catchall {:try_start_41 .. :try_end_46} :catchall_b9

    .line 734
    .end local v2    # "fos":Ljava/io/FileOutputStream;
    .local v3, "fos":Ljava/io/FileOutputStream;
    :try_start_46
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x50

    invoke-virtual {p0, v6, v7, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 735
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_54} :catch_e1
    .catchall {:try_start_46 .. :try_end_54} :catchall_de

    .line 741
    if-eqz v3, :cond_22

    .line 743
    :try_start_56
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_59
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_59} :catch_5a

    goto :goto_22

    .line 744
    :catch_5a
    move-exception v0

    .line 745
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 746
    const-string v5, "MusicAlbumUtils"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "sevePlayListArtwork initSoftKeyView Error 3 :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 747
    const/4 v4, 0x0

    .line 748
    goto :goto_22

    .line 736
    .end local v0    # "e":Ljava/io/IOException;
    .end local v3    # "fos":Ljava/io/FileOutputStream;
    .restart local v2    # "fos":Ljava/io/FileOutputStream;
    :catch_78
    move-exception v0

    .line 737
    .restart local v0    # "e":Ljava/io/IOException;
    :goto_79
    :try_start_79
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 738
    const-string v6, "MusicAlbumUtils"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "sevePlayListArtwork initSoftKeyView Error 2 :"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_94
    .catchall {:try_start_79 .. :try_end_94} :catchall_b9

    .line 741
    if-eqz v2, :cond_99

    .line 743
    :try_start_96
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_99
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_99} :catch_9b

    :cond_99
    :goto_99
    move-object v4, v5

    .line 748
    goto :goto_22

    .line 744
    :catch_9b
    move-exception v0

    .line 745
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 746
    const-string v6, "MusicAlbumUtils"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "sevePlayListArtwork initSoftKeyView Error 3 :"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 747
    const/4 v4, 0x0

    goto :goto_99

    .line 741
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_b9
    move-exception v5

    :goto_ba
    if-eqz v2, :cond_bf

    .line 743
    :try_start_bc
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_bf
    .catch Ljava/io/IOException; {:try_start_bc .. :try_end_bf} :catch_c0

    .line 748
    :cond_bf
    :goto_bf
    throw v5

    .line 744
    :catch_c0
    move-exception v0

    .line 745
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 746
    const-string v6, "MusicAlbumUtils"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "sevePlayListArtwork initSoftKeyView Error 3 :"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 747
    const/4 v4, 0x0

    goto :goto_bf

    .line 741
    .end local v0    # "e":Ljava/io/IOException;
    .end local v2    # "fos":Ljava/io/FileOutputStream;
    .restart local v3    # "fos":Ljava/io/FileOutputStream;
    :catchall_de
    move-exception v5

    move-object v2, v3

    .end local v3    # "fos":Ljava/io/FileOutputStream;
    .restart local v2    # "fos":Ljava/io/FileOutputStream;
    goto :goto_ba

    .line 736
    .end local v2    # "fos":Ljava/io/FileOutputStream;
    .restart local v3    # "fos":Ljava/io/FileOutputStream;
    :catch_e1
    move-exception v0

    move-object v2, v3

    .end local v3    # "fos":Ljava/io/FileOutputStream;
    .restart local v2    # "fos":Ljava/io/FileOutputStream;
    goto :goto_79
.end method
