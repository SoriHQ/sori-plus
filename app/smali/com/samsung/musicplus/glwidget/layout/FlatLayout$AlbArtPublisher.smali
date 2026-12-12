.class Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;
.super Ljava/lang/Object;
.source "FlatLayout.java"

# interfaces
.implements Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/layout/FlatLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlbArtPublisher"
.end annotation


# instance fields
.field private mAdapterIdx:I

.field private mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapModel;

.field final synthetic this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/glwidget/layout/FlatLayout;ILcom/samsung/musicplus/glwidget/model/BitmapModel;)V
    .registers 4
    .param p2, "adapterIdx"    # I
    .param p3, "albumModel"    # Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    .prologue
    .line 295
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 296
    iput p2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->mAdapterIdx:I

    .line 297
    iput-object p3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    .line 298
    return-void
.end method

.method private stillProperModel()Z
    .registers 3

    .prologue
    .line 301
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->getPublisher()Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    move-result-object v0

    if-ne v0, p0, :cond_14

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->getAdapterIndex()I

    move-result v0

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->mAdapterIdx:I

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
    .registers 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "elapsedTime"    # J

    .prologue
    .line 315
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->stillProperModel()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 316
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    iget-object v1, v1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getDefaultAlbumArt()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/glwidget/model/BitmapModel;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 318
    :cond_13
    return-void
.end method

.method public onPublishImage(Landroid/net/Uri;Landroid/graphics/Bitmap;J)V
    .registers 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "elapsedTime"    # J

    .prologue
    .line 307
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->stillProperModel()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 308
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->mAlbumModel:Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/glwidget/model/BitmapModel;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 309
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->requestRender()V

    .line 311
    :cond_12
    return-void
.end method
