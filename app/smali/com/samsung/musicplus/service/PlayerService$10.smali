.class Lcom/samsung/musicplus/service/PlayerService$10;
.super Ljava/lang/Object;
.source "PlayerService.java"

# interfaces
.implements Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/service/PlayerService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/service/PlayerService;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 2

    .prologue
    .line 825
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(ZZ)V
    .registers 6
    .param p1, "currentSongChanged"    # Z
    .param p2, "queueChanged"    # Z

    .prologue
    .line 835
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 836
    const-string v0, "MusicService"

    const-string v1, "onChanged, media server died!"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 840
    if-eqz p2, :cond_1d

    .line 843
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const-string v1, "com.samsung.musicplus.action.QUEUE_CHANGED"

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3000(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;)V

    .line 845
    :cond_1d
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->getListItemCount()I

    move-result v0

    if-nez v0, :cond_2a

    .line 846
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->stop()V
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$2800(Lcom/samsung/musicplus/service/PlayerService;)V

    .line 864
    :cond_2a
    :goto_2a
    return-void

    .line 850
    :cond_2b
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChanged currentSongChanged : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " queueChanged : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 852
    if-eqz p1, :cond_64

    .line 853
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v1

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V
    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$300(Lcom/samsung/musicplus/service/PlayerService;Z)V

    .line 855
    :cond_64
    if-eqz p2, :cond_6d

    .line 858
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const-string v1, "com.samsung.musicplus.action.QUEUE_CHANGED"

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3000(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;)V

    .line 861
    :cond_6d
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->getListItemCount()I

    move-result v0

    if-nez v0, :cond_2a

    .line 862
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$10;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->stop()V
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$2800(Lcom/samsung/musicplus/service/PlayerService;)V

    goto :goto_2a
.end method
