.class public Lcom/samsung/musicplus/widget/ConvertTouchEventListener;
.super Ljava/lang/Object;
.source "ConvertTouchEventListener.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field private mPressed:Z

.field private mPressedAt:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressed:Z

    .line 14
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressedAt:J

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 14
    .param p1, "v"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v1, 0x1

    const/4 v7, 0x0

    .line 21
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_53

    .line 25
    :cond_e
    const/16 v0, 0x17

    if-eq p2, v0, :cond_16

    const/16 v0, 0x42

    if-ne p2, v0, :cond_57

    .line 26
    :cond_16
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressed:Z

    if-eqz v0, :cond_20

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_53

    .line 27
    :cond_20
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_54

    .line 28
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressed:Z

    if-nez v0, :cond_32

    .line 29
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressed:Z

    .line 30
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressedAt:J

    .line 35
    :cond_32
    :goto_32
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    .line 36
    .local v9, "r":Landroid/graphics/Rect;
    invoke-virtual {p1, v9}, Landroid/view/View;->getFocusedRect(Landroid/graphics/Rect;)V

    .line 37
    iget-wide v0, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressedAt:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    invoke-virtual {v9}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v5

    invoke-virtual {v9}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v6

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v8

    .line 40
    .local v8, "motionEvent":Landroid/view/MotionEvent;
    invoke-virtual {p1, v8}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 48
    .end local v8    # "motionEvent":Landroid/view/MotionEvent;
    .end local v9    # "r":Landroid/graphics/Rect;
    :cond_53
    :goto_53
    return v7

    .line 33
    :cond_54
    iput-boolean v7, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressed:Z

    goto :goto_32

    .line 43
    :cond_57
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressed:Z

    if-eqz v0, :cond_53

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_53

    .line 44
    iput-boolean v7, p0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;->mPressed:Z

    goto :goto_53
.end method
