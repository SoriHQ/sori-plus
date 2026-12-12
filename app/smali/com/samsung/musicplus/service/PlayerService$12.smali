.class Lcom/samsung/musicplus/service/PlayerService$12;
.super Ljava/lang/Object;
.source "PlayerService.java"

# interfaces
.implements Landroid/media/RemoteControlClient$OnGetPlaybackPositionListener;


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
    .line 960
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$12;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetPlaybackPosition()J
    .registers 3

    .prologue
    .line 963
    const-string v0, "MusicService"

    const-string v1, "onGetPlaybackPosition"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 964
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$12;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v0

    return-wide v0
.end method
