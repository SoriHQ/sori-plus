.class Lcom/samsung/musicplus/dialog/LowBatteryPopup$3;
.super Ljava/lang/Object;
.source "LowBatteryPopup.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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
    .line 77
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/LowBatteryPopup$3;->this$0:Lcom/samsung/musicplus/dialog/LowBatteryPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3
    .param p1, "arg0"    # Landroid/content/DialogInterface;

    .prologue
    .line 80
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/LowBatteryPopup$3;->this$0:Lcom/samsung/musicplus/dialog/LowBatteryPopup;

    invoke-static {v0}, Lcom/samsung/musicplus/dialog/LowBatteryPopup;->access$100(Lcom/samsung/musicplus/dialog/LowBatteryPopup;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 81
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->killMusicProcess()V

    .line 82
    return-void
.end method
