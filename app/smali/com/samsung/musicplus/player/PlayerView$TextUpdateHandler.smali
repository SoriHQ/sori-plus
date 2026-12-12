.class Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;
.super Landroid/os/Handler;
.source "PlayerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/PlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextUpdateHandler"
.end annotation


# instance fields
.field private mRunnable:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/samsung/musicplus/player/PlayerView;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/player/PlayerView;)V
    .registers 3

    .prologue
    .line 180
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 182
    new-instance v0, Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler$1;-><init>(Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;->mRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/player/PlayerView;Lcom/samsung/musicplus/player/PlayerView$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/player/PlayerView;
    .param p2, "x1"    # Lcom/samsung/musicplus/player/PlayerView$1;

    .prologue
    .line 180
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;-><init>(Lcom/samsung/musicplus/player/PlayerView;)V

    return-void
.end method


# virtual methods
.method public updateText()V
    .registers 2

    .prologue
    .line 199
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 200
    return-void
.end method
