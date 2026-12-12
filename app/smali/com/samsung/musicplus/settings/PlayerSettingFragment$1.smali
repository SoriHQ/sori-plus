.class Lcom/samsung/musicplus/settings/PlayerSettingFragment$1;
.super Landroid/os/Handler;
.source "PlayerSettingFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/settings/PlayerSettingFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V
    .registers 2

    .prologue
    .line 247
    iput-object p1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$1;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 250
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_c

    .line 255
    :goto_5
    return-void

    .line 252
    :pswitch_6
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$1;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$000(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V

    goto :goto_5

    .line 250
    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_6
    .end packed-switch
.end method
