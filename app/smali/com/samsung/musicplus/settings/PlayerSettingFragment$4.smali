.class Lcom/samsung/musicplus/settings/PlayerSettingFragment$4;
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
    .line 430
    iput-object p1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$4;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 433
    const-string v0, "MusicSetting"

    const-string v1, "Audio path changed receiver gets Intent ACTION_AUDIO_PATH_CHANGED!"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$4;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    # invokes: Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updateSoundAlive()V
    invoke-static {v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$800(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V

    .line 435
    return-void
.end method
