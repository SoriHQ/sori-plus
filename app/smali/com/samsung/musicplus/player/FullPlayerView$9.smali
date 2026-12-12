.class Lcom/samsung/musicplus/player/FullPlayerView$9;
.super Ljava/lang/Object;
.source "FullPlayerView.java"

# interfaces
.implements Lcom/samsung/musicplus/widget/TouchNotifyRelativeLayout$OnTouchNotifyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/FullPlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field mRect:Landroid/graphics/Rect;

.field final synthetic this$0:Lcom/samsung/musicplus/player/FullPlayerView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;)V
    .registers 3

    .prologue
    .line 651
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 689
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->mRect:Landroid/graphics/Rect;

    return-void
.end method

.method private checkConditionForParticle()Z
    .registers 2

    .prologue
    .line 686
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->getAlbumViewVisibility()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mAddToPlayListShowing:Z
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2800(Lcom/samsung/musicplus/player/FullPlayerView;)Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mIsVolumeBarShowing:Z
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2900(Lcom/samsung/musicplus/player/FullPlayerView;)Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method private isInsideView([ILandroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 9
    .param p1, "screenCoord"    # [I
    .param p2, "view"    # Landroid/view/View;
    .param p3, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 692
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    .line 693
    .local v0, "x":F
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    .line 694
    .local v1, "y":F
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->mRect:Landroid/graphics/Rect;

    invoke-virtual {p2, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_1c

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->mRect:Landroid/graphics/Rect;

    float-to-int v3, v0

    float-to-int v4, v1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    if-eqz v2, :cond_1c

    const/4 v2, 0x1

    :goto_1b
    return v2

    :cond_1c
    const/4 v2, 0x0

    goto :goto_1b
.end method


# virtual methods
.method public onTouchNotify(Landroid/view/View;Landroid/view/MotionEvent;)V
    .registers 9
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 654
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView$9;->checkConditionForParticle()Z

    move-result v1

    if-eqz v1, :cond_166

    .line 655
    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onTouchNotify x: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " y: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " rawX: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " rawY: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " isLyricViewShowing: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v3}, Lcom/samsung/musicplus/player/FullPlayerView;->isLyricViewShowing()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 658
    const/4 v0, 0x0

    .line 659
    .local v0, "bm":Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1500(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    if-eqz v1, :cond_da

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->isLyricViewShowing()Z

    move-result v1

    if-nez v1, :cond_da

    .line 660
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1500(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->asView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I
    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2400(Lcom/samsung/musicplus/player/FullPlayerView;)[I

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 661
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2400(Lcom/samsung/musicplus/player/FullPlayerView;)[I

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;
    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1500(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v2

    invoke-interface {v2}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->asView()Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v1, v2, p2}, Lcom/samsung/musicplus/player/FullPlayerView$9;->isInsideView([ILandroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_da

    .line 662
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesInCoord:[F
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2500(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I
    invoke-static {v3}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2400(Lcom/samsung/musicplus/player/FullPlayerView;)[I

    move-result-object v3

    aget v3, v3, v4

    int-to-float v3, v3

    sub-float/2addr v2, v3

    aput v2, v1, v4

    .line 663
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesInCoord:[F
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2500(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I
    invoke-static {v3}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2400(Lcom/samsung/musicplus/player/FullPlayerView;)[I

    move-result-object v3

    aget v3, v3, v5

    int-to-float v3, v3

    sub-float/2addr v2, v3

    aput v2, v1, v5

    .line 664
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1500(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesInCoord:[F
    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2500(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesOutCoord:[F
    invoke-static {v3}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2600(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getAlbumArtForCoord([F[F)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 667
    :cond_da
    if-nez v0, :cond_14f

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2700(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    if-eqz v1, :cond_14f

    .line 668
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2700(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->asView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I
    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2400(Lcom/samsung/musicplus/player/FullPlayerView;)[I

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 669
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2400(Lcom/samsung/musicplus/player/FullPlayerView;)[I

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;
    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2700(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v2

    invoke-interface {v2}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->asView()Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v1, v2, p2}, Lcom/samsung/musicplus/player/FullPlayerView$9;->isInsideView([ILandroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_14f

    .line 670
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesInCoord:[F
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2500(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I
    invoke-static {v3}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2400(Lcom/samsung/musicplus/player/FullPlayerView;)[I

    move-result-object v3

    aget v3, v3, v4

    int-to-float v3, v3

    sub-float/2addr v2, v3

    aput v2, v1, v4

    .line 671
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesInCoord:[F
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2500(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I
    invoke-static {v3}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2400(Lcom/samsung/musicplus/player/FullPlayerView;)[I

    move-result-object v3

    aget v3, v3, v5

    int-to-float v3, v3

    sub-float/2addr v2, v3

    aput v2, v1, v5

    .line 672
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2700(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesInCoord:[F
    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2500(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesOutCoord:[F
    invoke-static {v3}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2600(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getAlbumArtForCoord([F[F)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 676
    :cond_14f
    if-eqz v0, :cond_166

    .line 677
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesOutCoord:[F
    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2600(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v1

    aget v1, v1, v4

    float-to-int v1, v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$9;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesOutCoord:[F
    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2600(Lcom/samsung/musicplus/player/FullPlayerView;)[F

    move-result-object v2

    aget v2, v2, v5

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    .line 683
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    :cond_166
    return-void
.end method
