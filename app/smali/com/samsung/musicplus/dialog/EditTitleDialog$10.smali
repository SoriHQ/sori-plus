.class Lcom/samsung/musicplus/dialog/EditTitleDialog$10;
.super Landroid/os/Handler;
.source "EditTitleDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/dialog/EditTitleDialog;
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
    .line 669
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 672
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$1300(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 673
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$1400(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    .line 674
    return-void
.end method
