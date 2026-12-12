.class public Lcom/samsung/musicplus/glwidget/utils/OrthoCamera;
.super Lcom/samsung/musicplus/glwidget/utils/Camera;
.source "OrthoCamera.java"


# instance fields
.field private mProjMatrix:[F

.field private mViewMatrix:[F


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/16 v1, 0x10

    .line 6
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/utils/Camera;-><init>()V

    .line 8
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/utils/OrthoCamera;->mProjMatrix:[F

    .line 10
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/utils/OrthoCamera;->mViewMatrix:[F

    return-void
.end method


# virtual methods
.method public doGetMatrix([F)V
    .registers 13
    .param p1, "matrix"    # [F

    .prologue
    const/4 v8, 0x0

    const/4 v1, 0x0

    .line 14
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/utils/OrthoCamera;->mProjMatrix:[F

    iget v2, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mLeft:F

    iget v3, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mRight:F

    iget v4, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mBottom:F

    iget v5, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mTop:F

    iget v6, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mNear:F

    iget v7, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mFar:F

    invoke-static/range {v0 .. v7}, Landroid/opengl/Matrix;->orthoM([FIFFFFFF)V

    .line 16
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/utils/OrthoCamera;->mViewMatrix:[F

    iget v2, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mX:F

    iget v3, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mY:F

    iget v4, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mZ:F

    iget v5, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mLookX:F

    iget v6, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mLookY:F

    iget v7, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mLookZ:F

    const/high16 v9, 0x3f800000    # 1.0f

    move v10, v8

    invoke-static/range {v0 .. v10}, Landroid/opengl/Matrix;->setLookAtM([FIFFFFFFFFF)V

    .line 18
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/utils/OrthoCamera;->mProjMatrix:[F

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/utils/OrthoCamera;->mViewMatrix:[F

    move-object v0, p1

    move v3, v1

    move v5, v1

    invoke-static/range {v0 .. v5}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 20
    iput-boolean v1, p0, Lcom/samsung/musicplus/glwidget/utils/Camera;->mNeedUpdateMatrix:Z

    .line 21
    return-void
.end method
