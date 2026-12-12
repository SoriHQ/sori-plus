.class public Lcom/samsung/musicplus/glwidget/render/BitmapView;
.super Ljava/lang/Object;
.source "BitmapView.java"


# instance fields
.field protected volatile mBitmap:Landroid/graphics/Bitmap;

.field protected volatile mCanvas:Landroid/graphics/Canvas;

.field protected mView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;II)V
    .registers 8
    .param p1, "view"    # Landroid/view/View;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    const/4 v3, 0x0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    .line 42
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    invoke-virtual {v0, p2, p3}, Landroid/view/View;->measure(II)V

    .line 43
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/view/View;->layout(IIII)V

    .line 44
    return-void
.end method

.method private ensureBitmap()V
    .registers 4

    .prologue
    .line 100
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1e

    .line 101
    monitor-enter p0

    .line 102
    :try_start_5
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1d

    .line 103
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mBitmap:Landroid/graphics/Bitmap;

    .line 106
    :cond_1d
    monitor-exit p0

    .line 108
    :cond_1e
    return-void

    .line 106
    :catchall_1f
    move-exception v0

    monitor-exit p0
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_1f

    throw v0
.end method

.method private ensureCanvas()V
    .registers 3

    .prologue
    .line 87
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mCanvas:Landroid/graphics/Canvas;

    if-nez v0, :cond_13

    .line 88
    monitor-enter p0

    .line 89
    :try_start_5
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mCanvas:Landroid/graphics/Canvas;

    if-nez v0, :cond_12

    .line 90
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mCanvas:Landroid/graphics/Canvas;

    .line 92
    :cond_12
    monitor-exit p0

    .line 94
    :cond_13
    return-void

    .line 92
    :catchall_14
    move-exception v0

    monitor-exit p0
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_14

    throw v0
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .registers 4

    .prologue
    .line 54
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isDirty()Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_23

    .line 55
    :cond_c
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/render/BitmapView;->ensureBitmap()V

    .line 56
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/render/BitmapView;->ensureCanvas()V

    .line 58
    monitor-enter p0

    .line 59
    :try_start_13
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mCanvas:Landroid/graphics/Canvas;

    const/4 v1, 0x0

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 60
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 61
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_13 .. :try_end_23} :catchall_26

    .line 63
    :cond_23
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mBitmap:Landroid/graphics/Bitmap;

    return-object v0

    .line 61
    :catchall_26
    move-exception v0

    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw v0
.end method

.method public getView()Landroid/view/View;
    .registers 2

    .prologue
    .line 80
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mView:Landroid/view/View;

    return-object v0
.end method

.method public release()V
    .registers 2

    .prologue
    .line 70
    monitor-enter p0

    .line 71
    :try_start_1
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mCanvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_8

    .line 72
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mCanvas:Landroid/graphics/Canvas;

    .line 73
    :cond_8
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_f

    .line 74
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/render/BitmapView;->mBitmap:Landroid/graphics/Bitmap;

    .line 76
    :cond_f
    monitor-exit p0

    .line 77
    return-void

    .line 76
    :catchall_11
    move-exception v0

    monitor-exit p0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_11

    throw v0
.end method
