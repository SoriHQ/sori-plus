.class public Lcom/samsung/musicplus/glwidget/layout/GLHolder;
.super Ljava/lang/Object;
.source "GLHolder.java"

# interfaces
.implements Lcom/samsung/musicplus/glwidget/GLGalleryView;


# static fields
.field private static final DEBUG:Z = false

.field private static LOG_TAG:Ljava/lang/String; = null

.field private static final mAnimationUpdateDelta:J = 0x64L


# instance fields
.field private mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

.field private volatile mAnimationStarted:Z

.field private mAnimationUpdate:Ljava/lang/Runnable;

.field private mDefaultAlbArt:Landroid/graphics/Bitmap;

.field private mHandler:Landroid/os/Handler;

.field private mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

.field private mOnAnimationListener:Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

.field private mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private mOnItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

.field private mParent:Lcom/samsung/musicplus/glwidget/GLGalleryView;

.field private mParentView:Landroid/view/View;

.field private mPaused:Z

.field private volatile mRenderRequested:Z

.field private mSelected:I

.field private final mUIThreadId:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 47
    const-class v0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;-><init>(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAnimationUpdate:Ljava/lang/Runnable;

    .line 68
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mUIThreadId:J

    .line 69
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    .prologue
    .line 41
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAnimationStarted:Z

    return v0
.end method

.method static synthetic access$002(Lcom/samsung/musicplus/glwidget/layout/GLHolder;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;
    .param p1, "x1"    # Z

    .prologue
    .line 41
    iput-boolean p1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAnimationStarted:Z

    return p1
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    .prologue
    .line 41
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnAnimationListener:Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    .prologue
    .line 41
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    return-object v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Lcom/samsung/musicplus/glwidget/GLGalleryView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    .prologue
    .line 41
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParent:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    return-object v0
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Ljava/lang/Runnable;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    .prologue
    .line 41
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAnimationUpdate:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    .prologue
    .line 41
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private ensureUIThread()V
    .registers 5

    .prologue
    .line 526
    iget-wide v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mUIThreadId:J

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_16

    .line 527
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Only the original thread that created a view hierarchy can touch its views."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 529
    :cond_16
    return-void
.end method


# virtual methods
.method public animationFinished()Z
    .registers 2

    .prologue
    .line 386
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->animationFinished()Z

    move-result v0

    return v0
.end method

.method public asView()Landroid/view/View;
    .registers 2

    .prologue
    .line 514
    const/4 v0, 0x0

    return-object v0
.end method

.method public checkUIThread()V
    .registers 5

    .prologue
    .line 533
    iget-wide v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mUIThreadId:J

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_16

    .line 534
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Called from wrong thread!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 536
    :cond_16
    return-void
.end method

.method public fireOnAnimationFinished()V
    .registers 3

    .prologue
    .line 370
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 372
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnAnimationListener:Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    if-eqz v0, :cond_11

    .line 374
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    new-instance v1, Lcom/samsung/musicplus/glwidget/layout/GLHolder$2;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder$2;-><init>(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 383
    :cond_11
    return-void
.end method

.method public fireOnAnimationStarted()V
    .registers 5

    .prologue
    .line 356
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 358
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnAnimationListener:Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    if-eqz v0, :cond_29

    .line 359
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_16

    .line 360
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mHandler:Landroid/os/Handler;

    .line 362
    :cond_16
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnAnimationListener:Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParent:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v0, v1}, Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;->onAnimationStarted(Lcom/samsung/musicplus/glwidget/GLGalleryView;)V

    .line 363
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAnimationStarted:Z

    .line 365
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAnimationUpdate:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 367
    :cond_29
    return-void
.end method

.method public fireOnItemClick(I)V
    .registers 8
    .param p1, "position"    # I

    .prologue
    const/4 v1, 0x0

    .line 332
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 334
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v0, :cond_1f

    .line 335
    if-ltz p1, :cond_1f

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_1f

    .line 339
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    const-wide/16 v4, 0x0

    move-object v2, v1

    move v3, p1

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 342
    :cond_1f
    return-void
.end method

.method public fireOnSelectionChange()V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 294
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 296
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mSelected:I

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->getSelection()I

    move-result v2

    if-eq v0, v2, :cond_24

    .line 297
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->getSelection()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mSelected:I

    .line 301
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    if-eqz v0, :cond_24

    .line 302
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mSelected:I

    const-wide/16 v4, -0x1

    move-object v2, v1

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemSelectedListener;->onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 305
    :cond_24
    return-void
.end method

.method public getAlbumArtForCoord([F[F)Landroid/graphics/Bitmap;
    .registers 4
    .param p1, "inCoord"    # [F
    .param p2, "outCoord"    # [F

    .prologue
    .line 519
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 521
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0, p1, p2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->getAlbumArtForCoord([F[F)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .registers 2

    .prologue
    .line 459
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public getDefaultAlbumArt()Landroid/graphics/Bitmap;
    .registers 2

    .prologue
    .line 174
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mDefaultAlbArt:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getGLHolder()Lcom/samsung/musicplus/glwidget/layout/GLHolder;
    .registers 2

    .prologue
    .line 467
    const/4 v0, 0x0

    return-object v0
.end method

.method public getHeight()I
    .registers 2

    .prologue
    .line 506
    const/4 v0, 0x0

    return v0
.end method

.method public getLeft()I
    .registers 2

    .prologue
    .line 482
    const/4 v0, 0x0

    return v0
.end method

.method public getRenderer()Landroid/opengl/GLSurfaceView$Renderer;
    .registers 2

    .prologue
    .line 345
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->getRenderer()Landroid/opengl/GLSurfaceView$Renderer;

    move-result-object v0

    return-object v0
.end method

.method public getSelectedItemPosition()I
    .registers 2

    .prologue
    .line 138
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mSelected:I

    return v0
.end method

.method public getTop()I
    .registers 2

    .prologue
    .line 490
    const/4 v0, 0x0

    return v0
.end method

.method public getWidth()I
    .registers 2

    .prologue
    .line 498
    const/4 v0, 0x0

    return v0
.end method

.method public init(Lcom/samsung/musicplus/glwidget/GLGalleryView;Landroid/view/View;Landroid/content/Context;Ljava/lang/Class;Landroid/util/AttributeSet;)V
    .registers 11
    .param p1, "parent"    # Lcom/samsung/musicplus/glwidget/GLGalleryView;
    .param p2, "view"    # Landroid/view/View;
    .param p3, "context"    # Landroid/content/Context;
    .param p5, "attrs"    # Landroid/util/AttributeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/musicplus/glwidget/GLGalleryView;",
            "Landroid/view/View;",
            "Landroid/content/Context;",
            "Ljava/lang/Class",
            "<+",
            "Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;",
            ">;",
            "Landroid/util/AttributeSet;",
            ")V"
        }
    .end annotation

    .prologue
    .line 309
    .local p4, "layoutClass":Ljava/lang/Class;, "Ljava/lang/Class<+Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;>;"
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 311
    iput-object p2, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    .line 313
    const/4 v1, 0x2

    :try_start_6
    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-class v3, Landroid/util/AttributeSet;

    aput-object v3, v1, v2

    invoke-virtual {p4, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getGLHolder()Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object p5, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;
    :try_end_2b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_2b} :catch_2e
    .catch Ljava/lang/InstantiationException; {:try_start_6 .. :try_end_2b} :catch_33
    .catch Ljava/lang/IllegalAccessException; {:try_start_6 .. :try_end_2b} :catch_38
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_6 .. :try_end_2b} :catch_3d
    .catch Ljava/lang/NoSuchMethodException; {:try_start_6 .. :try_end_2b} :catch_46

    .line 328
    :goto_2b
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParent:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    .line 329
    return-void

    .line 315
    :catch_2e
    move-exception v0

    .line 316
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_2b

    .line 317
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_33
    move-exception v0

    .line 318
    .local v0, "e":Ljava/lang/InstantiationException;
    invoke-virtual {v0}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_2b

    .line 319
    .end local v0    # "e":Ljava/lang/InstantiationException;
    :catch_38
    move-exception v0

    .line 320
    .local v0, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_2b

    .line 321
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    :catch_3d
    move-exception v0

    .line 322
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    sget-object v1, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Exception in constructor, check details bellow"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2b

    .line 323
    .end local v0    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_46
    move-exception v0

    .line 324
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    sget-object v1, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Provided layout should have a constructor(GLHolder parent, AttributeSet attrs)"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    goto :goto_2b
.end method

.method public isFlinging()Z
    .registers 2

    .prologue
    .line 394
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->isFlinging()Z

    move-result v0

    return v0
.end method

.method public isInEditMode()Z
    .registers 2

    .prologue
    .line 399
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v0

    return v0
.end method

.method public isOpaque()Z
    .registers 2

    .prologue
    .line 440
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 442
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isOpaque()Z

    move-result v0

    return v0
.end method

.method public isTouched()Z
    .registers 2

    .prologue
    .line 390
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->isTouched()Z

    move-result v0

    return v0
.end method

.method public onKeyDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 5
    .param p1, "view"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 233
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 238
    sparse-switch p2, :sswitch_data_a

    .line 245
    const/4 v0, 0x0

    :goto_7
    return v0

    .line 243
    :sswitch_8
    const/4 v0, 0x1

    goto :goto_7

    .line 238
    :sswitch_data_a
    .sparse-switch
        0x15 -> :sswitch_8
        0x16 -> :sswitch_8
        0x17 -> :sswitch_8
        0x42 -> :sswitch_8
    .end sparse-switch
.end method

.method public onKeyUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 6
    .param p1, "view"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v0, 0x1

    .line 254
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 259
    sparse-switch p2, :sswitch_data_32

    .line 275
    const/4 v0, 0x0

    :goto_8
    return v0

    .line 261
    :sswitch_9
    invoke-virtual {p1, v0}, Landroid/view/View;->playSoundEffect(I)V

    .line 262
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getSelectedItemPosition()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->setSelection(I)V

    .line 263
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->fireOnSelectionChange()V

    goto :goto_8

    .line 266
    :sswitch_19
    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Landroid/view/View;->playSoundEffect(I)V

    .line 267
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getSelectedItemPosition()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->setSelection(I)V

    .line 268
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->fireOnSelectionChange()V

    goto :goto_8

    .line 272
    :sswitch_2a
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->fireOnItemClick(I)V

    goto :goto_8

    .line 259
    :sswitch_data_32
    .sparse-switch
        0x15 -> :sswitch_9
        0x16 -> :sswitch_19
        0x17 -> :sswitch_2a
        0x42 -> :sswitch_2a
    .end sparse-switch
.end method

.method public onPause()V
    .registers 2

    .prologue
    .line 183
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 185
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mPaused:Z

    .line 186
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->onPause()V

    .line 187
    return-void
.end method

.method public onResume()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 195
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 197
    iput-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mPaused:Z

    .line 198
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->onResume()V

    .line 199
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mRenderRequested:Z

    if-eqz v0, :cond_1b

    .line 200
    iput-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mRenderRequested:Z

    .line 201
    sget-object v0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->LOG_TAG:Ljava/lang/String;

    const-string v1, "additional request render after resume"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->requestRender()V

    .line 204
    :cond_1b
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 210
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 212
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public post(Ljava/lang/Runnable;)Z
    .registers 3
    .param p1, "action"    # Ljava/lang/Runnable;

    .prologue
    .line 413
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method public postOnAnimation(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "action"    # Ljava/lang/Runnable;

    .prologue
    .line 417
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 418
    return-void
.end method

.method public removeCallbacks(Ljava/lang/Runnable;)Z
    .registers 3
    .param p1, "action"    # Ljava/lang/Runnable;

    .prologue
    .line 421
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method public requestRender()V
    .registers 3

    .prologue
    .line 404
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mPaused:Z

    if-nez v0, :cond_a

    .line 405
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParent:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->requestRender()V

    .line 410
    :goto_9
    return-void

    .line 407
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mRenderRequested:Z

    .line 408
    sget-object v0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->LOG_TAG:Ljava/lang/String;

    const-string v1, "requestRender ignored during pause"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9
.end method

.method public setAdapter(Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;)V
    .registers 3
    .param p1, "adapter"    # Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    .prologue
    .line 92
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 94
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    .line 95
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->setAdapter(Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;)V

    .line 96
    return-void
.end method

.method public setAdapterWrap(Z)V
    .registers 3
    .param p1, "wrap"    # Z

    .prologue
    .line 472
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 474
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->setAdapterWrap(Z)V

    .line 475
    return-void
.end method

.method public setAlpha(F)V
    .registers 3
    .param p1, "alpha"    # F

    .prologue
    .line 433
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 435
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 436
    return-void
.end method

.method public setDefaultAlbumArt(Landroid/graphics/Bitmap;)V
    .registers 2
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 162
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 164
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mDefaultAlbArt:Landroid/graphics/Bitmap;

    .line 165
    return-void
.end method

.method public setOnAnimationListener(Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;)V
    .registers 2
    .param p1, "onAnimationListener"    # Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    .prologue
    .line 350
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 352
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnAnimationListener:Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    .line 353
    return-void
.end method

.method public setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .registers 2
    .param p1, "listener"    # Landroid/widget/AdapterView$OnItemClickListener;

    .prologue
    .line 223
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 225
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 226
    return-void
.end method

.method public setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
    .registers 2
    .param p1, "listener"    # Landroid/widget/AdapterView$OnItemSelectedListener;

    .prologue
    .line 149
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 151
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mOnItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    .line 152
    return-void
.end method

.method public setOpaque(Z)V
    .registers 4
    .param p1, "opaque"    # Z

    .prologue
    .line 447
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 449
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    instance-of v1, v1, Lcom/samsung/musicplus/glwidget/GLGalleryTextureView;

    if-eqz v1, :cond_11

    .line 450
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    check-cast v0, Lcom/samsung/musicplus/glwidget/GLGalleryTextureView;

    .line 451
    .local v0, "view":Lcom/samsung/musicplus/glwidget/GLGalleryTextureView;
    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/glwidget/GLGalleryTextureView;->setOpaque(Z)V

    .line 456
    .end local v0    # "view":Lcom/samsung/musicplus/glwidget/GLGalleryTextureView;
    :cond_10
    :goto_10
    return-void

    .line 452
    :cond_11
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    instance-of v1, v1, Lcom/samsung/musicplus/glwidget/GLGallerySurfaceView;

    if-eqz v1, :cond_10

    .line 453
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    check-cast v0, Lcom/samsung/musicplus/glwidget/GLGallerySurfaceView;

    .line 454
    .local v0, "view":Lcom/samsung/musicplus/glwidget/GLGallerySurfaceView;
    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/glwidget/GLGallerySurfaceView;->setOpaque(Z)V

    goto :goto_10
.end method

.method public setSelection(I)V
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 106
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 108
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mSelected:I

    if-ne v0, p1, :cond_8

    .line 129
    :goto_7
    return-void

    .line 111
    :cond_8
    if-gez p1, :cond_b

    .line 112
    const/4 p1, 0x0

    .line 114
    :cond_b
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    if-lt p1, v0, :cond_1f

    .line 115
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    add-int/lit8 p1, v0, -0x1

    .line 117
    :cond_1f
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->animationFinished()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->stopAnimation()V

    .line 127
    :cond_2c
    iput p1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mSelected:I

    .line 128
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mLayout:Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->setSelection(I)V

    goto :goto_7
.end method

.method public setVisibility(I)V
    .registers 3
    .param p1, "visibility"    # I

    .prologue
    .line 426
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->ensureUIThread()V

    .line 428
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->mParentView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 429
    return-void
.end method
