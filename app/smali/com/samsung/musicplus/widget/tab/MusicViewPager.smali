.class public Lcom/samsung/musicplus/widget/tab/MusicViewPager;
.super Landroid/support/v4/view/ViewPager;
.source "MusicViewPager.java"


# instance fields
.field private mSwipeable:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 16
    invoke-direct {p0, p1}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;)V

    .line 13
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/tab/MusicViewPager;->mSwipeable:Z

    .line 17
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attr"    # Landroid/util/AttributeSet;

    .prologue
    .line 20
    invoke-direct {p0, p1, p2}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 13
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/tab/MusicViewPager;->mSwipeable:Z

    .line 21
    return-void
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 25
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/tab/MusicViewPager;->mSwipeable:Z

    if-eqz v0, :cond_4

    .line 28
    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 33
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/tab/MusicViewPager;->mSwipeable:Z

    if-eqz v0, :cond_4

    .line 36
    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method public setSwipeable(Z)V
    .registers 2
    .param p1, "swipeable"    # Z

    .prologue
    .line 40
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/tab/MusicViewPager;->mSwipeable:Z

    .line 41
    return-void
.end method
