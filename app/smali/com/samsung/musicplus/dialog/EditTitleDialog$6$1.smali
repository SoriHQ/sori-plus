.class Lcom/samsung/musicplus/dialog/EditTitleDialog$6$1;
.super Ljava/lang/Object;
.source "EditTitleDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/dialog/EditTitleDialog$6;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/dialog/EditTitleDialog$6;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/dialog/EditTitleDialog$6;)V
    .registers 2

    .prologue
    .line 284
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$6$1;->this$1:Lcom/samsung/musicplus/dialog/EditTitleDialog$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "id"    # I

    .prologue
    .line 288
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 289
    return-void
.end method
