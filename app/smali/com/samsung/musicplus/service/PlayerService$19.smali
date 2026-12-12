.class Lcom/samsung/musicplus/service/PlayerService$19;
.super Landroid/os/Handler;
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
    .line 2389
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$19;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 2395
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$19;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/service/PlayerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 2396
    .local v0, "am":Landroid/app/ActivityManager;
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$19;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService$ActivityManagerCompat;->forceStopPackage(Landroid/app/ActivityManager;Ljava/lang/String;)V

    .line 2397
    const-string v1, "MusicService"

    const-string v2, "stopMusicPackage end and this will not be printed. Because this package already force stopped"

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2399
    return-void
.end method
