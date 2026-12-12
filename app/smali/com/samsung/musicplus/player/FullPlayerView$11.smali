.class Lcom/samsung/musicplus/player/FullPlayerView$11;
.super Ljava/lang/Object;
.source "FullPlayerView.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/FullPlayerView;->toggleLyricView()Z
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
    .line 772
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$11;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 776
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$11;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1000(Lcom/samsung/musicplus/player/FullPlayerView;)V

    .line 777
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 786
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 3
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 781
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$11;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$3000(Lcom/samsung/musicplus/player/FullPlayerView;)V

    .line 782
    return-void
.end method
