.class Lcom/samsung/musicplus/player/FullPlayerView$17;
.super Ljava/lang/Object;
.source "FullPlayerView.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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
    .line 2256
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$17;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromTouch"    # Z

    .prologue
    .line 2260
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$17;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-boolean v0, v0, Lcom/samsung/musicplus/player/PlayerView;->mPause:Z

    if-eqz v0, :cond_7

    .line 2267
    :cond_6
    :goto_6
    return-void

    .line 2264
    :cond_7
    if-eqz p3, :cond_6

    .line 2265
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$17;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v0, p2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$3600(Lcom/samsung/musicplus/player/FullPlayerView;I)V

    goto :goto_6
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 2271
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 2275
    return-void
.end method
