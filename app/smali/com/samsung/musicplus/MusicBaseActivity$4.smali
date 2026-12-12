.class Lcom/samsung/musicplus/MusicBaseActivity$4;
.super Landroid/content/BroadcastReceiver;
.source "MusicBaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/MusicBaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/MusicBaseActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/MusicBaseActivity;)V
    .registers 2

    .prologue
    .line 448
    iput-object p1, p0, Lcom/samsung/musicplus/MusicBaseActivity$4;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 452
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity$4;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/MusicBaseActivity;->onReceiveMediaState(Landroid/content/Intent;)V

    .line 453
    return-void
.end method
