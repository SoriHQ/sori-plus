.class Lcom/samsung/musicplus/player/PlayerView$3;
.super Ljava/lang/Object;
.source "PlayerView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/PlayerView;->setOnClickListener(Landroid/view/View;)V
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
    .line 329
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerView$3;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 333
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 335
    .local v0, "viewId":I
    sparse-switch v0, :sswitch_data_28

    .line 353
    :goto_7
    return-void

    .line 337
    :sswitch_8
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->togglePlay()V

    .line 338
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView$3;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPlaying()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/player/PlayerView;->updatePlayState(Z)V

    goto :goto_7

    .line 342
    :sswitch_15
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView$3;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/PlayerView;->togglePlayerView()V

    goto :goto_7

    .line 345
    :sswitch_1b
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView$3;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/PlayerView;->toggleShuffle()V

    goto :goto_7

    .line 348
    :sswitch_21
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView$3;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/PlayerView;->toggleRepeat()V

    goto :goto_7

    .line 335
    nop

    :sswitch_data_28
    .sparse-switch
        0x7f0a00b4 -> :sswitch_1b
        0x7f0a00b5 -> :sswitch_21
        0x7f0a00b7 -> :sswitch_8
        0x7f0a00cc -> :sswitch_15
        0x7f0a00cf -> :sswitch_15
    .end sparse-switch
.end method
