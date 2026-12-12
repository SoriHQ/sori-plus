.class Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;
.super Ljava/lang/Object;
.source "FlatLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/layout/FlatLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Config"
.end annotation


# instance fields
.field private aAlbumSpacing:I

.field private mAlbumSize:I

.field private mBackgroundColor:I

.field private mClickAnimation:I

.field private mMaxTiltedAngle:I

.field private mScrollingFriction:F

.field private mShadowBitmap:I

.field private mTextLayout:I

.field private mTiltedK:F

.field private mTiltedReturnAnimation:I


# direct methods
.method public constructor <init>(Landroid/content/res/TypedArray;)V
    .registers 5
    .param p1, "a"    # Landroid/content/res/TypedArray;

    .prologue
    const/4 v2, -0x1

    .line 918
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 920
    const/4 v0, 0x0

    const/16 v1, 0xfa

    :try_start_7
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mAlbumSize:I

    .line 921
    const/4 v0, 0x1

    const/16 v1, 0x14

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->aAlbumSpacing:I

    .line 923
    const/4 v0, 0x2

    const/high16 v1, -0x1000000

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mBackgroundColor:I

    .line 925
    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mMaxTiltedAngle:I

    .line 926
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mMaxTiltedAngle:I

    if-ltz v0, :cond_31

    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mMaxTiltedAngle:I

    const/16 v1, 0x5a

    if-le v0, v1, :cond_3e

    .line 927
    :cond_31
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Max titled angle should be less then 90 degrees"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_39
    .catchall {:try_start_7 .. :try_end_39} :catchall_39

    .line 949
    :catchall_39
    move-exception v0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw v0

    .line 929
    :cond_3e
    const/4 v0, 0x3

    const/4 v1, -0x1

    :try_start_40
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mTextLayout:I

    .line 930
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mTextLayout:I

    if-ne v0, v2, :cond_52

    .line 931
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Text layout is mandatory for GLGalleryView"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 933
    :cond_52
    const/16 v0, 0x8

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mClickAnimation:I

    .line 935
    const/16 v0, 0x9

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mTiltedReturnAnimation:I

    .line 937
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mTiltedReturnAnimation:I

    if-ne v0, v2, :cond_70

    .line 938
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "tiltedReturnAnimation is mandatory for GLGalleryView"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 941
    :cond_70
    const/4 v0, 0x7

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mTiltedK:F

    .line 943
    const/4 v0, 0x4

    invoke-static {}, Landroid/view/ViewConfiguration;->getScrollFriction()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mScrollingFriction:F

    .line 946
    const/4 v0, 0x5

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mShadowBitmap:I
    :try_end_8c
    .catchall {:try_start_40 .. :try_end_8c} :catchall_39

    .line 949
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 951
    return-void
.end method


# virtual methods
.method public getAlbumSize()I
    .registers 2

    .prologue
    .line 879
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mAlbumSize:I

    return v0
.end method

.method public getAlbumSpacing()I
    .registers 2

    .prologue
    .line 887
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->aAlbumSpacing:I

    return v0
.end method

.method public getBackgroundColor()I
    .registers 2

    .prologue
    .line 891
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mBackgroundColor:I

    return v0
.end method

.method public getClickAnimation()I
    .registers 2

    .prologue
    .line 899
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mClickAnimation:I

    return v0
.end method

.method public getMaxTiltedAngle()I
    .registers 2

    .prologue
    .line 883
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mMaxTiltedAngle:I

    return v0
.end method

.method public getScrollingFriction()F
    .registers 2

    .prologue
    .line 911
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mScrollingFriction:F

    return v0
.end method

.method public getShadowBitmap()I
    .registers 2

    .prologue
    .line 915
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mShadowBitmap:I

    return v0
.end method

.method public getTextLayout()I
    .registers 2

    .prologue
    .line 895
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mTextLayout:I

    return v0
.end method

.method public getTiltedK()F
    .registers 2

    .prologue
    .line 907
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mTiltedK:F

    return v0
.end method

.method public getTiltedReturnAnimation()I
    .registers 2

    .prologue
    .line 903
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->mTiltedReturnAnimation:I

    return v0
.end method
