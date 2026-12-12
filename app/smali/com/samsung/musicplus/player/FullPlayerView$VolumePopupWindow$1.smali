.class Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow$1;
.super Ljava/lang/Object;
.source "FullPlayerView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->initNormal(III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;)V
    .registers 2

    .prologue
    .line 2432
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow$1;->this$1:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 2436
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.action.DISPLAY_AUDIO_EFFECT_CONTROL_PANEL"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2437
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "android.media.extra.AUDIO_SESSION"

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getAudioSessionId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2438
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow$1;->this$1:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    iget-object v1, v1, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v1, v1, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 2439
    return-void
.end method
