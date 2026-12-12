.class Lcom/samsung/musicplus/service/MultiPlayer$4;
.super Ljava/lang/Object;
.source "MultiPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/MultiPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/service/MultiPlayer;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/MultiPlayer;)V
    .registers 2

    .prologue
    .line 249
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 8
    .param p1, "mp"    # Landroid/media/MediaPlayer;

    .prologue
    const-wide/16 v4, 0x0

    .line 252
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->access$702(Lcom/samsung/musicplus/service/MultiPlayer;I)I

    .line 253
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "------------- onPrepared --------- audiosession id : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mIsSupposedToBePlaying : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v2}, Lcom/samsung/musicplus/service/MultiPlayer;->access$100(Lcom/samsung/musicplus/service/MultiPlayer;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mSeekPosition : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v2}, Lcom/samsung/musicplus/service/MultiPlayer;->access$800(Lcom/samsung/musicplus/service/MultiPlayer;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v1}, Lcom/samsung/musicplus/service/MultiPlayer;->access$900(Lcom/samsung/musicplus/service/MultiPlayer;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->setPlaySpeed(F)V

    .line 260
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->access$800(Lcom/samsung/musicplus/service/MultiPlayer;)J

    move-result-wide v0

    cmp-long v0, v0, v4

    if-lez v0, :cond_69

    .line 261
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v1}, Lcom/samsung/musicplus/service/MultiPlayer;->access$800(Lcom/samsung/musicplus/service/MultiPlayer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/service/MultiPlayer;->seek(J)J

    .line 262
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v0, v4, v5}, Lcom/samsung/musicplus/service/MultiPlayer;->access$802(Lcom/samsung/musicplus/service/MultiPlayer;J)J

    .line 265
    :cond_69
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->access$1000(Lcom/samsung/musicplus/service/MultiPlayer;)Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;

    move-result-object v0

    if-eqz v0, :cond_80

    .line 266
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->access$1000(Lcom/samsung/musicplus/service/MultiPlayer;)Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer$4;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v1}, Lcom/samsung/musicplus/service/MultiPlayer;->access$100(Lcom/samsung/musicplus/service/MultiPlayer;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;->onPrepared(Z)V

    .line 268
    :cond_80
    return-void
.end method
