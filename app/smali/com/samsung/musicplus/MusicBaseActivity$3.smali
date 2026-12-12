.class Lcom/samsung/musicplus/MusicBaseActivity$3;
.super Landroid/content/BroadcastReceiver;
.source "MusicBaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/MusicBaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/MusicBaseActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/MusicBaseActivity;)V
    .registers 2

    .prologue
    .line 409
    iput-object p1, p0, Lcom/samsung/musicplus/MusicBaseActivity$3;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 412
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 413
    .local v0, "action":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 414
    .local v3, "data":Landroid/os/Bundle;
    if-eqz v3, :cond_40

    .line 415
    const-string v10, "id"

    invoke-virtual {v3, v10}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    .line 416
    .local v6, "debugId":J
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentAudioId()J

    move-result-wide v4

    .line 417
    .local v4, "debugCurrentId":J
    const-string v10, "MusicUi"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "action : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " id : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " currentId : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    .end local v4    # "debugCurrentId":J
    .end local v6    # "debugId":J
    :cond_40
    const-string v10, "com.samsung.musicplus.action.PREPARE_COMPLETED"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_50

    const-string v10, "com.samsung.musicplus.action.META_EDITED"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_95

    .line 424
    :cond_50
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v10

    const-string v11, "id"

    invoke-virtual {v10, v11}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 425
    .local v8, "id":J
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentAudioId()J

    move-result-wide v1

    .line 426
    .local v1, "currentId":J
    const-wide/16 v10, 0x0

    cmp-long v10, v1, v10

    if-lez v10, :cond_95

    cmp-long v10, v8, v1

    if-eqz v10, :cond_95

    .line 429
    const-string v10, "MusicUi"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Audio id is different so, ignore action : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " id : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " currentId : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 441
    .end local v1    # "currentId":J
    .end local v8    # "id":J
    :goto_94
    return-void

    .line 434
    :cond_95
    iget-object v10, p0, Lcom/samsung/musicplus/MusicBaseActivity$3;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    # invokes: Lcom/samsung/musicplus/MusicBaseActivity;->isStartReservation()Z
    invoke-static {v10}, Lcom/samsung/musicplus/MusicBaseActivity;->access$000(Lcom/samsung/musicplus/MusicBaseActivity;)Z

    move-result v10

    if-nez v10, :cond_ab

    iget-object v10, p0, Lcom/samsung/musicplus/MusicBaseActivity$3;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    invoke-virtual {v10}, Lcom/samsung/musicplus/MusicBaseActivity;->isServiceConnected()Z

    move-result v10

    if-eqz v10, :cond_ab

    .line 435
    iget-object v10, p0, Lcom/samsung/musicplus/MusicBaseActivity$3;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    invoke-virtual {v10, p2}, Lcom/samsung/musicplus/MusicBaseActivity;->onReceivePlayerState(Landroid/content/Intent;)V

    goto :goto_94

    .line 439
    :cond_ab
    iget-object v10, p0, Lcom/samsung/musicplus/MusicBaseActivity$3;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    # getter for: Lcom/samsung/musicplus/MusicBaseActivity;->mReservedAction:Ljava/util/ArrayList;
    invoke-static {v10}, Lcom/samsung/musicplus/MusicBaseActivity;->access$100(Lcom/samsung/musicplus/MusicBaseActivity;)Ljava/util/ArrayList;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_94
.end method
