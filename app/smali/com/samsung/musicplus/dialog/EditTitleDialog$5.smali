.class Lcom/samsung/musicplus/dialog/EditTitleDialog$5;
.super Ljava/lang/Object;
.source "EditTitleDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/dialog/EditTitleDialog;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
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
    .line 306
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$5;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 309
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$5;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-virtual {v1}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 311
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$5;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$300(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 312
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$5;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-virtual {v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->onCancelled()V

    .line 313
    return-void
.end method
