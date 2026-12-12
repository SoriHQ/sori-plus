.class Lcom/samsung/musicplus/player/PlayerActivity$9;
.super Landroid/content/BroadcastReceiver;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/PlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/PlayerActivity;)V
    .registers 2

    .prologue
    .line 821
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerActivity$9;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v3, 0x0

    .line 824
    const-string v2, "MusicUi"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mEasyModeReceiver - isEasyMode: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p1}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity$9;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v2}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v2

    if-eqz v2, :cond_2e

    .line 828
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity$9;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v2}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->refreshEasyModeView()V

    .line 830
    :cond_2e
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity$9;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v0, v2, Landroid/content/res/Configuration;->orientation:I

    .line 831
    .local v0, "orientation":I
    const/4 v2, 0x2

    if-ne v0, v2, :cond_72

    const/4 v1, 0x4

    .line 833
    .local v1, "visibility":I
    :goto_42
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity$9;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v2}, Lcom/samsung/musicplus/player/PlayerActivity;->access$1000(Lcom/samsung/musicplus/player/PlayerActivity;)Landroid/widget/ImageView;

    move-result-object v2

    if-eqz v2, :cond_5a

    .line 834
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity$9;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v2}, Lcom/samsung/musicplus/player/PlayerActivity;->access$1000(Lcom/samsung/musicplus/player/PlayerActivity;)Landroid/widget/ImageView;

    move-result-object v4

    invoke-static {p1}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_75

    move v2, v1

    :goto_57
    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 836
    :cond_5a
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity$9;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v2}, Lcom/samsung/musicplus/player/PlayerActivity;->access$100(Lcom/samsung/musicplus/player/PlayerActivity;)Landroid/widget/ImageView;

    move-result-object v2

    if-eqz v2, :cond_71

    .line 837
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity$9;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v2}, Lcom/samsung/musicplus/player/PlayerActivity;->access$100(Lcom/samsung/musicplus/player/PlayerActivity;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-static {p1}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_77

    .end local v1    # "visibility":I
    :goto_6e
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 839
    :cond_71
    return-void

    .line 831
    :cond_72
    const/16 v1, 0x8

    goto :goto_42

    .restart local v1    # "visibility":I
    :cond_75
    move v2, v3

    .line 834
    goto :goto_57

    :cond_77
    move v1, v3

    .line 837
    goto :goto_6e
.end method
