.class Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;
.super Landroid/os/Handler;
.source "OldAlbumArtLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/OldAlbumArtLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlbumArtParseHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Landroid/os/Looper;)V
    .registers 3
    .param p2, "l"    # Landroid/os/Looper;

    .prologue
    .line 295
    iput-object p1, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    .line 296
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 297
    return-void
.end method

.method private isAlreadyWorking(Landroid/widget/ImageView;Ljava/lang/Object;)Z
    .registers 7
    .param p1, "iv"    # Landroid/widget/ImageView;
    .param p2, "artKey"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x0

    .line 408
    if-nez p1, :cond_4

    .line 429
    :goto_3
    return v1

    .line 411
    :cond_4
    iget-object v2, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    invoke-static {v2}, Lcom/samsung/musicplus/util/OldAlbumArtLoader;->access$300(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)Ljava/util/HashMap;

    move-result-object v2

    monitor-enter v2

    .line 412
    :try_start_b
    iget-object v3, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    invoke-static {v3}, Lcom/samsung/musicplus/util/OldAlbumArtLoader;->access$300(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 413
    .local v0, "key":Ljava/lang/Object;
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    .line 419
    const/4 v1, 0x1

    monitor-exit v2

    goto :goto_3

    .line 428
    .end local v0    # "key":Ljava/lang/Object;
    :catchall_1e
    move-exception v1

    monitor-exit v2
    :try_end_20
    .catchall {:try_start_b .. :try_end_20} :catchall_1e

    throw v1

    .line 427
    .restart local v0    # "key":Ljava/lang/Object;
    :cond_21
    :try_start_21
    iget-object v3, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    invoke-static {v3}, Lcom/samsung/musicplus/util/OldAlbumArtLoader;->access$300(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    monitor-exit v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_1e

    goto :goto_3
.end method

.method private loadAlbum(Landroid/os/Message;)V
    .registers 11
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 381
    iget-object v8, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;

    .line 382
    .local v8, "tag":Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;
    iget-object v0, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->uri:Ljava/lang/String;

    if-nez v0, :cond_9

    .line 405
    :cond_8
    :goto_8
    return-void

    .line 385
    :cond_9
    iget-object v0, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->iv:Landroid/widget/ImageView;

    iget-object v1, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->isAlreadyWorking(Landroid/widget/ImageView;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 388
    iget-object v0, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->context:Landroid/content/Context;

    iget-object v1, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->uri:Ljava/lang/String;

    iget-object v2, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    iget v3, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->size:I

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;I)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 389
    .local v7, "b":Landroid/graphics/Bitmap;
    if-nez v7, :cond_44

    .line 390
    const/4 v0, 0x0

    iput-object v0, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;

    .line 397
    :goto_24
    iget-object v0, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->uri:Ljava/lang/String;

    iget-object v1, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    iget-boolean v2, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->isListView:Z

    invoke-static {v0, v1, v2}, Lcom/samsung/musicplus/util/AlbumArtUtils;->isCached(Ljava/lang/String;Ljava/lang/Object;Z)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 398
    const/4 v0, 0x0

    iput-boolean v0, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->needCache:Z

    .line 404
    :goto_33
    iget-object v1, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->iv:Landroid/widget/ImageView;

    iget-boolean v2, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->needCache:Z

    iget-object v3, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    iget-object v4, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;

    iget v5, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->defaultAlbumRes:I

    iget-boolean v6, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->wait:Z

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->sendToUiHandler(Landroid/widget/ImageView;ZLjava/lang/Object;Landroid/graphics/drawable/Drawable;IZ)V

    goto :goto_8

    .line 392
    :cond_44
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, v7}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;

    goto :goto_24

    .line 401
    :cond_52
    iget-object v0, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;

    iget-object v1, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->uri:Ljava/lang/String;

    iget-object v2, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    iget-boolean v3, v8, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->isListView:Z

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->makeCache(Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/Object;Z)V

    goto :goto_33
.end method

.method private loadAlbumSendExternalModule(Landroid/os/Message;)V
    .registers 10
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 311
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$ExternalAlbumToken;

    .line 312
    .local v3, "tag":Lcom/samsung/musicplus/util/OldAlbumArtLoader$ExternalAlbumToken;
    iget-object v4, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->context:Landroid/content/Context;

    iget-object v5, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->uri:Ljava/lang/String;

    iget-object v6, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    iget v7, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->size:I

    invoke-static {v4, v5, v6, v7}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 315
    .local v0, "b":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_2a

    .line 316
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v4, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {v1, v4, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 317
    .local v1, "d":Landroid/graphics/drawable/BitmapDrawable;
    iget-object v4, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->uri:Ljava/lang/String;

    iget-object v5, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    iget v6, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->size:I

    invoke-static {v4, v5, v6}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtCacheKey(Ljava/lang/String;Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    .line 318
    .local v2, "key":Ljava/lang/String;
    invoke-static {v2, v1}, Lcom/samsung/musicplus/util/AlbumArtUtils;->makeSingleCacheArtwork(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    .line 320
    .end local v1    # "d":Landroid/graphics/drawable/BitmapDrawable;
    .end local v2    # "key":Ljava/lang/String;
    :cond_2a
    iget-object v4, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$ExternalAlbumToken;->handler:Landroid/os/Handler;

    iget-object v5, v3, Lcom/samsung/musicplus/util/OldAlbumArtLoader$ExternalAlbumToken;->handler:Landroid/os/Handler;

    const/16 v6, 0xc8

    invoke-virtual {v5, v6, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 321
    return-void
.end method

.method private loadMultipleAlbums(Landroid/os/Message;)V
    .registers 16
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 324
    iget-object v9, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$MultipleAlbumToken;

    .line 325
    .local v9, "art":Lcom/samsung/musicplus/util/OldAlbumArtLoader$MultipleAlbumToken;
    iget-object v0, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->uri:Ljava/lang/String;

    if-nez v0, :cond_9

    .line 378
    :cond_8
    :goto_8
    return-void

    .line 330
    :cond_9
    const/4 v11, 0x0

    .line 332
    .local v11, "c":Landroid/database/Cursor;
    :try_start_a
    iget-object v0, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "album_id"

    aput-object v4, v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "artist_id= \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\') GROUP BY ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "album_id"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    .line 340
    :goto_41
    invoke-interface {v11}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 341
    new-instance v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;

    iget-object v0, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    const/4 v1, 0x0

    invoke-direct {v13, v0, v1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V

    .line 342
    .local v13, "tag":Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;
    invoke-interface {v11}, Landroid/database/Cursor;->getPosition()I

    move-result v12

    .line 343
    .local v12, "position":I
    iget-object v0, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$MultipleAlbumToken;->iv:[Landroid/widget/ImageView;

    array-length v0, v0

    if-ge v12, v0, :cond_c3

    .line 344
    iget-object v0, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$MultipleAlbumToken;->iv:[Landroid/widget/ImageView;

    aget-object v0, v0, v12

    iput-object v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->iv:Landroid/widget/ImageView;

    .line 350
    iget-object v0, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    iput-object v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    .line 351
    iget-object v0, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->context:Landroid/content/Context;

    iput-object v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->context:Landroid/content/Context;

    .line 352
    iget v0, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->size:I

    iput v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->size:I

    .line 353
    const/4 v0, 0x0

    iput-boolean v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->needCache:Z

    .line 354
    iget v0, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$MultipleAlbumToken;->defaultAlbumRes:I

    iput v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->defaultAlbumRes:I

    .line 356
    const/4 v0, 0x0

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 358
    .local v7, "albumId":J
    invoke-static {v7, v8}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getCachedArtwork(J)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;

    .line 359
    iget-object v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_9e

    .line 360
    iget-object v0, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->context:Landroid/content/Context;

    iget-object v1, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->uri:Ljava/lang/String;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget v3, v9, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->size:I

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;I)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 362
    .local v10, "b":Landroid/graphics/Bitmap;
    if-nez v10, :cond_b5

    .line 363
    const/4 v0, 0x0

    iput-object v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;

    .line 367
    :goto_93
    iget-object v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;

    iget-object v1, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->uri:Ljava/lang/String;

    iget-object v2, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    iget-boolean v3, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->isListView:Z

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/musicplus/util/AlbumArtUtils;->makeCache(Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 370
    .end local v10    # "b":Landroid/graphics/Bitmap;
    :cond_9e
    iget-object v1, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->iv:Landroid/widget/ImageView;

    iget-boolean v2, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->needCache:Z

    iget-object v3, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->artKey:Ljava/lang/Object;

    iget-object v4, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;

    iget v5, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->defaultAlbumRes:I

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->sendToUiHandler(Landroid/widget/ImageView;ZLjava/lang/Object;Landroid/graphics/drawable/Drawable;IZ)V
    :try_end_ad
    .catchall {:try_start_a .. :try_end_ad} :catchall_ae

    goto :goto_41

    .line 374
    .end local v7    # "albumId":J
    .end local v12    # "position":I
    .end local v13    # "tag":Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;
    :catchall_ae
    move-exception v0

    if-eqz v11, :cond_b4

    .line 375
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    :cond_b4
    throw v0

    .line 365
    .restart local v7    # "albumId":J
    .restart local v10    # "b":Landroid/graphics/Bitmap;
    .restart local v12    # "position":I
    .restart local v13    # "tag":Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;
    :cond_b5
    :try_start_b5
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, v10}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, v13, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->d:Landroid/graphics/drawable/Drawable;
    :try_end_c2
    .catchall {:try_start_b5 .. :try_end_c2} :catchall_ae

    goto :goto_93

    .line 374
    .end local v7    # "albumId":J
    .end local v10    # "b":Landroid/graphics/Bitmap;
    .end local v12    # "position":I
    .end local v13    # "tag":Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;
    :cond_c3
    if-eqz v11, :cond_8

    .line 375
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    goto/16 :goto_8
.end method

.method private sendToUiHandler(Landroid/widget/ImageView;ZLjava/lang/Object;Landroid/graphics/drawable/Drawable;IZ)V
    .registers 13
    .param p1, "iv"    # Landroid/widget/ImageView;
    .param p2, "animation"    # Z
    .param p3, "artKey"    # Ljava/lang/Object;
    .param p4, "d"    # Landroid/graphics/drawable/Drawable;
    .param p5, "defaultRes"    # I
    .param p6, "wait"    # Z

    .prologue
    .line 434
    if-eqz p1, :cond_3c

    .line 435
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    .line 436
    .local v1, "key":Ljava/lang/Object;
    if-eqz v1, :cond_3c

    invoke-virtual {v1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 437
    if-eqz p6, :cond_15

    .line 442
    const-wide/16 v3, 0x64

    :try_start_12
    invoke-static {v3, v4}, Landroid/os/HandlerThread;->sleep(J)V
    :try_end_15
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_15} :catch_3d

    .line 447
    :cond_15
    :goto_15
    new-instance v2, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;

    iget-object v3, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V

    .line 448
    .local v2, "uiTag":Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;
    iput-boolean p2, v2, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;->showAnimation:Z

    .line 449
    iput-object p1, v2, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;->iv:Landroid/widget/ImageView;

    .line 450
    iput-object p3, v2, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;->artKey:Ljava/lang/Object;

    .line 451
    iput-object p4, v2, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;->d:Landroid/graphics/drawable/Drawable;

    .line 452
    iput p5, v2, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;->defaultAlbumRes:I

    .line 455
    iget-object v3, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    invoke-static {v3}, Lcom/samsung/musicplus/util/OldAlbumArtLoader;->access$500(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateHandler;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    invoke-static {v4}, Lcom/samsung/musicplus/util/OldAlbumArtLoader;->access$500(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateHandler;

    move-result-object v4

    const/16 v5, 0xc8

    invoke-virtual {v4, v5, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 463
    .end local v1    # "key":Ljava/lang/Object;
    .end local v2    # "uiTag":Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;
    :cond_3c
    return-void

    .line 443
    .restart local v1    # "key":Ljava/lang/Object;
    :catch_3d
    move-exception v0

    .line 444
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_15
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 301
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;

    if-eqz v0, :cond_a

    .line 302
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->loadAlbum(Landroid/os/Message;)V

    .line 308
    :cond_9
    :goto_9
    return-void

    .line 303
    :cond_a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$MultipleAlbumToken;

    if-eqz v0, :cond_14

    .line 304
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->loadMultipleAlbums(Landroid/os/Message;)V

    goto :goto_9

    .line 305
    :cond_14
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$ExternalAlbumToken;

    if-eqz v0, :cond_9

    .line 306
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumArtParseHandler;->loadAlbumSendExternalModule(Landroid/os/Message;)V

    goto :goto_9
.end method
