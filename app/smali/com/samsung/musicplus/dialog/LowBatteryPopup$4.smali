.class Lcom/samsung/musicplus/dialog/LowBatteryPopup$4;
.super Ljava/lang/Object;
.source "LowBatteryPopup.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/dialog/LowBatteryPopup;->showLowBatteryMsg(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/dialog/LowBatteryPopup;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/dialog/LowBatteryPopup;)V
    .registers 2

    .prologue
    .line 87
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/LowBatteryPopup$4;->this$0:Lcom/samsung/musicplus/dialog/LowBatteryPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "id"    # I

    .prologue
    .line 90
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/LowBatteryPopup$4;->this$0:Lcom/samsung/musicplus/dialog/LowBatteryPopup;

    invoke-static {v0}, Lcom/samsung/musicplus/dialog/LowBatteryPopup;->access$100(Lcom/samsung/musicplus/dialog/LowBatteryPopup;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 91
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->killMusicProcess()V

    .line 92
    return-void
.end method
