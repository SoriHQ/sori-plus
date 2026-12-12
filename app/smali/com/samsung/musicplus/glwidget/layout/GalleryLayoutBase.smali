.class public abstract Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;
.super Ljava/lang/Object;
.source "GalleryLayoutBase.java"

# interfaces
.implements Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;,
        Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;,
        Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;
    }
.end annotation


# static fields
.field protected static final DEBUG:Z = true

.field protected static final DEBUG_SCROLL:Z = true

.field public static final OrtographicConverter:Lcom/samsung/musicplus/glwidget/utils/CoordConverter;


# instance fields
.field protected LOG_TAG:Ljava/lang/String;

.field protected volatile mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

.field protected volatile mAligned:Z

.field private mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

.field private mAnimationStarted:Z

.field private mFramesCount:I

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mGestureListener:Landroid/view/GestureDetector$OnGestureListener;

.field private mGettingDataTime:I

.field protected mHeight:I

.field private mNeedReallign:Z

.field protected mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

.field private volatile mPerformanceTestInProgress:Z

.field private mPerformanceTestLock:Ljava/lang/Object;

.field private mRenderTime:I

.field private mRenderer:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;

.field private mSelectedAdapterIndex:I

.field private mSelectedViewIndex:I

.field private mStopped:Z

.field protected mSurfaceRecreated:Z

.field private mToLeftPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

.field private mToRightPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

.field protected mTouched:Z

.field private mUsedModelsCount:I

.field private mUsedModelsCountInited:Z

.field protected mWidth:I

.field protected mWrapAdapter:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 130
    new-instance v0, Lcom/samsung/musicplus/glwidget/utils/CoordConverter$OrtographicConverter;

    invoke-direct {v0}, Lcom/samsung/musicplus/glwidget/utils/CoordConverter$OrtographicConverter;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->OrtographicConverter:Lcom/samsung/musicplus/glwidget/utils/CoordConverter;

    return-void
.end method

.method public constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)V
    .registers 5
    .param p1, "parent"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    .prologue
    const/4 v1, 0x0

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-class v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    .line 112
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestLock:Ljava/lang/Object;

    .line 114
    iput-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    .line 116
    iput-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationStarted:Z

    .line 124
    new-instance v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;-><init>(I)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToLeftPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    .line 126
    new-instance v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;-><init>(I)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToRightPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    .line 1240
    new-instance v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$4;-><init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mGestureListener:Landroid/view/GestureDetector$OnGestureListener;

    .line 133
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    .line 134
    new-instance v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;-><init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$1;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mRenderer:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;

    .line 136
    new-instance v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;-><init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    .line 138
    new-instance v0, Landroid/view/GestureDetector;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mGestureListener:Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mGestureDetector:Landroid/view/GestureDetector;

    .line 139
    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doPerformanceTest()V

    return-void
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    .prologue
    .line 27
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestInProgress:Z

    return v0
.end method

.method static synthetic access$314(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;J)I
    .registers 5
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;
    .param p1, "x1"    # J

    .prologue
    .line 27
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mRenderTime:I

    int-to-long v0, v0

    add-long/2addr v0, p1

    long-to-int v0, v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mRenderTime:I

    return v0
.end method

.method static synthetic access$408(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)I
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    .prologue
    .line 27
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mFramesCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mFramesCount:I

    return v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Ljava/lang/Object;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    .prologue
    .line 27
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;II)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 27
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->checkReallignView(II)V

    return-void
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    .prologue
    .line 27
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    return-object v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    .prologue
    .line 27
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationStarted:Z

    return v0
.end method

