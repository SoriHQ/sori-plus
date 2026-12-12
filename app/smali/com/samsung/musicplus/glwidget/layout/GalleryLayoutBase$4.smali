.class Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "GalleryLayoutBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)V
    .registers 2

    .prologue
    .line 1240
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 1243
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$700(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->OnDown()V

    .line 1244
    const/4 v0, 0x1

    return v0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 7
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "velocityX"    # F
    .param p4, "velocityY"    # F

    .prologue
    .line 1259
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$700(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    move-result-object v0

    float-to-int v1, p3

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->OnFling(I)V

    .line 1260
    const/4 v0, 0x1

    return v0
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 8
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "distanceX"    # F
    .param p4, "distanceY"    # F

    .prologue
    const/4 v2, 0x1

    .line 1249
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$800(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 1250
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-static {v0, v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$802(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;Z)Z

    .line 1251
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->fireOnAnimationStarted()V

    .line 1253
    :cond_15
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$700(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    move-result-object v0

    float-to-int v1, p3

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->OnScroll(I)V

    .line 1254
    return v2
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .registers 5
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 1265
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 1266
    .local v0, "x":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 1273
    .local v1, "y":F
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-virtual {v2, v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->onSingleTap(FF)Z

    move-result v2

    if-nez v2, :cond_16

    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_18

    :cond_16
    const/4 v2, 0x1

    :goto_17
    return v2

    :cond_18
    const/4 v2, 0x0

    goto :goto_17
.end method
