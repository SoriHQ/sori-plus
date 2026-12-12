.class Lcom/samsung/musicplus/player/FullPlayerView$3;
.super Landroid/os/Handler;
.source "FullPlayerView.java"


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
    .line 390
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method private onLyricLoadFinished(Ljava/lang/String;)V
    .registers 7
    .param p1, "lyric"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x4

    const/4 v3, 0x0

    .line 411
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mPreferences:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$300(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "lyric"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_73

    .line 412
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LYRIC_DECODED : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    if-eqz p1, :cond_7a

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7a

    .line 415
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # invokes: Lcom/samsung/musicplus/player/FullPlayerView;->ensureLyricView()Z
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$400(Lcom/samsung/musicplus/player/FullPlayerView;)Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 416
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mLyricText:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$500(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/sori/plus/Lyrics;->show(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 417
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mLyricViewShowing:Z
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$600(Lcom/samsung/musicplus/player/FullPlayerView;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 418
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mLyricScroll:Landroid/widget/ScrollView;
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$700(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v0, v3, v3}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 419
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # invokes: Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V
    invoke-static {v0, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->access$800(Lcom/samsung/musicplus/player/FullPlayerView;I)V

    .line 420
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$900(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/LyricScrollView;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v1, v1, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f050007

    invoke-static {v1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/player/LyricScrollView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 432
    :cond_6e
    :goto_6e
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # invokes: Lcom/samsung/musicplus/player/FullPlayerView;->refreshTopTitleView()V
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1000(Lcom/samsung/musicplus/player/FullPlayerView;)V

    .line 434
    :cond_73
    return-void

    .line 423
    :cond_74
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # invokes: Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V
    invoke-static {v0, v4}, Lcom/samsung/musicplus/player/FullPlayerView;->access$800(Lcom/samsung/musicplus/player/FullPlayerView;I)V

    goto :goto_6e

    .line 427
    :cond_7a
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mLyricText:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$500(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_6e

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$900(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/LyricScrollView;

    move-result-object v0

    if-eqz v0, :cond_6e

    .line 428
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mLyricText:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$500(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/sori/plus/Lyrics;->show(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 429
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # invokes: Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V
    invoke-static {v0, v4}, Lcom/samsung/musicplus/player/FullPlayerView;->access$800(Lcom/samsung/musicplus/player/FullPlayerView;I)V

    goto :goto_6e
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 394
    iget v1, p1, Landroid/os/Message;->what:I

    sparse-switch v1, :sswitch_data_26

    .line 408
    :goto_5
    return-void

    .line 396
    :sswitch_6
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$200(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamVolume(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeButton(I)V

    goto :goto_5

    .line 399
    :sswitch_17
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$3;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->hideVolumePanel()V

    goto :goto_5

    .line 402
    :sswitch_1d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 403
    .local v0, "lyric":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView$3;->onLyricLoadFinished(Ljava/lang/String;)V

    goto :goto_5

    .line 394
    nop

    :sswitch_data_26
    .sparse-switch
        0x1 -> :sswitch_6
        0x2 -> :sswitch_17
        0x12c -> :sswitch_1d
    .end sparse-switch
.end method