.method static synthetic access$802(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;
    .param p1, "x1"    # Z

    .prologue
    .line 27
    iput-boolean p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationStarted:Z

    return p1
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    .prologue
    .line 27
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mStopped:Z

    return v0
.end method

.method private checkFixOutCoord([FII)V
    .registers 8
    .param p1, "outCoord"    # [F
    .param p2, "idx"    # I
    .param p3, "max"    # I

    .prologue
    const/4 v3, 0x0

    .line 545
    aget v0, p1, p2

    cmpg-float v0, v0, v3

    if-gez v0, :cond_36

    .line 546
    aget v0, p1, p2

    const/high16 v1, -0x40800000    # -1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_33

    .line 548
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "wrong outCoord["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, p1, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    :cond_33
    aput v3, p1, p2

    .line 558
    :cond_35
    :goto_35
    return-void

    .line 551
    :cond_36
    aget v0, p1, p2

    int-to-float v1, p3

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_35

    .line 552
    aget v0, p1, p2

    int-to-float v1, p3

    cmpl-float v0, v0, v1

    if-lez v0, :cond_72

    .line 554
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "wrong outCoord["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, p1, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " max: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    :cond_72
    add-int/lit8 v0, p3, -0x1

    int-to-float v0, v0

    aput v0, p1, p2

    goto :goto_35
.end method

.method private checkReallignView(II)V
    .registers 7
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 217
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->checkUIThread()V

    .line 218
    iput p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    .line 219
    iput p2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    .line 220
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_1b

    if-eqz p1, :cond_1b

    if-nez p2, :cond_6c

    .line 222
    :cond_1b
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkReallignView skipped mAdapter: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " width: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " height: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_6b

    .line 226
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mAdapter.getCount(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    :cond_6b
    :goto_6b
    return-void

    .line 230
    :cond_6c
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mStopped:Z

    if-eqz v0, :cond_79

    .line 231
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "checkReallignView during pause"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    iput-boolean v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mNeedReallign:Z

    .line 236
    :cond_79
    iput-boolean v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mUsedModelsCountInited:Z

    .line 237
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->realignView()V

    .line 238
    iput-boolean v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSurfaceRecreated:Z

    .line 239
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->updateViewData()V

    .line 240
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->applyScroll(F)Z

    .line 241
    iput-boolean v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    .line 242
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->requestRender()V

    goto :goto_6b
.end method

.method private checkUpdateSelected(FFF)Z
    .registers 8
    .param p1, "dx"    # F
    .param p2, "maxDx"    # F
    .param p3, "origDx"    # F

    .prologue
    const/4 v3, 0x0

    .line 1107
    const/4 v1, 0x0

    .line 1108
    .local v1, "failed":Z
    cmpl-float v2, p1, v3

    if-lez v2, :cond_32

    const/4 v0, 0x1

    .line 1111
    .local v0, "dir":I
    :goto_7
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->updateSelected(I)I

    move-result v2

    if-eq v2, v0, :cond_26

    cmpl-float v2, p1, v3

    if-eqz v2, :cond_26

    .line 1116
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v3, "unable to change selection during scroll, check limitScroll method"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1117
    invoke-direct {p0, p2, p3}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->debugScrollState(FF)V

    .line 1118
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    .line 1119
    iget v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    invoke-direct {p0, v2, v3}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->checkReallignView(II)V

    .line 1120
    const/4 v1, 0x1

    .line 1122
    :cond_26
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->isFlinging()Z

    move-result v2

    if-nez v2, :cond_31

    .line 1123
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->fireOnSelectionChange()V

    .line 1125
    :cond_31
    return v1

    .line 1108
    .end local v0    # "dir":I
    :cond_32
    const/4 v0, -0x1

    goto :goto_7
.end method

.method private debugScrollState(FF)V
    .registers 6
    .param p1, "maxDx"    # F
    .param p2, "origDx"    # F

    .prologue
    .line 1137
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getDebugState()Ljava/lang/String;

    move-result-object v0

    .line 1138
    .local v0, "state":Ljava/lang/String;
    if-eqz v0, :cond_f

    .line 1139
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getDebugState()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1144
    :cond_f
    return-void
.end method

.method private doPerformanceTest()V
    .registers 19

    .prologue
    .line 811
    const-wide/16 v13, 0xbb8

    invoke-static {v13, v14}, Landroid/os/SystemClock;->sleep(J)V

    .line 812
    const/16 v11, 0x7530

    .line 813
    .local v11, "testTime":I
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 814
    .local v8, "startTime":J
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mRenderTime:I

    .line 815
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mFramesCount:I

    .line 816
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mGettingDataTime:I

    .line 817
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestInProgress:Z

    .line 819
    move-object/from16 v0, p0

    iget v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    mul-int/lit8 v12, v13, 0x2

    .line 820
    .local v12, "testWidth":I
    const/4 v10, 0x2

    .line 821
    .local v10, "testSpeed":I
    const-wide/16 v4, 0x0

    .line 822
    .local v4, "scrollTime":J
    :cond_28
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    sub-long/2addr v13, v8

    int-to-long v15, v11

    cmp-long v13, v13, v15

    if-gez v13, :cond_a2

    .line 826
    const/4 v2, 0x0

    .line 827
    .local v2, "limited":Z
    const/4 v1, 0x0

    .line 828
    .local v1, "i":I
    :goto_34
    if-ge v1, v12, :cond_6b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    sub-long/2addr v13, v8

    int-to-long v15, v11

    cmp-long v13, v13, v15

    if-gez v13, :cond_6b

    if-nez v2, :cond_6b

    .line 829
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestLock:Ljava/lang/Object;

    monitor-enter v14

    .line 830
    :try_start_47
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    .line 831
    .local v6, "start":J
    neg-int v13, v10

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->handleScroll(I)Z

    move-result v2

    .line 832
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J
    :try_end_55
    .catchall {:try_start_47 .. :try_end_55} :catchall_68

    move-result-wide v15

    sub-long/2addr v15, v6

    add-long/2addr v4, v15

    .line 834
    :try_start_58
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestInProgress:Z

    if-eqz v13, :cond_65

    .line 835
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestLock:Ljava/lang/Object;

    invoke-virtual {v13}, Ljava/lang/Object;->wait()V
    :try_end_65
    .catch Ljava/lang/InterruptedException; {:try_start_58 .. :try_end_65} :catch_154
    .catchall {:try_start_58 .. :try_end_65} :catchall_68

    .line 840
    :cond_65
    :goto_65
    :try_start_65
    monitor-exit v14

    .line 828
    add-int/2addr v1, v10

    goto :goto_34

    .line 840
    .end local v6    # "start":J
    :catchall_68
    move-exception v13

    monitor-exit v14
    :try_end_6a
    .catchall {:try_start_65 .. :try_end_6a} :catchall_68

    throw v13

    .line 845
    :cond_6b
    const/4 v2, 0x0

    .line 846
    const/4 v1, 0x0

    .line 847
    :goto_6d
    if-ge v1, v12, :cond_28

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    sub-long/2addr v13, v8

    int-to-long v15, v11

    cmp-long v13, v13, v15

    if-gez v13, :cond_28

    if-nez v2, :cond_28

    .line 848
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestLock:Ljava/lang/Object;

    monitor-enter v14

    .line 849
    :try_start_80
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    .line 850
    .restart local v6    # "start":J
    move-object/from16 v0, p0

    invoke-virtual {v0, v10}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->handleScroll(I)Z

    .line 851
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J
    :try_end_8c
    .catchall {:try_start_80 .. :try_end_8c} :catchall_9f

    move-result-wide v15

    sub-long/2addr v15, v6

    add-long/2addr v4, v15

    .line 853
    :try_start_8f
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestInProgress:Z

    if-eqz v13, :cond_9c

    .line 854
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestLock:Ljava/lang/Object;

    invoke-virtual {v13}, Ljava/lang/Object;->wait()V
    :try_end_9c
    .catch Ljava/lang/InterruptedException; {:try_start_8f .. :try_end_9c} :catch_151
    .catchall {:try_start_8f .. :try_end_9c} :catchall_9f

    .line 859
    :cond_9c
    :goto_9c
    :try_start_9c
    monitor-exit v14

    .line 847
    add-int/2addr v1, v10

    goto :goto_6d

    .line 859
    .end local v6    # "start":J
    :catchall_9f
    move-exception v13

    monitor-exit v14
    :try_end_a1
    .catchall {:try_start_9c .. :try_end_a1} :catchall_9f

    throw v13

    .line 862
    .end local v1    # "i":I
    .end local v2    # "limited":Z
    :cond_a2
    long-to-double v13, v4

    const-wide v15, 0x412e848000000000L    # 1000000.0

    div-double/2addr v13, v15

    double-to-long v4, v13

    .line 863
    const-string v13, "Render time per frame: %.2f(ms)%nScroll time per frame: %.4f(ms)%nFrames: %d%nTest time: %d(ms)%nRender: %d(ms)%nAdapter: %d(ms)%nScroll time: %d"

    const/4 v14, 0x7

    new-array v14, v14, [Ljava/lang/Object;

    const/4 v15, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mRenderTime:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mFramesCount:I

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    div-float v16, v16, v17

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x1

    long-to-float v0, v4

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mFramesCount:I

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    div-float v16, v16, v17

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x2

    move-object/from16 v0, p0

    iget v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mFramesCount:I

    move/from16 v16, v0

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x3

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x4

    move-object/from16 v0, p0

    iget v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mRenderTime:I

    move/from16 v16, v0

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x5

    move-object/from16 v0, p0

    iget v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mGettingDataTime:I

    move/from16 v16, v0

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    aput-object v16, v14, v15

    invoke-static {v13, v14}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 867
    .local v3, "res":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "performanceTest Finished - "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 868
    const-wide/16 v13, 0x3e8

    invoke-static {v13, v14}, Landroid/os/SystemClock;->sleep(J)V

    .line 869
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestInProgress:Z

    .line 870
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    new-instance v14, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;

    move-object/from16 v0, p0

    invoke-direct {v14, v0, v3}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;-><init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;Ljava/lang/String;)V

    invoke-virtual {v13, v14}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->post(Ljava/lang/Runnable;)Z

    .line 885
    return-void

    .line 856
    .end local v3    # "res":Ljava/lang/String;
    .restart local v1    # "i":I
    .restart local v2    # "limited":Z
    .restart local v6    # "start":J
    :catch_151
    move-exception v13

    goto/16 :goto_9c

    .line 837
    :catch_154
    move-exception v13

    goto/16 :goto_65
.end method

.method private doPositionSelectedView(F)Z
    .registers 5
    .param p1, "dx"    # F

    .prologue
    .line 1176
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "positionSelectedView dx: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1178
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->positionSelectedView(F)Z

    move-result v0

    return v0
.end method

.method private doPositionView(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;F)Z
    .registers 9
    .param p1, "inf"    # Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;
    .param p2, "dx"    # F

    .prologue
    .line 1155
    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mDir:I

    if-lez v0, :cond_c

    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mIndex:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v1

    if-ge v0, v1, :cond_14

    :cond_c
    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mDir:I

    if-gez v0, :cond_16

    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPosition:I

    if-gez v0, :cond_16

    .line 1156
    :cond_14
    const/4 v0, 0x0

    .line 1171
    :goto_15
    return v0

    .line 1157
    :cond_16
    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mIndex:I

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(I)I

    move-result v4

    .line 1159
    .local v4, "relIndex":I
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "positionView "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " relIndex: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1161
    iget v1, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mDir:I

    iget v2, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPosition:I

    iget v3, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPrevIndex:I

    move-object v0, p0

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->positionView(IIIIF)V

    .line 1163
    iput v4, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPrevIndex:I

    .line 1164
    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mDir:I

    if-lez v0, :cond_5d

    .line 1165
    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPosition:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPosition:I

    .line 1166
    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mIndex:I

    .line 1171
    :goto_5b
    const/4 v0, 0x1

    goto :goto_15

    .line 1168
    :cond_5d
    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPosition:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPosition:I

    .line 1169
    iget v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mIndex:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mIndex:I

    goto :goto_5b
.end method

.method private doUpdateItemData(II)V
    .registers 9
    .param p1, "viewIdx"    # I
    .param p2, "adapterIdx"    # I

    .prologue
    .line 591
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 592
    .local v0, "startTime":J
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->updateItemData(II)V

    .line 593
    iget-boolean v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mPerformanceTestInProgress:Z

    if-eqz v2, :cond_17

    .line 594
    iget v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mGettingDataTime:I

    int-to-long v2, v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    add-long/2addr v2, v4

    long-to-int v2, v2

    iput v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mGettingDataTime:I

    .line 596
    :cond_17
    return-void
.end method

.method private isVisiblePosition(I)Z
    .registers 3
    .param p1, "adaptedIndex"    # I

    .prologue
    .line 644
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_10

    if-ltz p1, :cond_10

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method private updateSelectedAdapterDx(I)V
    .registers 4
    .param p1, "di"    # I

    .prologue
    .line 198
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    .line 199
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWrapAdapter:Z

    if-eqz v0, :cond_37

    .line 200
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_27

    .line 201
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v1

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    .line 211
    :cond_27
    :goto_27
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedViewIndex:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v1

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedViewIndex:I

    .line 213
    return-void

    .line 205
    :cond_37
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    if-gez v0, :cond_3f

    .line 206
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    goto :goto_27

    .line 207
    :cond_3f
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_27

    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v1

    if-lt v0, v1, :cond_27

    .line 208
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    goto :goto_27
.end method

.method private updateViewData(I)V
    .registers 11
    .param p1, "di"    # I

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 605
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v7, :cond_16

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v7}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v7

    if-eqz v7, :cond_16

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getModelsCount()I

    move-result v7

    if-eqz v7, :cond_16

    if-nez p1, :cond_17

    .line 629
    :cond_16
    :goto_16
    return-void

    .line 609
    :cond_17
    if-lez p1, :cond_37

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v7

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedModelPosition()I

    move-result v8

    sub-int/2addr v7, v8

    if-le p1, v7, :cond_37

    move v1, v6

    .line 610
    .local v1, "full":Z
    :goto_25
    if-nez v1, :cond_30

    if-gez p1, :cond_39

    neg-int v7, p1

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedModelPosition()I

    move-result v8

    if-le v7, v8, :cond_39

    :cond_30
    move v1, v6

    .line 612
    :goto_31
    if-eqz v1, :cond_3b

    .line 613
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->updateViewData()V

    goto :goto_16

    .end local v1    # "full":Z
    :cond_37
    move v1, v5

    .line 609
    goto :goto_25

    .restart local v1    # "full":Z
    :cond_39
    move v1, v5

    .line 610
    goto :goto_31

    .line 615
    :cond_3b
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v5

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedModelPosition()I

    move-result v6

    sub-int/2addr v5, v6

    add-int/lit8 v2, v5, -0x1

    .line 616
    .local v2, "relIndx":I
    if-gez p1, :cond_4d

    .line 617
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedModelPosition()I

    move-result v5

    neg-int v2, v5

    .line 618
    :cond_4d
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(I)I

    move-result v3

    .line 619
    .local v3, "viewIdx":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v5

    add-int v0, v5, v2

    .line 620
    .local v0, "adapterIdx":I
    iget-boolean v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWrapAdapter:Z

    if-eqz v5, :cond_6a

    .line 621
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v5}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v5

    add-int/2addr v5, v0

    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v6}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v6

    rem-int v0, v5, v6

    .line 623
    :cond_6a
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->isVisiblePosition(I)Z

    move-result v4

    .line 624
    .local v4, "visible":Z
    if-eqz v4, :cond_73

    .line 625
    invoke-direct {p0, v3, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doUpdateItemData(II)V

    .line 627
    :cond_73
    invoke-virtual {p0, v3, v4}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setModelVisible(IZ)V

    goto :goto_16
.end method


# virtual methods
.method protected animateScroll(II)V
    .registers 4
    .param p1, "delta"    # I
    .param p2, "time"    # I

    .prologue
    .line 709
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->animateScroll(II)V

    .line 710
    return-void
.end method

.method protected abstract animateToChild(I)V
.end method

.method public animationFinished()Z
    .registers 2

    .prologue
    .line 436
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mTouched:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->scrollFinished()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method protected declared-synchronized applyScroll(F)Z
    .registers 16
    .param p1, "dx"    # F

    .prologue
    const/4 v13, 0x0

    const/4 v7, 0x1

    const/4 v9, 0x0

    .line 988
    monitor-enter p0

    :try_start_4
    iget-boolean v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mStopped:Z

    if-eqz v10, :cond_11

    .line 989
    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v11, "applyScroll ingored during pause"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_85

    .line 1094
    :goto_f
    monitor-exit p0

    return v9

    .line 992
    :cond_11
    const/high16 v3, 0x7f800000    # Float.POSITIVE_INFINITY

    .line 994
    .local v3, "maxDx":F
    :try_start_13
    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v10}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v10

    if-ne v10, v7, :cond_88

    .line 995
    const/4 v3, 0x0

    .line 1002
    :cond_1c
    :goto_1c
    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "applyScroll dx: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " maxDx: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1004
    move v5, p1

    .line 1006
    .local v5, "origDx":F
    const/4 v1, 0x0

    .line 1007
    .local v1, "limitDelta":F
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v3

    if-lez v10, :cond_95

    move v2, v7

    .line 1008
    .local v2, "limited":Z
    :goto_49
    if-eqz v2, :cond_52

    .line 1009
    cmpg-float v10, p1, v13

    if-gez v10, :cond_97

    .line 1010
    add-float v1, p1, v3

    .line 1011
    neg-float p1, v3

    .line 1018
    :cond_52
    :goto_52
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->startPositioning(F)V

    .line 1020
    const/4 v8, 0x0

    .line 1027
    .local v8, "tries":I
    invoke-direct {p0, v3, v5}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->debugScrollState(FF)V

    .line 1030
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v6

    .line 1032
    .local v6, "originalSelection":I
    :goto_5d
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doPositionSelectedView(F)Z

    move-result v10

    if-nez v10, :cond_70

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v10

    if-gt v8, v10, :cond_70

    .line 1033
    invoke-direct {p0, p1, v3, v5}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->checkUpdateSelected(FFF)Z

    move-result v10

    if-eqz v10, :cond_9b

    .line 1034
    const/4 v2, 0x1

    .line 1040
    :cond_70
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v10

    if-le v8, v10, :cond_b8

    .line 1043
    cmpl-float v9, p1, v13

    if-nez v9, :cond_9e

    .line 1044
    invoke-direct {p0, v3, v5}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->debugScrollState(FF)V

    .line 1045
    new-instance v9, Ljava/lang/RuntimeException;

    const-string v10, "Unable to change selected view, check your setupSelectedView method!"

    invoke-direct {v9, v10}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v9
    :try_end_85
    .catchall {:try_start_13 .. :try_end_85} :catchall_85

    .line 988
    .end local v1    # "limitDelta":F
    .end local v2    # "limited":Z
    .end local v3    # "maxDx":F
    .end local v5    # "origDx":F
    .end local v6    # "originalSelection":I
    .end local v8    # "tries":I
    :catchall_85
    move-exception v9

    monitor-exit p0

    throw v9

    .line 996
    .restart local v3    # "maxDx":F
    :cond_88
    :try_start_88
    iget-boolean v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWrapAdapter:Z

    if-nez v10, :cond_1c

    .line 998
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->limitScroll(F)F

    move-result v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v3

    goto :goto_1c

    .restart local v1    # "limitDelta":F
    .restart local v5    # "origDx":F
    :cond_95
    move v2, v9

    .line 1007
    goto :goto_49

    .line 1013
    .restart local v2    # "limited":Z
    :cond_97
    sub-float v1, p1, v3

    .line 1014
    move p1, v3

    goto :goto_52

    .line 1037
    .restart local v6    # "originalSelection":I
    .restart local v8    # "tries":I
    :cond_9b
    add-int/lit8 v8, v8, 0x1

    goto :goto_5d

    .line 1058
    :cond_9e
    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setSelectedAdapterIndex(I)V

    .line 1059
    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v10, "unable to change selection during scroll"

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1060
    invoke-direct {p0, v3, v5}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->debugScrollState(FF)V

    .line 1061
    const/4 v9, 0x0

    iput-boolean v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    .line 1062
    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    iget v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    invoke-direct {p0, v9, v10}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->checkReallignView(II)V

    move v9, v7

    .line 1064
    goto/16 :goto_f

    .line 1068
    :cond_b8
    const/4 v10, 0x0

    invoke-virtual {p0, v10}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(I)I

    move-result v0

    .line 1069
    .local v0, "index":I
    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToRightPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    iput v0, v10, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPrevIndex:I

    .line 1070
    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToRightPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedModelPosition()I

    move-result v11

    add-int/lit8 v11, v11, 0x1

    iput v11, v10, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPosition:I

    .line 1071
    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToRightPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    const/4 v11, 0x1

    iput v11, v10, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mIndex:I

    .line 1073
    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToLeftPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    iput v0, v10, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPrevIndex:I

    .line 1074
    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToLeftPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedModelPosition()I

    move-result v11

    add-int/lit8 v11, v11, -0x1

    iput v11, v10, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mPosition:I

    .line 1075
    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToLeftPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    const/4 v11, -0x1

    iput v11, v10, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;->mIndex:I

    .line 1077
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedDX()F

    move-result v10

    cmpg-float v10, v10, v13

    if-gez v10, :cond_100

    .line 1078
    .local v7, "toRight":Z
    :goto_eb
    const/4 v4, 0x1

    .local v4, "modelCount":I
    :goto_ec
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v9

    if-ge v4, v9, :cond_112

    .line 1079
    if-eqz v7, :cond_102

    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToRightPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    invoke-direct {p0, v9, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doPositionView(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;F)Z

    move-result v9

    if-eqz v9, :cond_102

    .line 1080
    const/4 v7, 0x0

    .line 1078
    :goto_fd
    add-int/lit8 v4, v4, 0x1

    goto :goto_ec

    .end local v4    # "modelCount":I
    .end local v7    # "toRight":Z
    :cond_100
    move v7, v9

    .line 1077
    goto :goto_eb

    .line 1081
    .restart local v4    # "modelCount":I
    .restart local v7    # "toRight":Z
    :cond_102
    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToLeftPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    invoke-direct {p0, v9, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doPositionView(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;F)Z

    move-result v9

    if-eqz v9, :cond_10c

    .line 1082
    const/4 v7, 0x1

    goto :goto_fd

    .line 1084
    :cond_10c
    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mToRightPositionInfo:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;

    invoke-direct {p0, v9, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doPositionView(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$PositionInfo;F)Z

    goto :goto_fd

    .line 1088
    :cond_112
    if-eqz v2, :cond_117

    .line 1089
    invoke-virtual {p0, p1, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->handleOverScroll(FF)V

    .line 1092
    :cond_117
    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v10, "applyScroll end"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11e
    .catchall {:try_start_88 .. :try_end_11e} :catchall_85

    move v9, v2

    .line 1094
    goto/16 :goto_f
.end method

.method protected convertDx(I)F
    .registers 3
    .param p1, "dx"    # I

    .prologue
    .line 397
    int-to-float v0, p1

    return v0
.end method

.method protected doGetAlbumArtForCoord([F[F)Landroid/graphics/Bitmap;
    .registers 4
    .param p1, "inCoord"    # [F
    .param p2, "outCoord"    # [F

    .prologue
    .line 415
    const/4 v0, 0x0

    return-object v0
.end method

.method protected doGetSelectedDx()F
    .registers 2

    .prologue
    .line 932
    const/4 v0, 0x0

    return v0
.end method

.method public getAlbumArtForCoord([F[F)Landroid/graphics/Bitmap;
    .registers 9
    .param p1, "inCoord"    # [F
    .param p2, "outCoord"    # [F

    .prologue
    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 515
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v1

    if-lez v1, :cond_1a

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getModelsCount()I

    move-result v1

    if-lez v1, :cond_1a

    iget-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    if-nez v1, :cond_1b

    .line 533
    :cond_1a
    :goto_1a
    return-object v0

    .line 518
    :cond_1b
    if-eqz p1, :cond_52

    if-eqz p2, :cond_52

    aget v1, p1, v4

    cmpl-float v1, v1, v3

    if-ltz v1, :cond_52

    aget v1, p1, v4

    iget v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    int-to-float v2, v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_52

    aget v1, p1, v5

    cmpl-float v1, v1, v3

    if-ltz v1, :cond_52

    aget v1, p1, v5

    iget v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    int-to-float v2, v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_52

    .line 520
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doGetAlbumArtForCoord([F[F)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 522
    .local v0, "res":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_1a

    .line 523
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-direct {p0, p2, v4, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->checkFixOutCoord([FII)V

    .line 524
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-direct {p0, p2, v5, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->checkFixOutCoord([FII)V

    goto :goto_1a

    .line 527
    .end local v0    # "res":Landroid/graphics/Bitmap;
    :cond_52
    if-eqz p1, :cond_56

    if-nez p2, :cond_5e

    .line 528
    :cond_56
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "inCoord or outCoord is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a

    .line 530
    :cond_5e
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wrong inCoord in getAlbumArtForCoord x: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v3, p1, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " y: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v3, p1, v5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a
.end method

.method protected getConverter()Lcom/samsung/musicplus/glwidget/utils/CoordConverter;
    .registers 2

    .prologue
    .line 428
    sget-object v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->OrtographicConverter:Lcom/samsung/musicplus/glwidget/utils/CoordConverter;

    return-object v0
.end method

.method protected getDebugState()Ljava/lang/String;
    .registers 2

    .prologue
    .line 566
    const/4 v0, 0x0

    return-object v0
.end method

.method protected abstract getMaxScrollWidth()F
.end method

.method protected abstract getModelsCount()I
.end method

.method public bridge synthetic getRenderer()Landroid/opengl/GLSurfaceView$Renderer;
    .registers 2

    .prologue
    .line 27
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getRenderer()Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;

    move-result-object v0

    return-object v0
.end method

.method public getRenderer()Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;
    .registers 2

    .prologue
    .line 732
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mRenderer:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;

    return-object v0
.end method

.method public getSelectedDX()F
    .registers 2

    .prologue
    .line 1130
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    if-eqz v0, :cond_9

    .line 1131
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doGetSelectedDx()F

    move-result v0

    .line 1133
    :goto_8
    return v0

    :cond_9
    const/4 v0, 0x0

    goto :goto_8
.end method

.method protected abstract getSelectedModelPosition()I
.end method

.method public getSelection()I
    .registers 2

    .prologue
    .line 441
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    return v0
.end method

.method protected getUsedModelsCount()I
    .registers 3

    .prologue
    .line 577
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mUsedModelsCountInited:Z

    if-nez v0, :cond_24

    .line 578
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mUsedModelsCountInited:Z

    .line 579
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWrapAdapter:Z

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_27

    .line 580
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getModelsCount()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mUsedModelsCount:I

    .line 585
    :goto_1f
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setSelectedAdapterIndex(I)V

    .line 587
    :cond_24
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mUsedModelsCount:I

    return v0

    .line 582
    :cond_27
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getModelsCount()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mUsedModelsCount:I

    goto :goto_1f
.end method

.method protected handleOverScroll(FF)V
    .registers 3
    .param p1, "dx"    # F
    .param p2, "limitDelta"    # F

    .prologue
    .line 365
    return-void
.end method

.method protected handleScroll(I)Z
    .registers 10
    .param p1, "dx"    # I

    .prologue
    .line 895
    if-eqz p1, :cond_6

    iget-boolean v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    if-nez v5, :cond_2c

    .line 897
    :cond_6
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleScroll skipped dx: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " mAligned: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    const/4 v3, 0x0

    .line 928
    :goto_2b
    return v3

    .line 901
    :cond_2c
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->convertDx(I)F

    move-result v4

    .line 903
    .local v4, "pDx":F
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleScroll dx: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " pDx: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    const/4 v3, 0x0

    .line 909
    .local v3, "limited":Z
    const/4 v2, 0x1

    .line 910
    .local v2, "dir":I
    if-gez p1, :cond_57

    .line 911
    const/4 v2, -0x1

    .line 915
    :cond_57
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 918
    .local v0, "absDx":F
    :goto_5b
    const/4 v5, 0x0

    cmpl-float v5, v0, v5

    if-lez v5, :cond_72

    if-nez v3, :cond_72

    .line 919
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getMaxScrollWidth()F

    move-result v5

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 920
    .local v1, "d":F
    int-to-float v5, v2

    mul-float/2addr v5, v1

    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->applyScroll(F)Z

    move-result v3

    .line 921
    sub-float/2addr v0, v1

    .line 922
    goto :goto_5b

    .line 924
    .end local v1    # "d":F
    :cond_72
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleScroll end"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 926
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v5}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->requestRender()V

    goto :goto_2b
.end method

.method public isFlinging()Z
    .registers 2

    .prologue
    .line 773
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->isFlinging()Z

    move-result v0

    return v0
.end method

.method protected isScrollFinished()Z
    .registers 2

    .prologue
    .line 699
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->scrollFinished()Z

    move-result v0

    return v0
.end method

.method public isTouched()Z
    .registers 2

    .prologue
    .line 763
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mTouched:Z

    return v0
.end method

.method protected abstract limitScroll(F)F
.end method

.method protected abstract onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
.end method

.method public onPause()V
    .registers 2

    .prologue
    .line 714
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mStopped:Z

    .line 715
    return-void
.end method

.method public onResume()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 719
    iput-boolean v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mStopped:Z

    .line 720
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mNeedReallign:Z

    if-eqz v0, :cond_15

    .line 721
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "checkReallignView reapplied onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->checkReallignView(II)V

    .line 724
    :cond_15
    iput-boolean v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mNeedReallign:Z

    .line 725
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->scrollFinished()Z

    move-result v0

    if-nez v0, :cond_26

    .line 726
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 728
    :cond_26
    return-void
.end method

.method protected onSingleTap(FF)Z
    .registers 4
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    .line 323
    const/4 v0, 0x0

    return v0
.end method

.method protected abstract onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v0, 0x0

    .line 737
    iget-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    if-nez v1, :cond_6

    .line 752
    :goto_5
    return v0

    .line 740
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_20

    .line 752
    :goto_d
    :pswitch_d
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_5

    .line 742
    :pswitch_14
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mTouched:Z

    goto :goto_d

    .line 746
    :pswitch_18
    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mTouched:Z

    .line 747
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->OnUp()V

    goto :goto_d

    .line 740
    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_14
        :pswitch_18
        :pswitch_d
        :pswitch_18
    .end packed-switch
.end method

.method protected performanceTest()V
    .registers 3

    .prologue
    .line 777
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    new-instance v1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$1;-><init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)V

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->post(Ljava/lang/Runnable;)Z

    .line 791
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;-><init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 807
    return-void
.end method

.method protected abstract positionSelectedView(F)Z
.end method

.method protected abstract positionView(IIIIF)V
.end method

.method protected abstract realignView()V
.end method

.method protected relIndex(I)I
    .registers 3
    .param p1, "di"    # I

    .prologue
    .line 636
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mUsedModelsCountInited:Z

    if-nez v0, :cond_7

    .line 638
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    .line 640
    :cond_7
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedViewIndex:I

    invoke-virtual {p0, v0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(II)I

    move-result v0

    return v0
.end method

.method protected relIndex(II)I
    .registers 5
    .param p1, "idx"    # I
    .param p2, "di"    # I

    .prologue
    .line 632
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v0

    add-int/2addr v0, p1

    add-int/2addr v0, p2

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v1

    rem-int/2addr v0, v1

    return v0
.end method

.method public setAdapter(Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;)V
    .registers 5
    .param p1, "adapter"    # Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    .prologue
    .line 144
    if-eqz p1, :cond_62

    .line 145
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAdapter: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "adapter.count: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :goto_28
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    .line 151
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_5a

    .line 153
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v1

    if-lt v0, v1, :cond_45

    .line 154
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setSelectedAdapterIndex(I)V

    .line 156
    :cond_45
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->stopAnimation()V

    .line 157
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    .line 158
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_5a

    .line 159
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->checkReallignView(II)V

    .line 163
    :cond_5a
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setAdapter end"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    return-void

    .line 147
    :cond_62
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setAdapter: null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_28
.end method

.method public setAdapterWrap(Z)V
    .registers 2
    .param p1, "wrap"    # Z

    .prologue
    .line 510
    iput-boolean p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWrapAdapter:Z

    .line 511
    return-void
.end method

.method protected abstract setModelVisible(IZ)V
.end method

.method protected setScrollingFriction(F)V
    .registers 3
    .param p1, "friction"    # F

    .prologue
    .line 422
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    if-eqz v0, :cond_9

    .line 423
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->setFriction(F)V

    .line 425
    :cond_9
    return-void
.end method

.method protected setSelectedAdapterIndex(I)V
    .registers 5
    .param p1, "position"    # I

    .prologue
    .line 173
    iput p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    .line 174
    iget-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWrapAdapter:Z

    if-eqz v1, :cond_30

    .line 175
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v1, :cond_24

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v1

    if-lez v1, :cond_24

    .line 176
    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v2

    rem-int/2addr v1, v2

    iput v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    .line 186
    :cond_24
    :goto_24
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v0

    .line 187
    .local v0, "usedModels":I
    if-eqz v0, :cond_2f

    .line 188
    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    rem-int/2addr v1, v0

    iput v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedViewIndex:I

    .line 190
    :cond_2f
    return-void

    .line 180
    .end local v0    # "usedModels":I
    :cond_30
    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    if-gez v1, :cond_38

    .line 181
    const/4 v1, 0x0

    iput v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    goto :goto_24

    .line 182
    :cond_38
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v1, :cond_24

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v2

    if-lt v1, v2, :cond_24

    .line 183
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    goto :goto_24
.end method

.method public setSelection(I)V
    .registers 5
    .param p1, "position"    # I

    .prologue
    .line 450
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v0

    if-eq v0, p1, :cond_3c

    .line 452
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSelection: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_3d

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v0

    sub-int v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v1

    if-ge v0, v1, :cond_3d

    .line 457
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->animateToChild(I)V

    .line 465
    :goto_35
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setSelection end"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    :cond_3c
    return-void

    .line 460
    :cond_3d
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setSelectedAdapterIndex(I)V

    .line 461
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAligned:Z

    .line 462
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->checkReallignView(II)V

    goto :goto_35
.end method

.method protected startPositioning(F)V
    .registers 2
    .param p1, "dx"    # F

    .prologue
    .line 333
    return-void
.end method

.method public stopAnimation()V
    .registers 2

    .prologue
    .line 1183
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAnimationRunnable:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->stopAnimation()V

    .line 1184
    return-void
.end method

.method protected abstract updateItemData(II)V
.end method

.method protected declared-synchronized updateSelected(I)I
    .registers 8
    .param p1, "di"    # I

    .prologue
    .line 658
    monitor-enter p0

    :try_start_1
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-nez v3, :cond_f

    .line 660
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "updateSelected skipped"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_84

    .line 662
    const/4 v3, 0x0

    .line 690
    :goto_d
    monitor-exit p0

    return v3

    .line 664
    :cond_f
    :try_start_f
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v3

    add-int v1, v3, p1

    .line 666
    .local v1, "newPosition":I
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateSelected di: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " selectedAdapterIndex: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSelectedAdapterIndex:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " newPosition: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 669
    iget-boolean v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWrapAdapter:Z

    if-nez v3, :cond_4d

    .line 670
    if-gez v1, :cond_63

    .line 671
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result p1

    .line 677
    :cond_4d
    :goto_4d
    if-eqz p1, :cond_7b

    .line 679
    const/4 v2, 0x1

    .line 680
    .local v2, "sign":I
    if-gez p1, :cond_53

    .line 681
    const/4 v2, -0x1

    .line 683
    :cond_53
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_54
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v0, v3, :cond_82

    .line 684
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->updateSelectedAdapterDx(I)V

    .line 685
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->updateViewData(I)V

    .line 683
    add-int/lit8 v0, v0, 0x1

    goto :goto_54

    .line 672
    .end local v0    # "i":I
    .end local v2    # "sign":I
    :cond_63
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v3}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-le v1, v3, :cond_4d

    .line 673
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v3}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v4

    sub-int/2addr v3, v4

    add-int/lit8 p1, v3, -0x1

    goto :goto_4d

    .line 688
    :cond_7b
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "updateSelected di == 0"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_82
    .catchall {:try_start_f .. :try_end_82} :catchall_84

    :cond_82
    move v3, p1

    .line 690
    goto :goto_d

    .line 658
    .end local v1    # "newPosition":I
    :catchall_84
    move-exception v3

    monitor-exit p0

    throw v3
.end method

.method protected declared-synchronized updateViewData()V
    .registers 9

    .prologue
    .line 475
    monitor-enter p0

    :try_start_1
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v5, :cond_13

    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v5}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v5

    if-eqz v5, :cond_13

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v5

    if-nez v5, :cond_1c

    .line 477
    :cond_13
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v6, "updateViewData skipped"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_ab

    .line 506
    :cond_1a
    monitor-exit p0

    return-void

    .line 481
    :cond_1c
    :try_start_1c
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedModelPosition()I

    move-result v5

    neg-int v2, v5

    .line 482
    .local v2, "relIdx":I
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(I)I

    move-result v3

    .line 483
    .local v3, "viewIdx":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v5

    add-int v0, v5, v2

    .line 484
    .local v0, "adapterIdx":I
    iget-boolean v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWrapAdapter:Z

    if-eqz v5, :cond_3e

    .line 485
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v5}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v5

    add-int/2addr v5, v0

    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v6}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v6

    rem-int v0, v5, v6

    .line 488
    :cond_3e
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3f
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v5

    if-ge v1, v5, :cond_1a

    .line 489
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->isVisiblePosition(I)Z

    move-result v4

    .line 490
    .local v4, "visible":Z
    if-eqz v4, :cond_4e

    .line 491
    invoke-direct {p0, v3, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doUpdateItemData(II)V

    .line 493
    :cond_4e
    if-ltz v3, :cond_76

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v5

    if-ge v3, v5, :cond_76

    .line 494
    invoke-virtual {p0, v3, v4}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setModelVisible(IZ)V

    .line 500
    :goto_59
    const/4 v5, 0x1

    invoke-virtual {p0, v3, v5}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(II)I

    move-result v3

    .line 501
    add-int/lit8 v0, v0, 0x1

    .line 502
    iget-boolean v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWrapAdapter:Z

    if-eqz v5, :cond_73

    .line 503
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v5}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v5

    add-int/2addr v5, v0

    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v6}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v6

    rem-int v0, v5, v6

    .line 488
    :cond_73
    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    .line 496
    :cond_76
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "wrong index in setModelVisible viewIdx: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " getUsedModelsCount: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getUsedModelsCount()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " getSelectedModelPosition: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedModelPosition()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_aa
    .catchall {:try_start_1c .. :try_end_aa} :catchall_ab

    goto :goto_59

    .line 475
    .end local v0    # "adapterIdx":I
    .end local v1    # "i":I
    .end local v2    # "relIdx":I
    .end local v3    # "viewIdx":I
    .end local v4    # "visible":Z
    :catchall_ab
    move-exception v5

    monitor-exit p0

    throw v5
.end method
