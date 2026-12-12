.class public Lcom/samsung/musicplus/bitmapcache/AlbArtUtilsLoader;
.super Ljava/lang/Object;
.source "AlbArtUtilsLoader.java"

# interfaces
.implements Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;


# static fields
.field private static final BIG_ALBUM_ART_SIZE:I = 0x320


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadImage(Landroid/content/Context;Landroid/net/Uri;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .registers 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "height"    # I
    .param p4, "options"    # Landroid/graphics/BitmapFactory$Options;

    .prologue
    const/16 v10, 0x320

    .line 26
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    .line 28
    .local v6, "u":Ljava/lang/String;
    :try_start_6
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    .line 29
    .local v2, "id":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 30
    .local v3, "longId":J
    const/4 v7, 0x0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v8, v9

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 31
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/4 v8, -0x1

    invoke-static {p1, v6, v7, v8}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 32
    .local v0, "bm":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    if-le v7, v10, :cond_5c

    .line 33
    const-string v7, "AlbArtUtilsLoader"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "size is too big!!, height : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    const/16 v7, 0x320

    const/16 v8, 0x320

    const/4 v9, 0x1

    invoke-static {v0, v7, v8, v9}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 36
    .local v5, "resizeBm":Landroid/graphics/Bitmap;
    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5b

    .line 37
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_5b
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_5b} :catch_5d

    .line 39
    :cond_5b
    move-object v0, v5

    .line 46
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    .end local v2    # "id":Ljava/lang/String;
    .end local v3    # "longId":J
    .end local v5    # "resizeBm":Landroid/graphics/Bitmap;
    :cond_5c
    :goto_5c
    return-object v0

    .line 42
    :catch_5d
    move-exception v1

    .line 46
    .local v1, "e":Ljava/lang/NumberFormatException;
    const/4 v7, 0x0

    invoke-static {p1, v6, v7, p3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_5c
.end method
