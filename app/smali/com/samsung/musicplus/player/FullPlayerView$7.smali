.class Lcom/samsung/musicplus/player/FullPlayerView$7;
.super Ljava/lang/Object;
.source "FullPlayerView.java"

# interfaces
.implements Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;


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
    .line 561
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$7;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationFinished(Lcom/samsung/musicplus/glwidget/GLGalleryView;)V
    .registers 7
    .param p1, "view"    # Lcom/samsung/musicplus/glwidget/GLGalleryView;

    .prologue
    .line 565
    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getSelectedItemPosition()I

    move-result v2

    .line 567
    .local v2, "position":I
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListPosition()I

    move-result v3

    if-eq v3, v2, :cond_11

    .line 568
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPlaying()Z

    move-result v3

    invoke-static {v2, v3}, Lcom/samsung/musicplus/util/ServiceUtils;->setQueuePosition(IZ)V

    .line 571
    :cond_11
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$7;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v3}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1400(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 572
    .local v0, "albumArtUri":Landroid/net/Uri;
    invoke-static {}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2000()Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 573
    .local v1, "color":Ljava/lang/Integer;
    if-nez v1, :cond_32

    .line 574
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$7;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    const v4, -0x515152

    invoke-static {v3, v4}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2100(Lcom/samsung/musicplus/player/FullPlayerView;I)V

    .line 578
    :goto_31
    return-void

    .line 576
    :cond_32
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$7;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v3, v4}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2100(Lcom/samsung/musicplus/player/FullPlayerView;I)V

    goto :goto_31
.end method

.method public onAnimationStarted(Lcom/samsung/musicplus/glwidget/GLGalleryView;)V
    .registers 2
    .param p1, "view"    # Lcom/samsung/musicplus/glwidget/GLGalleryView;

    .prologue
    .line 582
    return-void
.end method

.method public onAnimationUpdate(Lcom/samsung/musicplus/glwidget/GLGalleryView;F)V
    .registers 13
    .param p1, "view"    # Lcom/samsung/musicplus/glwidget/GLGalleryView;
    .param p2, "fraction"    # F

    .prologue
    const v9, -0x515152

    .line 586
    iget-object v6, p0, Lcom/samsung/musicplus/player/FullPlayerView$7;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v6}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2200(Lcom/samsung/musicplus/player/FullPlayerView;)V

    .line 587
    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->isFlinging()Z

    move-result v6

    if-eqz v6, :cond_f

    .line 624
    :goto_e
    return-void

    .line 592
    :cond_f
    invoke-static {}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2000()Ljava/util/HashMap;

    move-result-object v6

    iget-object v7, p0, Lcom/samsung/musicplus/player/FullPlayerView$7;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v7}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1400(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/util/SparseArray;

    move-result-object v7

    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getSelectedItemPosition()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 594
    .local v2, "color1":Ljava/lang/Integer;
    const/4 v3, 0x0

    .line 595
    .local v3, "color2":Ljava/lang/Integer;
    if-nez v2, :cond_35

    .line 596
    const-string v6, "MusicUi"

    const-string v7, "onAnimationUpdate can\'t get color1"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 600
    :cond_35
    iget-object v6, p0, Lcom/samsung/musicplus/player/FullPlayerView$7;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v6}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1600(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    move-result-object v6

    invoke-virtual {v6}, Lcom/samsung/musicplus/glwidget/GLGalleryCursorAdapter;->getCount()I

    move-result v6

    int-to-float v0, v6

    .line 601
    .local v0, "adapterCount":F
    const/4 v6, 0x0

    cmpg-float v6, p2, v6

    if-gez v6, :cond_8e

    .line 603
    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getSelectedItemPosition()I

    move-result v6

    add-int/lit8 v5, v6, -0x1

    .line 604
    .local v5, "nextPosition":I
    if-gez v5, :cond_50

    .line 605
    int-to-float v6, v5

    add-float/2addr v6, v0

    float-to-int v5, v6

    .line 607
    :cond_50
    neg-float p2, p2

    .line 615
    :cond_51
    :goto_51
    invoke-static {}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2000()Ljava/util/HashMap;

    move-result-object v6

    iget-object v7, p0, Lcom/samsung/musicplus/player/FullPlayerView$7;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v7}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1400(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/util/SparseArray;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .end local v3    # "color2":Ljava/lang/Integer;
    check-cast v3, Ljava/lang/Integer;

    .line 616
    .restart local v3    # "color2":Ljava/lang/Integer;
    if-nez v3, :cond_72

    .line 617
    const-string v6, "MusicUi"

    const-string v7, "onAnimationUpdate can\'t get color2"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 620
    :cond_72
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/high16 v8, 0x3f000000    # 0.5f

    invoke-static {v6, v7, v8}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mixColorsRGB(IIF)I

    move-result v4

    .line 622
    .local v4, "m":I
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6, v4, p2}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mixColorsRGB(IIF)I

    move-result v1

    .line 623
    .local v1, "color":I
    iget-object v6, p0, Lcom/samsung/musicplus/player/FullPlayerView$7;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v6, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2100(Lcom/samsung/musicplus/player/FullPlayerView;I)V

    goto :goto_e

    .line 610
    .end local v1    # "color":I
    .end local v4    # "m":I
    .end local v5    # "nextPosition":I
    :cond_8e
    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getSelectedItemPosition()I

    move-result v6

    add-int/lit8 v5, v6, 0x1

    .line 611
    .restart local v5    # "nextPosition":I
    int-to-float v6, v5

    cmpl-float v6, v6, v0

    if-lez v6, :cond_51

    .line 612
    int-to-float v6, v5

    sub-float/2addr v6, v0

    float-to-int v5, v6

    goto :goto_51
.end method
