.class Lcom/samsung/musicplus/dialog/EditTitleDialog$7;
.super Ljava/lang/Object;
.source "EditTitleDialog.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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
    .line 317
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$7;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 8
    .param p1, "v"    # Landroid/widget/TextView;
    .param p2, "actionId"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v1, 0x0

    .line 321
    const/4 v2, 0x6

    if-ne p2, v2, :cond_20

    .line 324
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$7;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-virtual {v2}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    const-string v3, "input_method"

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 326
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$7;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v2}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$300(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/EditText;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 327
    const/4 v1, 0x1

    .line 329
    .end local v0    # "imm":Landroid/view/inputmethod/InputMethodManager;
    :cond_20
    return v1
.end method
