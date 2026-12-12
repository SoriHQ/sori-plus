.class Lcom/samsung/musicplus/dialog/DrmPopupFragment$1;
.super Ljava/lang/Object;
.source "DrmPopupFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/dialog/DrmPopupFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/dialog/DrmPopupFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/dialog/DrmPopupFragment;)V
    .registers 2

    .prologue
    .line 171
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment$1;->this$0:Lcom/samsung/musicplus/dialog/DrmPopupFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 174
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment$1;->this$0:Lcom/samsung/musicplus/dialog/DrmPopupFragment;

    iget-object v1, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment$1;->this$0:Lcom/samsung/musicplus/dialog/DrmPopupFragment;

    invoke-virtual {v1}, Landroid/app/Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "url"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->access$000(Lcom/samsung/musicplus/dialog/DrmPopupFragment;Ljava/lang/String;)V

    .line 175
    return-void
.end method
