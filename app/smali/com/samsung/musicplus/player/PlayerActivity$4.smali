.class Lcom/samsung/musicplus/player/PlayerActivity$4;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    .line 541
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerActivity$4;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 545
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity$4;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/player/PlayerActivity;->access$400(Lcom/samsung/musicplus/player/PlayerActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 551
    :goto_8
    return-void

    .line 550
    :cond_9
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity$4;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v0, p1}, Lcom/samsung/musicplus/player/PlayerActivity;->access$200(Lcom/samsung/musicplus/player/PlayerActivity;Landroid/view/View;)V

    goto :goto_8
.end method
