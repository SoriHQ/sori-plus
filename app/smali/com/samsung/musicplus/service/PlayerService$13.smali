.class Lcom/samsung/musicplus/service/PlayerService$13;
.super Ljava/lang/Object;
.source "PlayerService.java"

# interfaces
.implements Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/service/PlayerService;->createControlClient(Landroid/content/ComponentName;)V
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
    .line 969
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$13;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCommandSet(II)V
    .registers 6
    .param p1, "key"    # I
    .param p2, "value"    # I

    .prologue
    .line 972
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCommandSet key : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", value : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 973
    const/4 v0, 0x2

    if-ne p1, v0, :cond_39

    .line 974
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$13;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->getRepeat()I

    move-result v0

    if-eq p2, v0, :cond_33

    .line 975
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$13;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/service/PlayerService;->setRepeat(I)V

    .line 988
    :cond_32
    :goto_32
    return-void

    .line 978
    :cond_33
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$13;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->notifySettingToRemoteClient()V
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$3100(Lcom/samsung/musicplus/service/PlayerService;)V

    goto :goto_32

    .line 980
    :cond_39
    const/4 v0, 0x3

    if-ne p1, v0, :cond_32

    .line 981
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$13;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->getShuffle()I

    move-result v0

    if-eq p2, v0, :cond_4a

    .line 982
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$13;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/service/PlayerService;->setShuffle(I)V

    goto :goto_32

    .line 985
    :cond_4a
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$13;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->notifySettingToRemoteClient()V
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$3100(Lcom/samsung/musicplus/service/PlayerService;)V

    goto :goto_32
.end method
