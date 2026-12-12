.class Lcom/samsung/musicplus/service/PlayerService$8;
.super Landroid/content/BroadcastReceiver;
.source "PlayerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/PlayerService;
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
    .line 670
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$8;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v6, -0x1

    .line 675
    const-string v3, "MusicPlayer"

    const-string v4, "from"

    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 692
    :cond_f
    :goto_f
    return-void

    .line 679
    :cond_10
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 680
    .local v0, "action":Ljava/lang/String;
    const-string v3, "MusicService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mSettingReceiver "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 681
    const-string v3, "com.android.music.settingchanged"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 683
    const-string v3, "repeat"

    invoke-virtual {p2, v3, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 684
    .local v1, "repeat":I
    if-eq v1, v6, :cond_49

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$8;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v3}, Lcom/samsung/musicplus/service/PlayerService;->getRepeat()I

    move-result v3

    if-eq v3, v1, :cond_49

    .line 685
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$8;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v3, v1}, Lcom/samsung/musicplus/service/PlayerService;->setRepeat(I)V

    .line 687
    :cond_49
    const-string v3, "shuffle"

    invoke-virtual {p2, v3, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 688
    .local v2, "shuffle":I
    if-eq v2, v6, :cond_f

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$8;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v3}, Lcom/samsung/musicplus/service/PlayerService;->getShuffle()I

    move-result v3

    if-eq v3, v2, :cond_f

    .line 689
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$8;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v3, v2}, Lcom/samsung/musicplus/service/PlayerService;->setShuffle(I)V

    goto :goto_f
.end method
