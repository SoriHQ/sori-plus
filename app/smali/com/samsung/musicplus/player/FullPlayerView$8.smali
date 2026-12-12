.class Lcom/samsung/musicplus/player/FullPlayerView$8;
.super Ljava/lang/Object;
.source "FullPlayerView.java"

# interfaces
.implements Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/FullPlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/FullPlayerView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;)V
    .registers 2

    .prologue
    .line 627
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$8;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailPublishImage(Landroid/net/Uri;J)V
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "elapsedTime"    # J

    .prologue
    .line 642
    invoke-static {}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2000()Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 648
    :goto_a
    return-void

    .line 646
    :cond_b
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$8;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1500(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getDefaultAlbumArt()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 647
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-static {}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2000()Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$8;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v2, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2300(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/graphics/Bitmap;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a
.end method

.method public onPublishImage(Landroid/net/Uri;Landroid/graphics/Bitmap;J)V
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "elapsedTime"    # J

    .prologue
    .line 631
    invoke-static {}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2000()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 638
    :goto_a
    return-void

    .line 634
    :cond_b
    if-nez p2, :cond_17

    .line 635
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$8;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1500(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v0

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getDefaultAlbumArt()Landroid/graphics/Bitmap;

    move-result-object p2

    .line 637
    :cond_17
    invoke-static {}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2000()Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$8;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1, p2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2300(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/graphics/Bitmap;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a
.end method
