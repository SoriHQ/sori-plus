.class Lcom/samsung/musicplus/player/PlayerActivity$3;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/PlayerActivity;->showOptionsMenu(Landroid/view/View;)V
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
    .line 505
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerActivity$3;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/widget/PopupMenu;)V
    .registers 4
    .param p1, "menu"    # Landroid/widget/PopupMenu;

    .prologue
    .line 509
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity$3;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/samsung/musicplus/player/PlayerActivity;->access$302(Lcom/samsung/musicplus/player/PlayerActivity;Z)Z

    .line 510
    return-void
.end method
