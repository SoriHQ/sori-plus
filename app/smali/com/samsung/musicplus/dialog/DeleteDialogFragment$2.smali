.class Lcom/samsung/musicplus/dialog/DeleteDialogFragment$2;
.super Ljava/lang/Object;
.source "DeleteDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/dialog/DeleteDialogFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/dialog/DeleteDialogFragment;)V
    .registers 2

    .prologue
    .line 107
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment$2;->this$0:Lcom/samsung/musicplus/dialog/DeleteDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "id"    # I

    .prologue
    .line 110
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 111
    return-void
.end method
