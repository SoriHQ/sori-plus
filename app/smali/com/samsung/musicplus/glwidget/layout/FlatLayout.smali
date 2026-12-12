.class public Lcom/samsung/musicplus/glwidget/layout/FlatLayout;
.super Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;
.source "FlatLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;,
        Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;
    }
.end annotation


# static fields
.field private static final TRANSFOMRATION_TEXT:I = 0x1

.field private static final TRANSFORMATIONS_COUNT:I = 0x3

.field private static final TRANSFORMATION_ART:I = 0x0

.field private static final TRANSFORMATION_SHADOW:I = 0x2


# instance fields
.field private mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

.field private mAnimationRepaint:Ljava/lang/Runnable;

.field private volatile mBackgroundOpacityMask:Landroid/graphics/Bitmap;

.field private mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

.field private mCameraDistance:F

.field private mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

.field private mConverter:Lcom/samsung/musicplus/glwidget/utils/CoordConverter;

.field private mDistanceToProjection:F

.field private mDxK:F

.field private mFov:I

.field private mHasShadow:Z

.field private mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

.field private mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

.field private mMaxTiltedAngle:I

.field private mNeedRepositionSelected:Z

.field private mPAlbY:F

.field private mPAlbumSize:F

.field private mPAlbumSpacing:F

.field private mPHalfSizeSpacing:F

.field private mPSelectedX:F

.field private mPTextHeight:F

.field private mPTextY:F

.field private mPWidth:F

.field private mSAlbumSize:I

.field private mSAlbumSpacing:I

.field private mSTextHeight:I

.field private mScrollingEnabled:Z

.field private mSelectedModelIndex:I

.field private mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

.field private mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

.field private mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

