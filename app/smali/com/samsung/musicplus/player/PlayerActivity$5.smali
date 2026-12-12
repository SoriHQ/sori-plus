.class Lcom/samsung/musicplus/player/PlayerActivity$5;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/PlayerActivity;->initializeViews()V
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
    .line 554
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerActivity$5;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 4
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 561
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity$5;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v0

    const v1, 0x7f0e0093

    invoke-virtual {v0, p1, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->showBubbleTipPopup(Landroid/view/View;I)V

    .line 562
    const/4 v0, 0x1

    return v0
.end method
