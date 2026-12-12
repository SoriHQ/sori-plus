.class Lcom/samsung/musicplus/player/PlayerView$1;
.super Landroid/os/Handler;
.source "PlayerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/PlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/PlayerView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/PlayerView;)V
    .registers 2

    .prologue
    .line 156
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerView$1;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 160
    iget v2, p1, Landroid/os/Message;->what:I

    sparse-switch v2, :sswitch_data_1e

    .line 171
    :goto_5
    return-void

    .line 162
    :sswitch_6
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView$1;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/PlayerView;->refreshNow()J

    move-result-wide v0

    .line 163
    .local v0, "next":J
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView$1;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3}, Lcom/samsung/musicplus/player/PlayerView;->access$100(Lcom/samsung/musicplus/player/PlayerView;JZ)V

    goto :goto_5

    .line 166
    .end local v0    # "next":J
    :sswitch_13
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerView$1;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-static {v3, v2}, Lcom/samsung/musicplus/player/PlayerView;->access$200(Lcom/samsung/musicplus/player/PlayerView;Landroid/graphics/Bitmap;)V

    goto :goto_5

    .line 160
    nop

    :sswitch_data_1e
    .sparse-switch
        0x1 -> :sswitch_6
        0xc8 -> :sswitch_13
    .end sparse-switch
.end method
