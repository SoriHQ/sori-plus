.class Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment$2;
.super Ljava/lang/Object;
.source "ViewTypeDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment;)V
    .registers 2

    .prologue
    .line 54
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment$2;->this$0:Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 57
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 58
    return-void
.end method
