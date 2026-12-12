.class Lcom/samsung/musicplus/player/FullPlayerView$1;
.super Ljava/lang/Object;
.source "FullPlayerView.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/FullPlayerView;->handleAlbumFlingEvent(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/FullPlayerView;

.field final synthetic val$direction:I

.field final synthetic val$in:Landroid/view/animation/Animation;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;ILandroid/view/animation/Animation;)V
    .registers 4

    .prologue
    .line 353
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$1;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iput p2, p0, Lcom/samsung/musicplus/player/FullPlayerView$1;->val$direction:I

    iput-object p3, p0, Lcom/samsung/musicplus/player/FullPlayerView$1;->val$in:Landroid/view/animation/Animation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 4
    .param p1, "arg0"    # Landroid/view/animation/Animation;

    .prologue
    .line 356
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$1;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$000(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 357
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2
    .param p1, "arg0"    # Landroid/view/animation/Animation;

    .prologue
    .line 361
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 5
    .param p1, "arg0"    # Landroid/view/animation/Animation;

    .prologue
    .line 365
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$1;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/PlayerView;->getAlbumArtView()Landroid/widget/ImageView;

    move-result-object v0

    .line 366
    .local v0, "albumArt":Landroid/widget/ImageView;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 367
    iget v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$1;->val$direction:I

    const/16 v2, 0x67

    if-ne v1, v2, :cond_19

    .line 368
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->playNext()V

    .line 372
    :goto_13
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$1;->val$in:Landroid/view/animation/Animation;

    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 373
    return-void

    .line 370
    :cond_19
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/samsung/musicplus/util/ServiceUtils;->playPrev(Z)V

    goto :goto_13
.end method
