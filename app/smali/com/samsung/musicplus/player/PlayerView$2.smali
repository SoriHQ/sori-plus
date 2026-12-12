.class Lcom/samsung/musicplus/player/PlayerView$2;
.super Ljava/lang/Object;
.source "PlayerView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/PlayerView;->onCreateView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/PlayerView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/PlayerView;)V
    .registers 2

    .prologue
    .line 242
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerView$2;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4
    .param p1, "view"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 246
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView$2;->this$0:Lcom/samsung/musicplus/player/PlayerView;

    invoke-static {v0, p1, p2}, Lcom/samsung/musicplus/player/PlayerView;->access$600(Lcom/samsung/musicplus/player/PlayerView;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
