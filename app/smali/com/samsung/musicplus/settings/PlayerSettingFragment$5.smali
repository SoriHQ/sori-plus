.class Lcom/samsung/musicplus/settings/PlayerSettingFragment$5;
.super Landroid/content/BroadcastReceiver;
.source "PlayerSettingFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/settings/PlayerSettingFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V
    .registers 2

    .prologue
    .line 438
    iput-object p1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$5;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "i"    # Landroid/content/Intent;

    .prologue
    const/4 v3, 0x0

    .line 441
    const-string v2, "genreINFO"

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 442
    .local v0, "genre":I
    const-string v2, "presetINFO"

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 443
    .local v1, "preset":I
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$5;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v2, v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$900(Lcom/samsung/musicplus/settings/PlayerSettingFragment;II)V

    .line 444
    return-void
.end method
