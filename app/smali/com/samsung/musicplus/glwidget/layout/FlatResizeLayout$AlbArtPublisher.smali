.class Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;
.super Ljava/lang/Object;
.source "FlatResizeLayout.java"

# interfaces
.implements Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlbArtPublisher"
.end annotation


# instance fields
.field private mAdapterIdx:I

.field private mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

.field final synthetic this$0:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;ILcom/samsung/musicplus/glwidget/model/BitmapsModel;)V
    .registers 4
    .param p2, "adapterIdx"    # I
    .param p3, "albumModel"    # Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    .prologue
    .line 593
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 594
    iput p2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->mAdapterIdx:I

    .line 595
    iput-object p3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    .line 596
    return-void
.end method

.method private stillProperModel()Z
    .registers 3

    .prologue
    .line 599
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->getPublisher()Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    move-result-object v0

    if-ne v0, p0, :cond_14

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->getAdapterIndex()I

    move-result v0

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->mAdapterIdx:I

    if-ne v0, v1, :cond_14

    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method


# virtual methods
.method public onFailPublishImage(Landroid/net/Uri;J)V
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "elapsedTime"    # J

    .prologue
    .line 613
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->stillProperModel()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 614
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;

    iget-object v1, v1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getDefaultAlbumArt()Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setBitmap(Landroid/graphics/Bitmap;I)V

    .line 616
    :cond_14
    return-void
.end method

.method public onPublishImage(Landroid/net/Uri;Landroid/graphics/Bitmap;J)V
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "elapsedTime"    # J

    .prologue
    .line 605
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->stillProperModel()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 606
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setBitmap(Landroid/graphics/Bitmap;I)V

    .line 607
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->requestRender()V

    .line 609
    :cond_13
    return-void
.end method
