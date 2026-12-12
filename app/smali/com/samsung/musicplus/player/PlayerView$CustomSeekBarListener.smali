.class Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;
.super Ljava/lang/Object;
.source "PlayerView.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/PlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CustomSeekBarListener"
.end annotation


# static fields
.field private static final SKIP_INTERVAL:I = 0x4


# instance fields
.field private mKeyPressed:Z

.field private mProgressPoint:I

.field private mStartTracking:Z

.field final synthetic this$0:Lcom/samsung/musicplus/player/PlayerView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/PlayerView;)V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 663
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 665
    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mKeyPressed:Z

    .line 667
    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mStartTracking:Z

    .line 703
    iput v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mProgressPoint:I

    return-void
.end method

.method private seek()V
    .registers 4

    .prologue
    .line 699
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-static {v0}, Lcom/samsung/musicplus/player/PlayerView;->access$900(Lcom/samsung/musicplus/player/PlayerView;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/ServiceUtils;->seek(J)J

    .line 700
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    const-wide/16 v1, -0x1

    invoke-static {v0, v1, v2}, Lcom/samsung/musicplus/player/PlayerView;->access$902(Lcom/samsung/musicplus/player/PlayerView;J)J

    .line 701
    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 8
    .param p1, "v"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 709
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    .line 711
    .local v0, "action":I
    packed-switch v0, :pswitch_data_2a

    .line 723
    iput-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mKeyPressed:Z

    .line 724
    iput v2, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mProgressPoint:I

    .line 727
    :cond_d
    :goto_d
    return v2

    .line 713
    :pswitch_e
    const/16 v1, 0x15

    if-ne p2, v1, :cond_1b

    .line 714
    iget v1, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mProgressPoint:I

    add-int/lit8 v1, v1, -0x4

    iput v1, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mProgressPoint:I

    .line 715
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mKeyPressed:Z

    goto :goto_d

    .line 716
    :cond_1b
    const/16 v1, 0x16

    if-ne p2, v1, :cond_d

    .line 717
    iget v1, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mProgressPoint:I

    add-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mProgressPoint:I

    .line 718
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mKeyPressed:Z

    goto :goto_d

    .line 711
    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_e
    .end packed-switch
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 9
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .prologue
    .line 677
    if-nez p3, :cond_3

    .line 690
    :cond_2
    :goto_2
    return-void

    .line 680
    :cond_3
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mStartTracking:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mKeyPressed:Z

    if-eqz v0, :cond_30

    .line 681
    :cond_b
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/PlayerView;->access$1000(Lcom/samsung/musicplus/player/PlayerView;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-static {v3}, Lcom/samsung/musicplus/player/PlayerView;->access$1100(Lcom/samsung/musicplus/player/PlayerView;)Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mProgressPoint:I

    add-int/2addr v4, p2

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;->reprocessProgress(I)I

    move-result v3

    int-to-long v3, v3

    mul-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/samsung/musicplus/player/PlayerView;->access$902(Lcom/samsung/musicplus/player/PlayerView;J)J

    .line 683
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mProgressPoint:I

    .line 684
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/PlayerView;->refreshNow()J

    .line 686
    :cond_30
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mKeyPressed:Z

    if-eqz v0, :cond_2

    .line 687
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->seek()V

    goto :goto_2
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 671
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mStartTracking:Z

    .line 672
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mKeyPressed:Z

    .line 673
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 694
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->seek()V

    .line 695
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;->mStartTracking:Z

    .line 696
    return-void
.end method
