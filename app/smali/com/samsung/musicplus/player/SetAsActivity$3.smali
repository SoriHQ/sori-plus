.class Lcom/samsung/musicplus/player/SetAsActivity$3;
.super Ljava/lang/Object;
.source "SetAsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/SetAsActivity;->showChooseSimCardDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/SetAsActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/SetAsActivity;)V
    .registers 2

    .prologue
    .line 413
    iput-object p1, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7
    .param p1, "optionPopupDialogId"    # Landroid/content/DialogInterface;
    .param p2, "position"    # I

    .prologue
    .line 417
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "showChooseSimCardDialog position="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    if-nez p2, :cond_97

    .line 420
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;
    invoke-static {v2}, Lcom/samsung/musicplus/player/SetAsActivity;->access$100(Lcom/samsung/musicplus/player/SetAsActivity;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sori/shim/S;->RingtoneManager_setActualDefaultRingtoneUri(Landroid/content/Context;ILandroid/net/Uri;)V

    .line 427
    :goto_26
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/SetAsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "DEBUG_RINGTONE"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MusicPlayer : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;
    invoke-static {v3}, Lcom/samsung/musicplus/player/SetAsActivity;->access$100(Lcom/samsung/musicplus/player/SetAsActivity;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sori/shim/S;->System_putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 430
    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;
    invoke-static {}, Lcom/samsung/musicplus/player/SetAsActivity;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDualModeRingtone() - PhoneRingtone - mUri: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;
    invoke-static {v2}, Lcom/samsung/musicplus/player/SetAsActivity;->access$100(Lcom/samsung/musicplus/player/SetAsActivity;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mOffset: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->mOffset:I
    invoke-static {v2}, Lcom/samsung/musicplus/player/SetAsActivity;->access$300(Lcom/samsung/musicplus/player/SetAsActivity;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    iget-object v1, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    const v2, 0x7f0e00a1

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/player/SetAsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 435
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/SetAsActivity;->finish()V

    .line 436
    return-void

    .line 423
    :cond_97
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    const/16 v1, 0x8

    iget-object v2, p0, Lcom/samsung/musicplus/player/SetAsActivity$3;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    # getter for: Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;
    invoke-static {v2}, Lcom/samsung/musicplus/player/SetAsActivity;->access$100(Lcom/samsung/musicplus/player/SetAsActivity;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sori/shim/S;->RingtoneManager_setActualDefaultRingtoneUri(Landroid/content/Context;ILandroid/net/Uri;)V

    goto :goto_26
.end method