.field private mVBO:Lcom/samsung/musicplus/glwidget/render/VBO;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GLHolder;Landroid/util/AttributeSet;)V
    .registers 8
    .param p1, "parent"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 188
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;-><init>(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)V

    .line 152
    new-instance v2, Lcom/samsung/musicplus/glwidget/utils/FrustumCamera;

    invoke-direct {v2}, Lcom/samsung/musicplus/glwidget/utils/FrustumCamera;-><init>()V

    iput-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    .line 170
    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSelectedModelIndex:I

    .line 448
    new-instance v2, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$1;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$1;-><init>(Lcom/samsung/musicplus/glwidget/layout/FlatLayout;)V

    iput-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAnimationRepaint:Ljava/lang/Runnable;

    .line 465
    iput-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mNeedRepositionSelected:Z

    .line 190
    const-string v2, "com.samsung.musicplus.glwidget.layout.FLayout"

    iput-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    .line 191
    new-instance v2, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {p1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    sget-object v4, Lcom/sec/android/app/music/R$styleable;->GLFlatGalleryView:[I

    invoke-virtual {v3, p2, v4, v1, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;-><init>(Landroid/content/res/TypedArray;)V

    iput-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    .line 193
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getScrollingFriction()F

    move-result v2

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setScrollingFriction(F)V

    .line 195
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getShadowBitmap()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_45

    :goto_42
    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mHasShadow:Z

    .line 196
    return-void

    :cond_45
    move v0, v1

    .line 195
    goto :goto_42
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/glwidget/layout/FlatLayout;)[Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/glwidget/layout/FlatLayout;)[Lcom/samsung/musicplus/glwidget/model/ViewModel;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    return-object v0
.end method

.method private assignReturnRotation(Lcom/samsung/musicplus/glwidget/model/AnimationModel;)Landroid/animation/AnimatorSet;
    .registers 5
    .param p1, "model"    # Lcom/samsung/musicplus/glwidget/model/AnimationModel;

    .prologue
    .line 847
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getTiltedReturnAnimation()I

    move-result v2

    invoke-static {v1, v2}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    check-cast v0, Landroid/animation/AnimatorSet;

    .line 849
    .local v0, "returnAnimation":Landroid/animation/AnimatorSet;
    invoke-virtual {p1, v0}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->setAnimation(Landroid/animation/AnimatorSet;)V

    .line 850
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->setupStartValues()V

    .line 851
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->setAnimationRepaint()V

    .line 852
    return-object v0
.end method

.method private assignReturnRotation()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 831
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->findTiltingAngle()F

    move-result v0

    .line 832
    .local v0, "angle":F
    cmpl-float v4, v0, v5

    if-eqz v4, :cond_31

    .line 833
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_a
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    array-length v4, v4

    if-ge v3, v4, :cond_31

    .line 834
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v2, v4, v3

    .line 835
    .local v2, "cur":Lcom/samsung/musicplus/glwidget/model/AnimationModel;
    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/model/Model;->getAngle()F

    move-result v4

    cmpl-float v4, v4, v5

    if-nez v4, :cond_1e

    .line 833
    :goto_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 838
    :cond_1e
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->assignReturnRotation(Lcom/samsung/musicplus/glwidget/model/AnimationModel;)Landroid/animation/AnimatorSet;

    move-result-object v1

    .line 839
    .local v1, "animation":Landroid/animation/AnimatorSet;
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    .line 840
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    aget-object v4, v4, v3

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->assignReturnRotation(Lcom/samsung/musicplus/glwidget/model/AnimationModel;)Landroid/animation/AnimatorSet;

    move-result-object v1

    .line 841
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_1b

    .line 844
    .end local v1    # "animation":Landroid/animation/AnimatorSet;
    .end local v2    # "cur":Lcom/samsung/musicplus/glwidget/model/AnimationModel;
    .end local v3    # "i":I
    :cond_31
    return-void
.end method

.method private createBackgroundOpacityMask()V
    .registers 11

    .prologue
    const/4 v8, 0x0

    .line 200
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v6, "createBackgroundOpacityMask"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    iget v6, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    sget-object v7, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 204
    .local v0, "bm":Landroid/graphics/Bitmap;
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v6, 0x2

    new-array v6, v6, [I

    fill-array-data v6, :array_60

    invoke-direct {v2, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 208
    .local v2, "gradient":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v8}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 209
    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSpacing:I

    div-int/lit8 v3, v5, 0x2

    .line 210
    .local v3, "gradientBound":I
    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    invoke-virtual {v2, v8, v8, v3, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 211
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 212
    .local v1, "canvas":Landroid/graphics/Canvas;
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 213
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 214
    .local v4, "paint":Landroid/graphics/Paint;
    const/high16 v5, -0x1000000

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 215
    new-instance v5, Landroid/graphics/RectF;

    int-to-float v6, v3

    const/4 v7, 0x0

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    int-to-float v8, v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    int-to-float v9, v9

    invoke-direct {v5, v6, v7, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 217
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    iget v6, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    int-to-float v6, v6

    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    int-to-float v7, v7

    invoke-virtual {v5, v6, v7}, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;->setViewportSize(FF)V

    .line 218
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    invoke-virtual {v5, v0}, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;->setQuadOpacityMaskTexture(Landroid/graphics/Bitmap;)V

    .line 221
    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mBackgroundOpacityMask:Landroid/graphics/Bitmap;

    .line 223
    return-void

    .line 204
    :array_60
    .array-data 4
        0x0
        -0x1000000
    .end array-data
.end method

.method private fillAlbumsArray(Landroid/view/LayoutInflater;I)V
    .registers 13
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "modelCount"    # I

    .prologue
    const/high16 v9, 0x40000000    # 2.0f

    const/4 v5, 0x2

    .line 258
    new-array v0, p2, [Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    .line 259
    new-array v0, p2, [Lcom/samsung/musicplus/glwidget/model/ViewModel;

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    .line 260
    new-instance v0, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getConverter()Lcom/samsung/musicplus/glwidget/utils/CoordConverter;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;-><init>(FLcom/samsung/musicplus/glwidget/utils/CoordConverter;[Lcom/samsung/musicplus/glwidget/model/AnimationModel;Landroid/view/LayoutInflater;I)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    .line 262
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    invoke-static {v0, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 263
    .local v8, "width":I
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSTextHeight:I

    invoke-static {v0, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 266
    .local v6, "height":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_28
    if-ge v7, p2, :cond_60

    .line 267
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    new-instance v1, Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    invoke-direct {v1}, Lcom/samsung/musicplus/glwidget/model/BitmapModel;-><init>()V

    aput-object v1, v0, v7

    .line 268
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v0, v0, v7

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    iget v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/glwidget/model/Model;->setSize(FF)V

    .line 270
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    new-instance v1, Lcom/samsung/musicplus/glwidget/model/ViewModel;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getTextLayout()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    invoke-direct {v1, v2, v8, v6}, Lcom/samsung/musicplus/glwidget/model/ViewModel;-><init>(Landroid/view/View;II)V

    aput-object v1, v0, v7

    .line 271
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    aget-object v0, v0, v7

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    iget v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPTextHeight:F

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/glwidget/model/Model;->setSize(FF)V

    .line 266
    add-int/lit8 v7, v7, 0x1

    goto :goto_28

    .line 274
    :cond_60
    new-instance v0, Lcom/samsung/musicplus/glwidget/model/Matrices;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p2}, Lcom/samsung/musicplus/glwidget/model/Matrices;-><init>(II)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    .line 276
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    const/4 v1, 0x0

    new-instance v2, Lcom/samsung/musicplus/glwidget/model/ModelMatrixUpdater;

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    invoke-direct {v2, v3}, Lcom/samsung/musicplus/glwidget/model/ModelMatrixUpdater;-><init>([Lcom/samsung/musicplus/glwidget/model/Model;)V

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/glwidget/model/Matrices;->setTransformation(ILcom/samsung/musicplus/glwidget/model/Matrices$MatrixUpdater;)V

    .line 278
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    const/4 v1, 0x1

    new-instance v2, Lcom/samsung/musicplus/glwidget/model/ModelMatrixUpdater;

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    invoke-direct {v2, v3}, Lcom/samsung/musicplus/glwidget/model/ModelMatrixUpdater;-><init>([Lcom/samsung/musicplus/glwidget/model/Model;)V

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/glwidget/model/Matrices;->setTransformation(ILcom/samsung/musicplus/glwidget/model/Matrices$MatrixUpdater;)V

    .line 280
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mHasShadow:Z

    if-eqz v0, :cond_98

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    if-eqz v0, :cond_98

    .line 281
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    new-instance v1, Lcom/samsung/musicplus/glwidget/model/ShadowMatrixUpdater;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    invoke-direct {v1, v2, v3}, Lcom/samsung/musicplus/glwidget/model/ShadowMatrixUpdater;-><init>([Lcom/samsung/musicplus/glwidget/model/Model;Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;)V

    invoke-virtual {v0, v5, v1}, Lcom/samsung/musicplus/glwidget/model/Matrices;->setTransformation(ILcom/samsung/musicplus/glwidget/model/Matrices$MatrixUpdater;)V

    .line 283
    :cond_98
    return-void
.end method

.method private findTiltingAngle()F
    .registers 7

    .prologue
    .line 475
    const/4 v4, 0x0

    .line 476
    .local v4, "res":F
    const/4 v3, 0x0

    .line 477
    .local v3, "j":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    array-length v5, v5

    if-ge v2, v5, :cond_1d

    .line 478
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v0, v5, v2

    .line 479
    .local v0, "c":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Model;->getAngle()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 480
    .local v1, "ca":F
    cmpl-float v5, v1, v4

    if-lez v5, :cond_1a

    .line 481
    move v4, v1

    .line 482
    move v3, v2

    .line 477
    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 485
    .end local v0    # "c":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    .end local v1    # "ca":F
    :cond_1d
    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v5, v5, v3

    invoke-virtual {v5}, Lcom/samsung/musicplus/glwidget/model/Model;->getAngle()F

    move-result v5

    return v5
.end method

.method private getPSize(I)F
    .registers 3
    .param p1, "screenSize"    # I

    .prologue
    .line 243
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConverter:Lcom/samsung/musicplus/glwidget/utils/CoordConverter;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/glwidget/utils/CoordConverter;->getPSize(I)F

    move-result v0

    return v0
.end method

.method private getSSize(F)I
    .registers 3
    .param p1, "pSize"    # F

    .prologue
    .line 253
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConverter:Lcom/samsung/musicplus/glwidget/utils/CoordConverter;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/glwidget/utils/CoordConverter;->getSSize(F)I

    move-result v0

    return v0
.end method

.method private positionView(IF)V
    .registers 6
    .param p1, "idx"    # I
    .param p2, "x"    # F

    .prologue
    const/4 v2, 0x0

    .line 286
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v0, v0, p1

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbY:F

    invoke-virtual {v0, p2, v1, v2}, Lcom/samsung/musicplus/glwidget/model/Model;->setPosition(FFF)V

    .line 287
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    aget-object v0, v0, p1

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPTextY:F

    invoke-virtual {v0, p2, v1, v2}, Lcom/samsung/musicplus/glwidget/model/Model;->setPosition(FFF)V

    .line 288
    return-void
.end method

.method private setAnimationRepaint()V
    .registers 3

    .prologue
    .line 470
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAnimationRepaint:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 471
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAnimationRepaint:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 472
    return-void
.end method


# virtual methods
.method protected animateToChild(I)V
    .registers 4
    .param p1, "adapterIndex"    # I

    .prologue
    .line 408
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setSelectedAdapterIndex(I)V

    .line 409
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->realignView()V

    .line 411
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(I)I

    move-result v0

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPSelectedX:F

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->positionView(IF)V

    .line 412
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->updateViewData()V

    .line 413
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->applyScroll(F)Z

    .line 414
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->requestRender()V

    .line 415
    return-void
.end method

.method protected convertDx(I)F
    .registers 4
    .param p1, "dx"    # I

    .prologue
    .line 763
    int-to-float v0, p1

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mDxK:F

    mul-float/2addr v0, v1

    return v0
.end method

.method public doGetAlbumArtForCoord([F[F)Landroid/graphics/Bitmap;
    .registers 16
    .param p1, "inCoord"    # [F
    .param p2, "outCoord"    # [F

    .prologue
    .line 800
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    div-int/lit8 v7, v7, 0x2

    int-to-float v7, v7

    const/4 v8, 0x1

    aget v8, p1, v8

    sub-float/2addr v7, v8

    float-to-int v7, v7

    invoke-direct {p0, v7}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v5

    .line 801
    .local v5, "pY":F
    const/4 v7, 0x0

    aget v7, p1, v7

    float-to-int v7, v7

    invoke-direct {p0, v7}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v4

    .line 804
    .local v4, "pX":F
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_17
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    array-length v7, v7

    if-ge v3, v7, :cond_b6

    .line 805
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v0, v7, v3

    .line 806
    .local v0, "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Model;->getWidth()F

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float v2, v7, v8

    .line 807
    .local v2, "halfWidth":F
    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Model;->getHeight()F

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float v1, v7, v8

    .line 808
    .local v1, "halfHeight":F
    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Model;->isVisible()Z

    move-result v7

    if-eqz v7, :cond_b2

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v7

    sub-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpg-float v7, v7, v2

    if-gez v7, :cond_b2

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Model;->getY()F

    move-result v7

    sub-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpg-float v7, v7, v1

    if-gez v7, :cond_b2

    .line 811
    const/4 v7, 0x0

    const/4 v8, 0x0

    aget v8, p1, v8

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v9

    iget v10, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v10, v11

    sub-float/2addr v9, v10

    invoke-direct {p0, v9}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getSSize(F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v8, v9

    aput v8, p2, v7

    .line 813
    const/4 v7, 0x1

    const/4 v8, 0x1

    aget v8, p1, v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    div-int/lit8 v9, v9, 0x2

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Model;->getY()F

    move-result v10

    iget v11, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v11, v12

    add-float/2addr v10, v11

    invoke-direct {p0, v10}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getSSize(F)I

    move-result v10

    sub-int/2addr v9, v10

    int-to-float v9, v9

    sub-float/2addr v8, v9

    aput v8, p2, v7

    .line 815
    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/BitmapModel;->getRenderableBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 817
    .local v6, "res":Landroid/graphics/Bitmap;
    if-nez v6, :cond_8d

    .line 818
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getDefaultAlbumArt()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 821
    :cond_8d
    const/4 v7, 0x0

    const/4 v8, 0x0

    aget v8, p2, v8

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v8, v9

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    int-to-float v9, v9

    div-float/2addr v8, v9

    float-to-int v8, v8

    int-to-float v8, v8

    aput v8, p2, v7

    .line 822
    const/4 v7, 0x1

    const/4 v8, 0x1

    aget v8, p2, v8

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v8, v9

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    int-to-float v9, v9

    div-float/2addr v8, v9

    float-to-int v8, v8

    int-to-float v8, v8

    aput v8, p2, v7

    .line 827
    .end local v0    # "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    .end local v1    # "halfHeight":F
    .end local v2    # "halfWidth":F
    .end local v6    # "res":Landroid/graphics/Bitmap;
    :goto_b1
    return-object v6

    .line 804
    .restart local v0    # "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    .restart local v1    # "halfHeight":F
    .restart local v2    # "halfWidth":F
    :cond_b2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_17

    .line 827
    .end local v0    # "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    .end local v1    # "halfHeight":F
    .end local v2    # "halfWidth":F
    :cond_b6
    const/4 v6, 0x0

    goto :goto_b1
.end method

.method protected getConverter()Lcom/samsung/musicplus/glwidget/utils/CoordConverter;
    .registers 2

    .prologue
    .line 227
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConverter:Lcom/samsung/musicplus/glwidget/utils/CoordConverter;

    return-object v0
.end method

.method protected getDebugState()Ljava/lang/String;
    .registers 6

    .prologue
    .line 768
    const-string v0, "SelectedAdapterIndex: %d mPSelectedX: %.2f ModelsCount: %d HalfModelWidth: %.2f ModelsState: %s"

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPSelectedX:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getModelsCount()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x3

    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSpacing:F

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x4

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    invoke-static {v3}, Lcom/samsung/musicplus/glwidget/model/ModelUtils;->getDebugState([Lcom/samsung/musicplus/glwidget/model/Model;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getMaxScrollWidth()F
    .registers 2

    .prologue
    .line 608
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    int-to-float v0, v0

    return v0
.end method

.method public getMaxSelectedDx()F
    .registers 2

    .prologue
    .line 956
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method protected getModelsCount()I
    .registers 2

    .prologue
    .line 490
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    if-eqz v0, :cond_8

    .line 491
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    array-length v0, v0

    .line 493
    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method protected getSelectedModelPosition()I
    .registers 2

    .prologue
    .line 498
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSelectedModelIndex:I

    return v0
.end method

.method protected handleOverScroll(FF)V
    .registers 15
    .param p1, "dx"    # F
    .param p2, "limitDelta"    # F

    .prologue
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    .line 522
    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v9}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getTiltedK()F

    move-result v4

    .line 523
    .local v4, "k":F
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->findTiltingAngle()F

    move-result v1

    .line 525
    .local v1, "angle":F
    cmpl-float v9, p2, v10

    if-eqz v9, :cond_1e

    .line 526
    div-float v9, p2, v4

    sub-float/2addr v1, v9

    .line 527
    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMaxTiltedAngle:I

    int-to-float v9, v9

    cmpl-float v9, v1, v9

    if-lez v9, :cond_47

    .line 528
    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMaxTiltedAngle:I

    int-to-float v1, v9

    .line 534
    :cond_1e
    :goto_1e
    cmpl-float v9, v1, v10

    if-eqz v9, :cond_46

    .line 536
    const/4 v7, -0x1

    .line 543
    .local v7, "tiltingIdx":I
    cmpl-float v9, p2, v10

    if-gtz v9, :cond_2b

    cmpl-float v9, p1, v10

    if-lez v9, :cond_54

    :cond_2b
    const/4 v5, 0x1

    .line 544
    .local v5, "max":Z
    :goto_2c
    if-eqz v5, :cond_56

    .line 545
    const/high16 v8, -0x40800000    # -1.0f

    .line 549
    .local v8, "x":F
    :goto_30
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_31
    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    array-length v9, v9

    if-ge v3, v9, :cond_43

    .line 550
    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v2, v9, v3

    .line 552
    .local v2, "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/model/Model;->getAngle()F

    move-result v9

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_5c

    .line 553
    move v7, v3

    .line 565
    .end local v2    # "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    :cond_43
    const/4 v9, -0x1

    if-ne v7, v9, :cond_8a

    .line 581
    .end local v3    # "i":I
    .end local v5    # "max":Z
    .end local v7    # "tiltingIdx":I
    .end local v8    # "x":F
    :cond_46
    :goto_46
    return-void

    .line 529
    :cond_47
    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMaxTiltedAngle:I

    neg-int v9, v9

    int-to-float v9, v9

    cmpg-float v9, v1, v9

    if-gez v9, :cond_1e

    .line 530
    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMaxTiltedAngle:I

    neg-int v9, v9

    int-to-float v1, v9

    goto :goto_1e

    .line 543
    .restart local v7    # "tiltingIdx":I
    :cond_54
    const/4 v5, 0x0

    goto :goto_2c

    .line 547
    .restart local v5    # "max":Z
    :cond_56
    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    add-int/lit8 v9, v9, 0x1

    int-to-float v8, v9

    .restart local v8    # "x":F
    goto :goto_30

    .line 557
    .restart local v2    # "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    .restart local v3    # "i":I
    :cond_5c
    if-nez v5, :cond_74

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/model/Model;->isVisible()Z

    move-result v9

    if-eqz v9, :cond_74

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v9

    cmpg-float v9, v9, v8

    if-gez v9, :cond_74

    .line 558
    move v7, v3

    .line 559
    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v8

    .line 549
    :cond_71
    :goto_71
    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    .line 560
    :cond_74
    if-eqz v5, :cond_71

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/model/Model;->isVisible()Z

    move-result v9

    if-eqz v9, :cond_71

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v9

    cmpl-float v9, v9, v8

    if-lez v9, :cond_71

    .line 561
    move v7, v3

    .line 562
    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v8

    goto :goto_71

    .line 570
    .end local v2    # "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    :cond_8a
    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v0, v9, v7

    .line 571
    .local v0, "album":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    invoke-virtual {v0, v1, v10, v11, v10}, Lcom/samsung/musicplus/glwidget/model/Model;->setRotation(FFFF)V

    .line 572
    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->cancelAnimation()V

    .line 573
    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    aget-object v6, v9, v7

    .line 574
    .local v6, "text":Lcom/samsung/musicplus/glwidget/model/ViewModel;
    invoke-virtual {v6, v1, v10, v11, v10}, Lcom/samsung/musicplus/glwidget/model/Model;->setRotation(FFFF)V

    .line 575
    invoke-virtual {v6}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->cancelAnimation()V

    .line 577
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->isTouched()Z

    move-result v9

    if-nez v9, :cond_46

    .line 578
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->assignReturnRotation()V

    goto :goto_46
.end method

.method protected limitScroll(F)F
    .registers 8
    .param p1, "dx"    # F

    .prologue
    const/4 v2, 0x0

    .line 585
    iget-boolean v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mScrollingEnabled:Z

    if-nez v3, :cond_7

    move v0, v2

    .line 603
    :cond_6
    :goto_6
    return v0

    .line 590
    :cond_7
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(I)I

    move-result v4

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v1

    .line 592
    .local v1, "selectedX":F
    cmpg-float v3, p1, v2

    if-gez v3, :cond_2e

    .line 593
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSpacing:F

    add-float/2addr v4, v5

    mul-float/2addr v3, v4

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPSelectedX:F

    sub-float/2addr v4, v1

    add-float v0, v3, v4

    .line 600
    .local v0, "maxPDx":F
    :goto_28
    cmpg-float v2, v0, v2

    if-gez v2, :cond_6

    .line 601
    const/4 v0, 0x0

    goto :goto_6

    .line 596
    .end local v0    # "maxPDx":F
    :cond_2e
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v3}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v4

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSpacing:F

    add-float/2addr v4, v5

    mul-float/2addr v3, v4

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPHalfSizeSpacing:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPWidth:F

    sub-float/2addr v4, v1

    sub-float v0, v3, v4

    .restart local v0    # "maxPDx":F
    goto :goto_28
.end method

.method protected onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 8
    .param p1, "notUsed"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    const/16 v5, 0xbe2

    .line 343
    const/16 v0, 0x4100

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    .line 345
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Matrices;->updateMatrices()V

    .line 347
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mVBO:Lcom/samsung/musicplus/glwidget/render/VBO;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/render/VBO;->bind()V

    .line 349
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 351
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mHasShadow:Z

    if-eqz v0, :cond_32

    .line 352
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/utils/Camera;->getMatrix()[F

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/glwidget/model/Matrices;->getMatrices(I)[F

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    invoke-virtual {v4}, Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;->renderBitmap([F[F[Lcom/samsung/musicplus/glwidget/render/Renderable;Landroid/graphics/Bitmap;)V

    .line 356
    :cond_32
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/utils/Camera;->getMatrix()[F

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/glwidget/model/Matrices;->getMatrices(I)[F

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;->renderBitmaps([F[F[Lcom/samsung/musicplus/glwidget/render/RenderableBitmap;)V

    .line 358
    invoke-static {v5}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 360
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/utils/Camera;->getMatrix()[F

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/glwidget/model/Matrices;->getMatrices(I)[F

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;->renderBitmaps([F[F[Lcom/samsung/musicplus/glwidget/render/RenderableBitmap;)V

    .line 363
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;->render(Lcom/samsung/musicplus/glwidget/utils/Camera;Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;)V

    .line 365
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/model/ModelUtils;->resetModified([Lcom/samsung/musicplus/glwidget/model/Model;)V

    .line 366
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/model/ModelUtils;->resetModified([Lcom/samsung/musicplus/glwidget/model/Model;)V

    .line 373
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mBackgroundOpacityMask:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_7c

    .line 374
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mBackgroundOpacityMask:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 375
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mBackgroundOpacityMask:Landroid/graphics/Bitmap;

    .line 377
    :cond_7c
    return-void
.end method

.method protected onSingleTap(FF)Z
    .registers 15
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    const/high16 v11, 0x40000000    # 2.0f

    const/4 v10, 0x0

    .line 420
    const/high16 v8, 0x3f000000    # 0.5f

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    int-to-float v9, v9

    mul-float/2addr v8, v9

    sub-float/2addr v8, p2

    float-to-int v8, v8

    invoke-direct {p0, v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v6

    .line 421
    .local v6, "pY":F
    float-to-int v8, p1

    invoke-direct {p0, v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v5

    .line 424
    .local v5, "pX":F
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_15
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    array-length v8, v8

    if-ge v4, v8, :cond_87

    .line 425
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v1, v8, v4

    .line 426
    .local v1, "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->getWidth()F

    move-result v8

    div-float v3, v8, v11

    .line 427
    .local v3, "halfWidth":F
    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->getHeight()F

    move-result v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPTextHeight:F

    add-float/2addr v8, v9

    div-float v2, v8, v11

    .line 428
    .local v2, "halfHeight":F
    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->isVisible()Z

    move-result v8

    if-eqz v8, :cond_89

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v8

    sub-float/2addr v8, v5

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v3

    if-gez v8, :cond_89

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->getY()F

    move-result v8

    sub-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v2

    if-gez v8, :cond_89

    .line 430
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->getAdapterIndex()I

    move-result v9

    invoke-virtual {v8, v9}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->fireOnItemClick(I)V

    .line 431
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getClickAnimation()I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_87

    .line 432
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v8}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v8

    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v9}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getClickAnimation()I

    move-result v9

    invoke-static {v8, v9}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    check-cast v0, Landroid/animation/AnimatorSet;

    .line 434
    .local v0, "click":Landroid/animation/AnimatorSet;
    invoke-virtual {v1, v10}, Lcom/samsung/musicplus/glwidget/model/Model;->setAngle(F)V

    .line 435
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    aget-object v7, v8, v4

    .line 436
    .local v7, "text":Lcom/samsung/musicplus/glwidget/model/ViewModel;
    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->cancelAnimation()V

    .line 437
    invoke-virtual {v7, v10}, Lcom/samsung/musicplus/glwidget/model/Model;->setAngle(F)V

    .line 438
    invoke-virtual {v1, v0}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->setAnimation(Landroid/animation/AnimatorSet;)V

    .line 439
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 440
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->setAnimationRepaint()V

    .line 445
    .end local v0    # "click":Landroid/animation/AnimatorSet;
    .end local v1    # "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    .end local v2    # "halfHeight":F
    .end local v3    # "halfWidth":F
    .end local v7    # "text":Lcom/samsung/musicplus/glwidget/model/ViewModel;
    :cond_87
    const/4 v8, 0x1

    return v8

    .line 424
    .restart local v1    # "cur":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    .restart local v2    # "halfHeight":F
    .restart local v3    # "halfWidth":F
    :cond_89
    add-int/lit8 v4, v4, 0x1

    goto :goto_15
.end method

.method protected onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .registers 10
    .param p1, "notUsed"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    const/4 v6, 0x1

    const/high16 v5, 0x437f0000    # 255.0f

    .line 323
    iput-boolean v6, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSurfaceRecreated:Z

    .line 325
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getBackgroundColor()I

    move-result v0

    .line 327
    .local v0, "color":I
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v5

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v5

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v5

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v5

    invoke-static {v1, v2, v3, v4}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 330
    new-instance v1, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "QuadOpacityMask"

    aput-object v5, v3, v4

    invoke-direct {v1, v2, v3}, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    .line 334
    const/16 v1, 0xb71

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 335
    const/16 v1, 0x203

    invoke-static {v1}, Landroid/opengl/GLES20;->glDepthFunc(I)V

    .line 336
    const/16 v1, 0x302

    const/16 v2, 0x303

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBlendFunc(II)V

    .line 338
    new-instance v1, Lcom/samsung/musicplus/glwidget/render/VBO;

    sget-object v2, Lcom/samsung/musicplus/glwidget/render/Meshes;->TexturedRectangle:[F

    invoke-direct {v1, v2}, Lcom/samsung/musicplus/glwidget/render/VBO;-><init>([F)V

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mVBO:Lcom/samsung/musicplus/glwidget/render/VBO;

    .line 339
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 509
    iget-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAligned:Z

    if-nez v1, :cond_6

    .line 510
    const/4 v0, 0x0

    .line 516
    :cond_5
    :goto_5
    return v0

    .line 512
    :cond_6
    invoke-super {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 513
    .local v0, "res":Z
    iget-boolean v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mTouched:Z

    if-nez v1, :cond_5

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMaxTiltedAngle:I

    if-lez v1, :cond_5

    .line 514
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->assignReturnRotation()V

    goto :goto_5
.end method

.method protected positionSelectedView(F)Z
    .registers 8
    .param p1, "dx"    # F

    .prologue
    const/4 v2, 0x0

    .line 613
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(I)I

    move-result v0

    .line 614
    .local v0, "index":I
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v3

    sub-float v1, v3, p1

    .line 615
    .local v1, "x":F
    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->positionView(IF)V

    .line 616
    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPSelectedX:F

    sub-float v3, v1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSpacing:F

    add-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2a

    const/4 v2, 0x1

    :cond_2a
    return v2
.end method

.method protected positionView(IIIIF)V
    .registers 13
    .param p1, "dir"    # I
    .param p2, "position"    # I
    .param p3, "prevIndex"    # I
    .param p4, "index"    # I
    .param p5, "dx"    # F

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    .line 621
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v4, v4, p4

    invoke-virtual {v4}, Lcom/samsung/musicplus/glwidget/model/Model;->getAngle()F

    move-result v0

    .line 622
    .local v0, "angle":F
    cmpl-float v4, v0, v5

    if-eqz v4, :cond_33

    .line 623
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v4}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getTiltedK()F

    move-result v1

    .line 624
    .local v1, "k":F
    cmpl-float v4, v0, v5

    if-lez v4, :cond_48

    .line 625
    div-float v4, p5, v1

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    sub-float/2addr v0, v4

    .line 626
    cmpg-float v4, v0, v5

    if-gez v4, :cond_25

    .line 627
    const/4 v0, 0x0

    .line 635
    :cond_25
    :goto_25
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v4, v4, p4

    invoke-virtual {v4, v0, v5, v6, v5}, Lcom/samsung/musicplus/glwidget/model/Model;->setRotation(FFFF)V

    .line 636
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    aget-object v4, v4, p4

    invoke-virtual {v4, v0, v5, v6, v5}, Lcom/samsung/musicplus/glwidget/model/Model;->setRotation(FFFF)V

    .line 639
    .end local v1    # "k":F
    :cond_33
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v4, v4, p3

    invoke-virtual {v4}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v2

    .line 640
    .local v2, "prevX":F
    int-to-float v4, p1

    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    iget v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSpacing:F

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    add-float v3, v2, v4

    .line 641
    .local v3, "x":F
    invoke-direct {p0, p4, v3}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->positionView(IF)V

    .line 642
    return-void

    .line 629
    .end local v2    # "prevX":F
    .end local v3    # "x":F
    .restart local v1    # "k":F
    :cond_48
    cmpg-float v4, v0, v5

    if-gez v4, :cond_25

    .line 630
    div-float v4, p5, v1

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    add-float/2addr v0, v4

    .line 631
    cmpl-float v4, v0, v5

    if-lez v4, :cond_25

    .line 632
    const/4 v0, 0x0

    goto :goto_25
.end method

.method protected realignView()V
    .registers 14

    .prologue
    .line 647
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v9, "realignView"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    if-nez v8, :cond_1a3

    const/4 v2, 0x1

    .line 652
    .local v2, "initialAllign":Z
    :goto_c
    const/16 v8, 0xf

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mFov:I

    .line 654
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mFov:I

    int-to-float v9, v9

    invoke-static {v8, v9}, Lcom/samsung/musicplus/glwidget/utils/FrustumCamera;->getCameraDistance(IF)F

    move-result v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCameraDistance:F

    .line 657
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getAlbumSize()I

    move-result v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    .line 659
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    mul-int/lit8 v8, v8, 0x2

    int-to-float v8, v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mDistanceToProjection:F

    .line 661
    new-instance v8, Lcom/samsung/musicplus/glwidget/utils/CoordConverter$PerspectiveConverter;

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCameraDistance:F

    iget v10, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mDistanceToProjection:F

    iget v11, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mFov:I

    int-to-float v11, v11

    invoke-direct {v8, v9, v10, v11}, Lcom/samsung/musicplus/glwidget/utils/CoordConverter$PerspectiveConverter;-><init>(FFF)V

    iput-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConverter:Lcom/samsung/musicplus/glwidget/utils/CoordConverter;

    .line 663
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    invoke-direct {p0, v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    .line 666
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getAlbumSpacing()I

    move-result v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSpacing:I

    .line 668
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSpacing:I

    invoke-direct {p0, v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSpacing:F

    .line 670
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getMaxTiltedAngle()I

    move-result v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMaxTiltedAngle:I

    .line 672
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v8}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 675
    .local v1, "inflater":Landroid/view/LayoutInflater;
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getTextLayout()I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v1, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/view/ViewGroup;

    .line 679
    .local v7, "view":Landroid/view/ViewGroup;
    new-instance v8, Landroid/view/ViewGroup$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 682
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v8, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static {v9, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    invoke-virtual {v7, v8, v9}, Landroid/view/View;->measure(II)V

    .line 686
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSTextHeight:I

    .line 688
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSTextHeight:I

    invoke-direct {p0, v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPTextHeight:F

    .line 691
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPTextHeight:F

    add-float v0, v8, v9

    .line 694
    .local v0, "fullModelHeight":F
    const/high16 v8, 0x40000000    # 2.0f

    div-float v6, v0, v8

    .line 696
    .local v6, "pModelTopY":F
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    sub-float v8, v6, v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbY:F

    .line 698
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    sub-float v8, v6, v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPTextHeight:F

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v9, v10

    sub-float/2addr v8, v9

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPTextY:F

    .line 701
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    iget v10, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSpacing:I

    add-int/2addr v9, v10

    div-int/2addr v8, v9

    add-int/lit8 v3, v8, 0x3

    .line 703
    .local v3, "modelCount":I
    iget-boolean v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mHasShadow:Z

    if-eqz v8, :cond_e4

    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    if-nez v8, :cond_e4

    .line 705
    new-instance v8, Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v9}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    iget-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;

    invoke-virtual {v10}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$Config;->getShadowBitmap()I

    move-result v10

    invoke-static {v9, v10}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-direct {v8, v9}, Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    .line 708
    :cond_e4
    const/4 v5, 0x0

    .line 709
    .local v5, "oldModelCount":I
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    if-eqz v8, :cond_ec

    .line 710
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    array-length v5, v8

    .line 714
    :cond_ec
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    if-eqz v8, :cond_f5

    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    array-length v8, v8

    if-eq v8, v3, :cond_f8

    .line 715
    :cond_f5
    invoke-direct {p0, v1, v3}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->fillAlbumsArray(Landroid/view/LayoutInflater;I)V

    .line 718
    :cond_f8
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    div-int/lit8 v9, v9, 0x2

    invoke-direct {p0, v9}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v9

    const/4 v10, 0x0

    iget v11, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCameraDistance:F

    iget v12, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mDistanceToProjection:F

    add-float/2addr v11, v12

    invoke-virtual {v8, v9, v10, v11}, Lcom/samsung/musicplus/glwidget/utils/Camera;->setPosition(FFF)V

    .line 719
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    div-int/lit8 v9, v9, 0x2

    invoke-direct {p0, v9}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {v8, v9, v10, v11}, Lcom/samsung/musicplus/glwidget/utils/Camera;->setLookAt(FFF)V

    .line 720
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCameraDistance:F

    iget v10, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCameraDistance:F

    const/high16 v11, 0x40000000    # 2.0f

    iget v12, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mDistanceToProjection:F

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    invoke-virtual {v8, v9, v10}, Lcom/samsung/musicplus/glwidget/utils/Camera;->setDistance(FF)V

    .line 721
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    int-to-float v9, v9

    iget v10, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mHeight:I

    int-to-float v10, v10

    invoke-virtual {v8, v9, v10}, Lcom/samsung/musicplus/glwidget/utils/Camera;->setViewport(FF)V

    .line 723
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    invoke-direct {p0, v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v8

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPWidth:F

    .line 724
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSpacing:F

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v9, v10

    add-float/2addr v8, v9

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPHalfSizeSpacing:F

    .line 727
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPWidth:F

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPHalfSizeSpacing:F

    cmpl-float v8, v8, v9

    if-lez v8, :cond_1a6

    .line 728
    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPHalfSizeSpacing:F

    .line 738
    .local v4, "newPSelectedX":F
    :goto_150
    if-ne v5, v3, :cond_15c

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPSelectedX:F

    cmpl-float v8, v4, v8

    if-nez v8, :cond_15c

    iget-boolean v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mNeedRepositionSelected:Z

    if-eqz v8, :cond_164

    .line 740
    :cond_15c
    const/4 v8, 0x0

    invoke-virtual {p0, v8}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->relIndex(I)I

    move-result v8

    invoke-direct {p0, v8, v4}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->positionView(IF)V

    .line 742
    :cond_164
    const/4 v8, 0x0

    iput-boolean v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mNeedRepositionSelected:Z

    .line 744
    iput v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPSelectedX:F

    .line 747
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v8}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    iget v10, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    iget v11, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSpacing:I

    add-int/2addr v10, v11

    div-int/2addr v9, v10

    if-le v8, v9, :cond_1ad

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mSAlbumSize:I

    div-int/lit8 v9, v9, 0x2

    if-le v8, v9, :cond_1ad

    const/4 v8, 0x1

    :goto_182
    iput-boolean v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mScrollingEnabled:Z

    .line 749
    const/16 v8, 0xa

    invoke-direct {p0, v8}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v8

    const/high16 v9, 0x41200000    # 10.0f

    div-float/2addr v8, v9

    iput v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mDxK:F

    .line 751
    if-nez v2, :cond_195

    iget-boolean v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSurfaceRecreated:Z

    if-eqz v8, :cond_198

    .line 752
    :cond_195
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->createBackgroundOpacityMask()V

    .line 754
    :cond_198
    const/4 v8, 0x0

    iput-boolean v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mSurfaceRecreated:Z

    .line 757
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    const-string v9, "realignView end"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 759
    return-void

    .line 650
    .end local v0    # "fullModelHeight":F
    .end local v1    # "inflater":Landroid/view/LayoutInflater;
    .end local v2    # "initialAllign":Z
    .end local v3    # "modelCount":I
    .end local v4    # "newPSelectedX":F
    .end local v5    # "oldModelCount":I
    .end local v6    # "pModelTopY":F
    .end local v7    # "view":Landroid/view/ViewGroup;
    :cond_1a3
    const/4 v2, 0x0

    goto/16 :goto_c

    .line 730
    .restart local v0    # "fullModelHeight":F
    .restart local v1    # "inflater":Landroid/view/LayoutInflater;
    .restart local v2    # "initialAllign":Z
    .restart local v3    # "modelCount":I
    .restart local v5    # "oldModelCount":I
    .restart local v6    # "pModelTopY":F
    .restart local v7    # "view":Landroid/view/ViewGroup;
    :cond_1a6
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPHalfSizeSpacing:F

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPWidth:F

    sub-float v4, v8, v9

    .restart local v4    # "newPSelectedX":F
    goto :goto_150

    .line 747
    :cond_1ad
    const/4 v8, 0x0

    goto :goto_182
.end method

.method public setAdapter(Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;)V
    .registers 7
    .param p1, "adapter"    # Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    .prologue
    .line 780
    iget-boolean v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAligned:Z

    if-eqz v2, :cond_7b

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v2, :cond_7b

    if-eqz p1, :cond_7b

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v2

    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v3

    if-le v2, v3, :cond_7b

    .line 781
    iget v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSize:F

    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mPAlbumSpacing:F

    add-float/2addr v2, v3

    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mWidth:I

    invoke-direct {p0, v3}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->getPSize(I)F

    move-result v3

    div-float/2addr v2, v3

    float-to-int v2, v2

    add-int/lit8 v1, v2, 0x1

    .line 783
    .local v1, "visibleViews":I
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setAdapter check limit position visibleViews: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 785
    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v2

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v3

    sub-int/2addr v2, v3

    if-gt v2, v1, :cond_78

    .line 786
    invoke-interface {p1}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v2

    sub-int/2addr v2, v1

    add-int/lit8 v0, v2, 0x1

    .line 788
    .local v0, "newPosition":I
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setAdapter update position from: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->getSelection()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " to: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setSelectedAdapterIndex(I)V

    .line 792
    .end local v0    # "newPosition":I
    :cond_78
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mNeedRepositionSelected:Z

    .line 794
    .end local v1    # "visibleViews":I
    :cond_7b
    invoke-super {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setAdapter(Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;)V

    .line 795
    return-void
.end method

.method protected setModelVisible(IZ)V
    .registers 4
    .param p1, "viewIndex"    # I
    .param p2, "visible"    # Z

    .prologue
    .line 503
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v0, v0, p1

    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/glwidget/model/Model;->setVisibility(Z)V

    .line 504
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    aget-object v0, v0, p1

    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/glwidget/model/Model;->setVisibility(Z)V

    .line 505
    return-void
.end method

.method public setSelection(I)V
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 232
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mNeedRepositionSelected:Z

    .line 233
    invoke-super {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setSelection(I)V

    .line 234
    return-void
.end method

.method protected updateItemData(II)V
    .registers 12
    .param p1, "viewIndex"    # I
    .param p2, "adapterIndex"    # I

    .prologue
    .line 381
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-interface {v6, v7, p2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getAlbArtUri(Landroid/content/Context;I)Landroid/net/Uri;

    move-result-object v5

    .line 382
    .local v5, "uri":Landroid/net/Uri;
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    aget-object v0, v6, p1

    .line 383
    .local v0, "a":Lcom/samsung/musicplus/glwidget/model/BitmapModel;
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mTexts:[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    aget-object v4, v6, p1

    .line 384
    .local v4, "t":Lcom/samsung/musicplus/glwidget/model/ViewModel;
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v4}, Lcom/samsung/musicplus/glwidget/model/ViewModel;->getView()Landroid/view/View;

    move-result-object v8

    invoke-interface {v6, v7, v8, p2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->bindView(Landroid/content/Context;Landroid/view/View;I)V

    .line 386
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-interface {v6, v7, p2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getMarkerViewCount(Landroid/content/Context;I)I

    move-result v2

    .line 387
    .local v2, "markersCount":I
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v7

    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    invoke-virtual {v8, v2}, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;->getBindMarkers(I)[Lcom/samsung/musicplus/glwidget/GLGalleryView$MarkerViewInfo;

    move-result-object v8

    invoke-interface {v6, v7, p2, v8}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->updateMarkerViews(Landroid/content/Context;I[Lcom/samsung/musicplus/glwidget/GLGalleryView$MarkerViewInfo;)V

    .line 388
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    invoke-virtual {v6, p1, v2}, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;->updateMakers(II)V

    .line 390
    invoke-virtual {v4}, Lcom/samsung/musicplus/glwidget/model/ViewModel;->invalidate()V

    .line 391
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    move-result-object v6

    invoke-virtual {v6, v5}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 392
    .local v1, "bm":Landroid/graphics/Bitmap;
    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->setAdapterIndex(I)V

    .line 393
    if-eqz v1, :cond_5d

    .line 394
    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/glwidget/model/BitmapModel;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 395
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->setPublisher(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    .line 404
    :goto_5c
    return-void

    .line 397
    :cond_5d
    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/BitmapModel;->getRenderableBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    if-nez v6, :cond_6c

    .line 398
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v6}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getDefaultAlbumArt()Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/samsung/musicplus/glwidget/model/BitmapModel;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 400
    :cond_6c
    new-instance v3, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;

    invoke-direct {v3, p0, p2, v0}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$AlbArtPublisher;-><init>(Lcom/samsung/musicplus/glwidget/layout/FlatLayout;ILcom/samsung/musicplus/glwidget/model/BitmapModel;)V

    .line 401
    .local v3, "publisher":Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;
    invoke-virtual {v0, v3}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->setPublisher(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    .line 402
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    move-result-object v6

    invoke-virtual {v6, v5, v3}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->loadBitmap(Landroid/net/Uri;Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    goto :goto_5c
.end method
