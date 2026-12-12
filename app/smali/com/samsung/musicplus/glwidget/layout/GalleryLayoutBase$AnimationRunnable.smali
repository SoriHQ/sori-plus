.class Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;
.super Ljava/lang/Object;
.source "GalleryLayoutBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AnimationRunnable"
.end annotation


# instance fields
.field private mFlinging:Z

.field private mScroller:Landroid/widget/Scroller;

.field private volatile mX:I

.field final synthetic this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)V
    .registers 4

    .prologue
    .line 1287
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1288
    new-instance v0, Landroid/widget/Scroller;

    iget-object v1, p1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    .line 1289
    return-void
.end method


# virtual methods
.method public OnDown()V
    .registers 1

    .prologue
    .line 1312
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->stopAnimation()V

    .line 1313
    return-void
.end method

.method public OnFling(I)V
    .registers 11
    .param p1, "velocity"    # I

    .prologue
    const/4 v1, 0x0

    .line 1324
    if-nez p1, :cond_4

    .line 1331
    :goto_3
    return-void

    .line 1327
    :cond_4
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->stopAnimation()V

    .line 1328
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    const/high16 v5, -0x80000000

    const v6, 0x7fffffff

    move v2, v1

    move v3, p1

    move v4, v1

    move v7, v1

    move v8, v1

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 1329
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mFlinging:Z

    .line 1330
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0, p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_3
.end method

.method public OnScroll(I)V
    .registers 3
    .param p1, "dx"    # I

    .prologue
    .line 1316
    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getModelsCount()I

    move-result v0

    if-nez v0, :cond_b

    .line 1321
    :cond_a
    :goto_a
    return-void

    .line 1319
    :cond_b
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->stopAnimation()V

    .line 1320
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->handleScroll(I)Z

    goto :goto_a
.end method

.method public OnUp()V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 1357
    iput-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mFlinging:Z

    .line 1358
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedDX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_37

    .line 1359
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->stopAnimation()V

    .line 1360
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelectedDX()F

    move-result v2

    neg-float v2, v2

    float-to-int v3, v2

    const/16 v5, 0x190

    move v2, v1

    move v4, v1

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 1361
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0, p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 1369
    :cond_36
    :goto_36
    return-void

    .line 1363
    :cond_37
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->fireOnSelectionChange()V

    .line 1364
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$800(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1365
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-static {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$802(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;Z)Z

    .line 1366
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->fireOnAnimationFinished()V

    goto :goto_36
.end method

.method public animateScroll(II)V
    .registers 9
    .param p1, "delta"    # I
    .param p2, "time"    # I

    .prologue
    const/4 v1, 0x0

    .line 1302
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->stopAnimation()V

    .line 1303
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    move v2, v1

    move v3, p1

    move v4, v1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 1304
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0, p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 1305
    return-void
.end method

.method public isFlinging()Z
    .registers 2

    .prologue
    .line 1298
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mFlinging:Z

    return v0
.end method

.method public run()V
    .registers 6

    .prologue
    .line 1335
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-static {v4}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$900(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 1354
    :goto_8
    return-void

    .line 1338
    :cond_9
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v4}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v2

    .line 1339
    .local v2, "more":Z
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v4}, Landroid/widget/Scroller;->getCurrX()I

    move-result v3

    .line 1340
    .local v3, "x":I
    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mX:I

    sub-int v0, v4, v3

    .line 1341
    .local v0, "dx":I
    const/4 v1, 0x0

    .line 1342
    .local v1, "limited":Z
    if-eqz v0, :cond_22

    .line 1343
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-virtual {v4, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->handleScroll(I)Z

    move-result v1

    .line 1344
    :cond_22
    if-eqz v1, :cond_27

    .line 1345
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->stopAnimation()V

    .line 1347
    :cond_27
    iput v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mX:I

    .line 1348
    if-eqz v2, :cond_3c

    if-nez v1, :cond_3c

    .line 1349
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v4, v4, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v4, p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1350
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v4, v4, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v4, p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_8

    .line 1352
    :cond_3c
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->OnUp()V

    goto :goto_8
.end method

.method public scrollFinished()Z
    .registers 2

    .prologue
    .line 1308
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    return v0
.end method

.method public setFriction(F)V
    .registers 3
    .param p1, "friction"    # F

    .prologue
    .line 1292
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    if-eqz v0, :cond_9

    .line 1293
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0, p1}, Landroid/widget/Scroller;->setFriction(F)V

    .line 1295
    :cond_9
    return-void
.end method

.method public stopAnimation()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 1372
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0, p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1373
    iput v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mX:I

    .line 1374
    iput-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mFlinging:Z

    .line 1375
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$AnimationRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 1376
    return-void
.end method
