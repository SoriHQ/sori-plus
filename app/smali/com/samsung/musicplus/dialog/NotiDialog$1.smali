.class Lcom/samsung/musicplus/dialog/NotiDialog$1;
.super Ljava/lang/Object;
.source "NotiDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/dialog/NotiDialog;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/dialog/NotiDialog;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/dialog/NotiDialog;)V
    .registers 2

    .prologue
    .line 39
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/NotiDialog$1;->this$0:Lcom/samsung/musicplus/dialog/NotiDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3
    .param p1, "arg0"    # Landroid/content/DialogInterface;
    .param p2, "arg1"    # I

    .prologue
    .line 43
    return-void
.end method
