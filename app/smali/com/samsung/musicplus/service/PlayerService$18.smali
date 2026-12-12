.class Lcom/samsung/musicplus/service/PlayerService$18;
.super Ljava/lang/Object;
.source "PlayerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/service/PlayerService;->changeToDefaultPlayer(Z)V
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
    .line 2365
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$18;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 2369
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$18;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3602(Lcom/samsung/musicplus/service/PlayerService;Z)Z

    .line 2370
    return-void
.end method
