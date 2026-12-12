.class Lcom/samsung/musicplus/dialog/EditTitleDialog$9;
.super Landroid/content/BroadcastReceiver;
.source "EditTitleDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/dialog/EditTitleDialog;->setKeyboardBroadcastReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V
    .registers 2

    .prologue
    .line 482
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$9;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 485
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$9;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$1102(Lcom/samsung/musicplus/dialog/EditTitleDialog;J)J

    .line 486
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$9;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    const-string v1, "AxT9IME.isVisibleWindow"

    const/4 v2, 0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$1202(Lcom/samsung/musicplus/dialog/EditTitleDialog;Z)Z

    .line 487
    return-void
.end method
