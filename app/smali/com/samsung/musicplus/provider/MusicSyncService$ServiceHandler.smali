.class final Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;
.super Landroid/os/Handler;
.source "MusicSyncService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/provider/MusicSyncService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ServiceHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/provider/MusicSyncService;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/provider/MusicSyncService;)V
    .registers 2

    .prologue
    .line 258
    iput-object p1, p0, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->this$0:Lcom/samsung/musicplus/provider/MusicSyncService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/provider/MusicSyncService;Lcom/samsung/musicplus/provider/MusicSyncService$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/provider/MusicSyncService;
    .param p2, "x1"    # Lcom/samsung/musicplus/provider/MusicSyncService$1;

    .prologue
    .line 258
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;-><init>(Lcom/samsung/musicplus/provider/MusicSyncService;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 261
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->this$0:Lcom/samsung/musicplus/provider/MusicSyncService;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-static {v0, v1}, Lcom/samsung/musicplus/provider/MusicSyncService;->access$100(Lcom/samsung/musicplus/provider/MusicSyncService;I)V

    .line 262
    return-void
.end method
