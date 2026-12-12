.class Lcom/samsung/musicplus/player/SetAsActivity$4;
.super Ljava/lang/Object;
.source "SetAsActivity.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/SetAsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/SetAsActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/SetAsActivity;)V
    .registers 2

    .prologue
    .line 473
    iput-object p1, p0, Lcom/samsung/musicplus/player/SetAsActivity$4;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .registers 5
    .param p1, "focusChange"    # I

    .prologue
    .line 476
    packed-switch p1, :pswitch_data_52

    .line 486
    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;
    invoke-static {}, Lcom/samsung/musicplus/player/SetAsActivity;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown audio focus change code,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    :cond_1d
    :goto_1d
    return-void

    .line 480
    :pswitch_1e
    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;
    invoke-static {}, Lcom/samsung/musicplus/player/SetAsActivity;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AudioFocus: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->v(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity$4;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->mMediaPlayer:Landroid/media/MediaPlayer;
    invoke-static {v0}, Lcom/samsung/musicplus/player/SetAsActivity;->access$500(Lcom/samsung/musicplus/player/SetAsActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity$4;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->mMediaPlayer:Landroid/media/MediaPlayer;
    invoke-static {v0}, Lcom/samsung/musicplus/player/SetAsActivity;->access$500(Lcom/samsung/musicplus/player/SetAsActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 482
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity$4;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    # invokes: Lcom/samsung/musicplus/player/SetAsActivity;->stopMediaPlayer()V
    invoke-static {v0}, Lcom/samsung/musicplus/player/SetAsActivity;->access$600(Lcom/samsung/musicplus/player/SetAsActivity;)V

    goto :goto_1d

    .line 476
    :pswitch_data_52
    .packed-switch -0x3
        :pswitch_1e
        :pswitch_1e
        :pswitch_1e
    .end packed-switch
.end method
