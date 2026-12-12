.class Lcom/samsung/musicplus/dialog/EditTitleDialog$8;
.super Ljava/lang/Object;
.source "EditTitleDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/dialog/EditTitleDialog;->onResume()V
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
    .line 438
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$8;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 441
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$8;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-virtual {v2}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 442
    .local v0, "a":Landroid/app/Activity;
    if-eqz v0, :cond_1b

    .line 443
    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 445
    .local v1, "keyboard":Landroid/view/inputmethod/InputMethodManager;
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$8;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    # getter for: Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;
    invoke-static {v2}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$300(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/EditText;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 449
    .end local v1    # "keyboard":Landroid/view/inputmethod/InputMethodManager;
    :goto_1a
    return-void

    .line 447
    :cond_1b
    # getter for: Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;
    invoke-static {}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$600()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onResume() activity is null"

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1a
.end method
