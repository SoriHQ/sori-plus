.class Lcom/samsung/musicplus/service/PlayerService$21;
.super Landroid/database/ContentObserver;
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
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerService;Landroid/os/Handler;)V
    .registers 3
    .param p2, "x0"    # Landroid/os/Handler;

    .prologue
    .line 3016
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$21;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4
    .param p1, "selfChange"    # Z

    .prologue
    .line 3019
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 3020
    const-string v0, "MusicService"

    const-string v1, " mObserverForUpsmChange:onChange will pause."

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3021
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$21;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 3022
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$21;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    .line 3024
    :cond_17
    return-void
.end method
