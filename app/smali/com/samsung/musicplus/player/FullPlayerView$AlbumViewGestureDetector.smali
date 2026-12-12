.class Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "FullPlayerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/FullPlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlbumViewGestureDetector"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/FullPlayerView;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;)V
    .registers 2

    .prologue
    .line 469
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;Lcom/samsung/musicplus/player/FullPlayerView$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p2, "x1"    # Lcom/samsung/musicplus/player/FullPlayerView$1;

    .prologue
    .line 469
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 6
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "distanceX"    # F
    .param p4, "distanceY"    # F

    .prologue
    .line 472
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v0, p1, p2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1100(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/view/MotionEvent;Landroid/view/MotionEvent;)V

    .line 473
    const/4 v0, 0x1

    return v0
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 478
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->toggleLyricView()Z

    .line 479
    const/4 v0, 0x1

    return v0
.end method
