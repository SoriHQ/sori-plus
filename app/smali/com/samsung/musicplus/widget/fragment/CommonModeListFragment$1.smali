.class Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;
.super Landroid/os/Handler;
.source "CommonModeListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)V
    .registers 2

    .prologue
    .line 48
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 51
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_ba

    .line 82
    :cond_5
    :goto_5
    return-void

    .line 53
    :pswitch_6
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;

    move-result-object v1

    if-nez v1, :cond_34

    .line 54
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    new-instance v2, Landroid/app/ProgressDialog;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$100(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    invoke-static {v1, v2}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$002(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    .line 55
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v2}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$100(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/Activity;

    move-result-object v2

    const v3, 0x7f0e0076

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 57
    :cond_34
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    goto :goto_5

    .line 60
    :pswitch_3e
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 62
    :try_start_52
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V
    :try_end_5b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_52 .. :try_end_5b} :catch_62

    .line 69
    :goto_5b
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$002(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    goto :goto_5

    .line 63
    :catch_62
    move-exception v0

    .line 67
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v1, "MusicUiList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "Window\'s IllegalArgument "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5b

    .line 73
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :pswitch_84
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;

    move-result-object v1

    if-nez v1, :cond_ae

    .line 74
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    new-instance v2, Landroid/app/ProgressDialog;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$100(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    invoke-static {v1, v2}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$002(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    .line 75
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    const v3, 0x7f0e009e

    invoke-virtual {v2, v3}, Landroid/app/Fragment;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 77
    :cond_ae
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    goto/16 :goto_5

    .line 51
    nop

    :pswitch_data_ba
    .packed-switch 0x0
        :pswitch_6
        :pswitch_3e
        :pswitch_84
    .end packed-switch
.end method
