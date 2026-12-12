.class public Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;
.super Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;
.source "FlatResizeLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;,
        Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;
    }
.end annotation


# static fields
.field private static final ART_LAYER:I = 0x0

.field private static final NOT_SELECTED_Z:F = 2000.0f

.field private static final SELECTED_Z:F = 2200.0f

.field private static final TEXT_LAYER:I = 0x1

.field private static final TRANSFORMATIONS_COUNT:I = 0x2

.field private static final TRANSFORMATION_ART:I = 0x0

.field private static final TRANSFORMATION_SHADOW:I = 0x1


# instance fields
.field private mAlbOpK:F

.field private mAlbOpacity:F

.field private mAlbSize:I

.field private mAlbSpacing:I

.field private mAlbSpacingAdditional:I

.field private mAlbTextOpK:F

.field private mAlbY:I

.field private mAlbumSpacingK:F

.field private mAlbumTexts:[Lcom/samsung/musicplus/glwidget/render/BitmapView;

.field private mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

.field private mAnimK:F

.field private mAnimLeft:I

.field private mAnimRight:I

.field private mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

.field private mCenterX:I

.field private mCenterY:I

.field private mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

.field private mHasShadow:Z

.field private mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

.field private mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

.field private mMaxScrollWidth:I

.field private mMaxSelectedDx:F

.field private mModelsVBO:Lcom/samsung/musicplus/glwidget/render/VBO;

.field private mSelHeight:I

.field private mSelWidth:I

.field private mSelectedModelIndex:I

.field private mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

.field private mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GLHolder;Landroid/util/AttributeSet;)V
    .registers 7
    .param p1, "parent"    # Lcom/samsung/musicplus/glwidget/layout/GLHolder;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;-><init>(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)V

    .line 90
    new-instance v1, Lcom/samsung/musicplus/glwidget/utils/OrthoCamera;

    invoke-direct {v1}, Lcom/samsung/musicplus/glwidget/utils/OrthoCamera;-><init>()V

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    .line 107
    const-string v1, "com.samsung.musicplus.glwidget.layout.FRLayout"

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->LOG_TAG:Ljava/lang/String;

    .line 108
    new-instance v1, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {p1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    sget-object v3, Lcom/sec/android/app/music/R$styleable;->GLFlatResizeGalleryView:[I

    invoke-virtual {v2, p2, v3, v0, v0}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;-><init>(Landroid/content/res/TypedArray;)V

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    .line 110
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getScrollingFriction()F

    move-result v1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->setScrollingFriction(F)V

    .line 112
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getShadowBitmap()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_37

    const/4 v0, 0x1

    :cond_37
    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHasShadow:Z

    .line 113
    return-void
.end method

.method private fillAlbumsArray(I)V
    .registers 13
    .param p1, "albumsCount"    # I

    .prologue
    const/4 v10, 0x0

    const/4 v5, 0x2

    const/4 v9, 0x1

    .line 117
    const/4 v7, 0x2

    .line 118
    .local v7, "layersCount":I
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getTextLayout()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_e

    .line 119
    const/4 v7, 0x1

    .line 122
    :cond_e
    div-int/lit8 v0, p1, 0x2

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelectedModelIndex:I

    .line 124
    if-le v7, v9, :cond_3e

    .line 125
    new-array v0, p1, [Lcom/samsung/musicplus/glwidget/render/BitmapView;

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbumTexts:[Lcom/samsung/musicplus/glwidget/render/BitmapView;

    .line 130
    :goto_18
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    .line 132
    .local v4, "inflater":Landroid/view/LayoutInflater;
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    array-length v0, v0

    if-eq v0, p1, :cond_41

    .line 133
    :cond_2b
    new-array v0, p1, [Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    .line 134
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_30
    if-ge v6, p1, :cond_41

    .line 135
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    new-instance v1, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    invoke-direct {v1, v7}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;-><init>(I)V

    aput-object v1, v0, v6

    .line 134
    add-int/lit8 v6, v6, 0x1

    goto :goto_30

    .line 127
    .end local v4    # "inflater":Landroid/view/LayoutInflater;
    .end local v6    # "i":I
    :cond_3e
    iput-object v10, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbumTexts:[Lcom/samsung/musicplus/glwidget/render/BitmapView;

    goto :goto_18

    .line 139
    .restart local v4    # "inflater":Landroid/view/LayoutInflater;
    :cond_41
    new-instance v0, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelHeight:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->getConverter()Lcom/samsung/musicplus/glwidget/utils/CoordConverter;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;-><init>(FLcom/samsung/musicplus/glwidget/utils/CoordConverter;[Lcom/samsung/musicplus/glwidget/model/AnimationModel;Landroid/view/LayoutInflater;I)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    .line 141
    if-le v7, v9, :cond_77

    .line 142
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelHeight:I

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 144
    .local v8, "size":I
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_5c
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    array-length v0, v0

    if-ge v6, v0, :cond_77

    .line 145
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbumTexts:[Lcom/samsung/musicplus/glwidget/render/BitmapView;

    new-instance v1, Lcom/samsung/musicplus/glwidget/render/BitmapView;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getTextLayout()I

    move-result v2

    invoke-virtual {v4, v2, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    invoke-direct {v1, v2, v8, v8}, Lcom/samsung/musicplus/glwidget/render/BitmapView;-><init>(Landroid/view/View;II)V

    aput-object v1, v0, v6

    .line 144
    add-int/lit8 v6, v6, 0x1

    goto :goto_5c

    .line 150
    .end local v6    # "i":I
    .end local v8    # "size":I
    :cond_77
    new-instance v0, Lcom/samsung/musicplus/glwidget/model/Matrices;

    invoke-direct {v0, v5, p1}, Lcom/samsung/musicplus/glwidget/model/Matrices;-><init>(II)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    .line 151
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    const/4 v1, 0x0

    new-instance v2, Lcom/samsung/musicplus/glwidget/model/ModelMatrixUpdater;

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    invoke-direct {v2, v3}, Lcom/samsung/musicplus/glwidget/model/ModelMatrixUpdater;-><init>([Lcom/samsung/musicplus/glwidget/model/Model;)V

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/glwidget/model/Matrices;->setTransformation(ILcom/samsung/musicplus/glwidget/model/Matrices$MatrixUpdater;)V

    .line 153
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHasShadow:Z

    if-eqz v0, :cond_a1

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    if-eqz v0, :cond_a1

    .line 154
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    new-instance v1, Lcom/samsung/musicplus/glwidget/model/ShadowMatrixUpdater;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    invoke-direct {v1, v2, v3}, Lcom/samsung/musicplus/glwidget/model/ShadowMatrixUpdater;-><init>([Lcom/samsung/musicplus/glwidget/model/Model;Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;)V

    invoke-virtual {v0, v9, v1}, Lcom/samsung/musicplus/glwidget/model/Matrices;->setTransformation(ILcom/samsung/musicplus/glwidget/model/Matrices$MatrixUpdater;)V

    .line 156
    :cond_a1
    return-void
.end method

.method private resizeAnimated(IF)Z
    .registers 16
    .param p1, "idx"    # I
    .param p2, "dx"    # F

    .prologue
    const/high16 v12, 0x40000000    # 2.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v5, 0x1

    .line 628
    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    aget-object v3, v8, p1

    .line 629
    .local v3, "model":Lcom/samsung/musicplus/glwidget/model/BitmapsModel;
    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getX()F

    move-result v8

    sub-float v6, v8, p2

    .line 630
    .local v6, "x":F
    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getHeight()F

    move-result v2

    .line 631
    .local v2, "height":F
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimLeft:I

    int-to-float v8, v8

    cmpl-float v8, v6, v8

    if-ltz v8, :cond_82

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimRight:I

    int-to-float v8, v8

    cmpg-float v8, v6, v8

    if-gtz v8, :cond_82

    move v4, v5

    .line 632
    .local v4, "needScale":Z
    :goto_23
    if-eqz v4, :cond_98

    .line 634
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    int-to-float v8, v8

    cmpg-float v8, v6, v8

    if-gez v8, :cond_84

    .line 635
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    int-to-float v8, v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimK:F

    iget v10, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimLeft:I

    int-to-float v10, v10

    sub-float v10, v6, v10

    mul-float/2addr v9, v10

    mul-float/2addr v9, v12

    add-float v2, v8, v9

    .line 636
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimLeft:I

    int-to-float v8, v8

    sub-float v1, v6, v8

    .line 641
    .local v1, "dAlbOp":F
    :goto_3f
    invoke-virtual {v3, v2, v2}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setSize(FF)V

    .line 642
    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getAlphas()[F

    move-result-object v0

    .line 643
    .local v0, "alphas":[F
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbOpK:F

    mul-float/2addr v8, v1

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbOpacity:F

    add-float/2addr v8, v9

    aput v8, v0, v7

    .line 644
    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getLayersCount()I

    move-result v8

    if-le v8, v5, :cond_61

    .line 645
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    int-to-float v8, v8

    sub-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbTextOpK:F

    mul-float/2addr v8, v9

    aput v8, v0, v5

    .line 655
    .end local v1    # "dAlbOp":F
    :cond_61
    :goto_61
    invoke-virtual {v3, v6}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setX(F)V

    .line 656
    const/high16 v8, 0x44fa0000    # 2000.0f

    invoke-virtual {v3, v8}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setZ(F)V

    .line 657
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    int-to-float v8, v8

    sub-float v8, v6, v8

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    sub-float/2addr v8, v11

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMaxSelectedDx:F

    cmpg-float v8, v8, v9

    if-gtz v8, :cond_b2

    .line 658
    .local v5, "selected":Z
    :goto_79
    if-eqz v5, :cond_81

    .line 659
    const v7, 0x45098000    # 2200.0f

    invoke-virtual {v3, v7}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setZ(F)V

    .line 661
    :cond_81
    return v5

    .end local v0    # "alphas":[F
    .end local v4    # "needScale":Z
    .end local v5    # "selected":Z
    :cond_82
    move v4, v7

    .line 631
    goto :goto_23

    .line 638
    .restart local v4    # "needScale":Z
    :cond_84
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    int-to-float v8, v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimK:F

    iget v10, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimRight:I

    int-to-float v10, v10

    sub-float v10, v6, v10

    mul-float/2addr v9, v10

    mul-float/2addr v9, v12

    sub-float v2, v8, v9

    .line 639
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimRight:I

    int-to-float v8, v8

    sub-float v1, v8, v6

    .restart local v1    # "dAlbOp":F
    goto :goto_3f

    .line 648
    .end local v1    # "dAlbOp":F
    :cond_98
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    int-to-float v8, v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    int-to-float v9, v9

    invoke-virtual {v3, v8, v9}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setSize(FF)V

    .line 649
    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getAlphas()[F

    move-result-object v0

    .line 650
    .restart local v0    # "alphas":[F
    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbOpacity:F

    aput v8, v0, v7

    .line 651
    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getLayersCount()I

    move-result v8

    if-le v8, v5, :cond_61

    .line 652
    aput v11, v0, v5

    goto :goto_61

    :cond_b2
    move v5, v7

    .line 657
    goto :goto_79
.end method

.method private updateMaxScrollWidth()V
    .registers 2

    .prologue
    .line 325
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    div-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMaxScrollWidth:I

    .line 326
    return-void
.end method


# virtual methods
.method protected animateToChild(I)V
    .registers 4
    .param p1, "adapterIndex"    # I

    .prologue
    .line 230
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->getSelection()I

    move-result v1

    sub-int v0, p1, v1

    .line 231
    .local v0, "di":I
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->updateSelected(I)I

    .line 232
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->realignView()V

    .line 233
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->applyScroll(F)Z

    .line 234
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->requestRender()V

    .line 235
    return-void
.end method

.method public doGetAlbumArtForCoord([F[F)Landroid/graphics/Bitmap;
    .registers 16
    .param p1, "inCoord"    # [F
    .param p2, "outCoord"    # [F

    .prologue
    .line 448
    const/4 v7, 0x0

    aget v4, p1, v7

    .line 449
    .local v4, "x":F
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHeight:I

    int-to-float v7, v7

    const/4 v8, 0x1

    aget v8, p1, v8

    sub-float v5, v7, v8

    .line 450
    .local v5, "y":F
    const v6, 0x44f9e000    # 1999.0f

    .line 451
    .local v6, "z":F
    const/4 v3, 0x0

    .line 454
    .local v3, "resAlbum":Lcom/samsung/musicplus/glwidget/model/BitmapsModel;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_10
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    array-length v7, v7

    if-ge v1, v7, :cond_62

    .line 455
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    aget-object v0, v7, v1

    .line 456
    .local v0, "cur":Lcom/samsung/musicplus/glwidget/model/BitmapsModel;
    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getX()F

    move-result v7

    sub-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getWidth()F

    move-result v8

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    cmpg-float v7, v7, v8

    if-gez v7, :cond_5f

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getY()F

    move-result v7

    sub-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getHeight()F

    move-result v8

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    cmpg-float v7, v7, v8

    if-gez v7, :cond_5f

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getZ()F

    move-result v7

    cmpl-float v7, v7, v6

    if-lez v7, :cond_5f

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getAlphas()[F

    move-result-object v7

    const/4 v8, 0x0

    aget v7, v7, v8

    float-to-double v7, v7

    const-wide v9, 0x3fb999999999999aL    # 0.1

    cmpl-double v7, v7, v9

    if-lez v7, :cond_5f

    .line 459
    move-object v3, v0

    .line 460
    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getZ()F

    move-result v6

    .line 454
    :cond_5f
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 463
    .end local v0    # "cur":Lcom/samsung/musicplus/glwidget/model/BitmapsModel;
    :cond_62
    if-eqz v3, :cond_14c

    .line 465
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "doGetAlbumArtForCoord cur x: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getX()F

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " y: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getY()F

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " size: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getHeight()F

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    const/4 v7, 0x0

    const/4 v8, 0x0

    aget v8, p1, v8

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getX()F

    move-result v9

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getWidth()F

    move-result v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v10, v11

    sub-float/2addr v9, v10

    sub-float/2addr v8, v9

    aput v8, p2, v7

    .line 468
    const/4 v7, 0x1

    const/4 v8, 0x1

    aget v8, p1, v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHeight:I

    int-to-float v9, v9

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getY()F

    move-result v10

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getHeight()F

    move-result v11

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v11, v12

    add-float/2addr v10, v11

    sub-float/2addr v9, v10

    sub-float/2addr v8, v9

    aput v8, p2, v7

    .line 470
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "doGetAlbumArtForCoord outCoord before rescale x: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x0

    aget v9, p2, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " y: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x1

    aget v9, p2, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getRenderableBitmaps()[Landroid/graphics/Bitmap;

    move-result-object v7

    const/4 v8, 0x0

    aget-object v2, v7, v8

    .line 473
    .local v2, "res":Landroid/graphics/Bitmap;
    if-nez v2, :cond_fd

    .line 474
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getDefaultAlbumArt()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 477
    :cond_fd
    const/4 v7, 0x0

    const/4 v8, 0x0

    aget v8, p2, v8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v8, v9

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getWidth()F

    move-result v9

    div-float/2addr v8, v9

    float-to-int v8, v8

    int-to-float v8, v8

    aput v8, p2, v7

    .line 478
    const/4 v7, 0x1

    const/4 v8, 0x1

    aget v8, p2, v8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v8, v9

    invoke-virtual {v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getHeight()F

    move-result v9

    div-float/2addr v8, v9

    float-to-int v8, v8

    int-to-float v8, v8

    aput v8, p2, v7

    .line 480
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "doGetAlbumArtForCoord outCoord x: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x0

    aget v9, p2, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " y: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x1

    aget v9, p2, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    .end local v2    # "res":Landroid/graphics/Bitmap;
    :goto_14b
    return-object v2

    :cond_14c
    const/4 v2, 0x0

    goto :goto_14b
.end method

.method protected doGetSelectedDx()F
    .registers 4

    .prologue
    .line 248
    const/4 v0, 0x0

    .line 249
    .local v0, "res":F
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    if-eqz v1, :cond_17

    .line 250
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->relIndex(I)I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getX()F

    move-result v1

    iget v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    int-to-float v2, v2

    sub-float v0, v1, v2

    .line 252
    :cond_17
    return v0
.end method

.method protected getDebugState()Ljava/lang/String;
    .registers 5

    .prologue
    .line 442
    const-string v0, "SelectedAdapterIndex: %d mCenterX: %d mAlbSize: %d mSelHeight: %d ModelsCount: %d ModelsState: %s"

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->getSelection()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x3

    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelHeight:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->getModelsCount()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x5

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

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
    .line 330
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMaxScrollWidth:I

    int-to-float v0, v0

    return v0
.end method

.method public getMaxSelectedDx()F
    .registers 2

    .prologue
    .line 437
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMaxSelectedDx:F

    return v0
.end method

.method protected getModelsCount()I
    .registers 2

    .prologue
    .line 257
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    if-eqz v0, :cond_8

    .line 258
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    array-length v0, v0

    .line 260
    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method protected getSelectedModelPosition()I
    .registers 2

    .prologue
    .line 265
    iget v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelectedModelIndex:I

    return v0
.end method

.method protected limitScroll(F)F
    .registers 9
    .param p1, "dx"    # F

    .prologue
    const/high16 v6, 0x40000000    # 2.0f

    .line 298
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->relIndex(I)I

    move-result v4

    aget-object v1, v3, v4

    .line 299
    .local v1, "selected":Lcom/samsung/musicplus/glwidget/model/Model;
    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v2

    .line 300
    .local v2, "selectedX":F
    iget v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    int-to-float v3, v3

    sub-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v0, v3, v4

    .line 302
    .local v0, "maxDx":F
    const/4 v3, 0x0

    cmpg-float v3, p1, v3

    if-gez v3, :cond_3f

    .line 303
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->getSelection()I

    move-result v3

    if-lez v3, :cond_3e

    .line 304
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->getSelection()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacing:I

    add-int/2addr v4, v5

    mul-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->getWidth()F

    move-result v4

    div-float/2addr v4, v6

    add-float/2addr v3, v4

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacingAdditional:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    add-float/2addr v0, v3

    .line 314
    :cond_3e
    :goto_3e
    return v0

    .line 308
    :cond_3f
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->getSelection()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v4}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v3, v4, :cond_3e

    .line 309
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v3}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->getSelection()I

    move-result v4

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x2

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    iget v5, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacing:I

    add-int/2addr v4, v5

    mul-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->getWidth()F

    move-result v4

    div-float/2addr v4, v6

    add-float/2addr v3, v4

    iget v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacingAdditional:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    add-float/2addr v0, v3

    goto :goto_3e
.end method

.method protected onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 8
    .param p1, "notUsed"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    const/16 v5, 0xbe2

    .line 174
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    if-eqz v0, :cond_5f

    .line 175
    const/16 v0, 0x4100

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    .line 177
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Matrices;->updateMatrices()V

    .line 179
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mModelsVBO:Lcom/samsung/musicplus/glwidget/render/VBO;

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/render/VBO;->bind()V

    .line 181
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/utils/Camera;->getMatrix()[F

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/glwidget/model/Matrices;->getMatrices(I)[F

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;->renderBitmaps([F[F[Lcom/samsung/musicplus/glwidget/render/RenderableBitmaps;)V

    .line 183
    invoke-static {v5}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 185
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHasShadow:Z

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    if-eqz v0, :cond_4e

    .line 186
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/utils/Camera;->getMatrix()[F

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMatrices:Lcom/samsung/musicplus/glwidget/model/Matrices;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/glwidget/model/Matrices;->getMatrices(I)[F

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    invoke-virtual {v4}, Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;->renderBitmap([F[F[Lcom/samsung/musicplus/glwidget/render/Renderable;Landroid/graphics/Bitmap;)V

    .line 189
    :cond_4e
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;->render(Lcom/samsung/musicplus/glwidget/utils/Camera;Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;)V

    .line 191
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/model/ModelUtils;->resetModified([Lcom/samsung/musicplus/glwidget/model/Model;)V

    .line 193
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 195
    :cond_5f
    return-void
.end method

.method protected onSingleTap(FF)Z
    .registers 6
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    .line 240
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_22

    .line 241
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->relIndex(I)I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->getAdapterIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->fireOnItemClick(I)V

    .line 243
    :cond_22
    const/4 v0, 0x1

    return v0
.end method

.method protected onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .registers 9
    .param p1, "notUsed"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    const/high16 v5, 0x437f0000    # 255.0f

    .line 160
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getBackgroundColor()I

    move-result v0

    .line 162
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

    .line 164
    new-instance v1, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mShader:Lcom/samsung/musicplus/glwidget/render/LayeredModelShader;

    .line 165
    new-instance v1, Lcom/samsung/musicplus/glwidget/render/VBO;

    sget-object v2, Lcom/samsung/musicplus/glwidget/render/Meshes;->TexturedRectangle:[F

    invoke-direct {v1, v2}, Lcom/samsung/musicplus/glwidget/render/VBO;-><init>([F)V

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mModelsVBO:Lcom/samsung/musicplus/glwidget/render/VBO;

    .line 167
    const/16 v1, 0xb71

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 168
    const/16 v1, 0x203

    invoke-static {v1}, Landroid/opengl/GLES20;->glDepthFunc(I)V

    .line 169
    const/16 v1, 0x302

    const/16 v2, 0x303

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBlendFunc(II)V

    .line 170
    return-void
.end method

.method protected positionSelectedView(F)Z
    .registers 3
    .param p1, "dx"    # F

    .prologue
    .line 275
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->relIndex(I)I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->resizeAnimated(IF)Z

    move-result v0

    return v0
.end method

.method protected positionView(IIIIF)V
    .registers 16
    .param p1, "dir"    # I
    .param p2, "position"    # I
    .param p3, "prevIndex"    # I
    .param p4, "index"    # I
    .param p5, "dx"    # F

    .prologue
    .line 280
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    aget-object v1, v6, p3

    .line 281
    .local v1, "p":Lcom/samsung/musicplus/glwidget/model/Model;
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    aget-object v0, v6, p4

    .line 282
    .local v0, "c":Lcom/samsung/musicplus/glwidget/model/Model;
    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v6

    int-to-float v7, p1

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/model/Model;->getWidth()F

    move-result v8

    invoke-virtual {v0}, Lcom/samsung/musicplus/glwidget/model/Model;->getWidth()F

    move-result v9

    add-float/2addr v8, v9

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    mul-float/2addr v7, v8

    add-float v5, v6, v7

    .line 283
    .local v5, "x":F
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->getSelectedModelPosition()I

    move-result v6

    sub-int v6, p2, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/4 v7, 0x1

    if-gt v6, v7, :cond_2f

    iget v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacing:I

    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacingAdditional:I

    if-ne v6, v7, :cond_3c

    .line 285
    :cond_2f
    iget v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacing:I

    mul-int/2addr v6, p1

    int-to-float v6, v6

    add-float/2addr v5, v6

    .line 292
    :goto_34
    invoke-virtual {v0, v5}, Lcom/samsung/musicplus/glwidget/model/Model;->setX(F)V

    .line 293
    const/4 v6, 0x0

    invoke-direct {p0, p4, v6}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->resizeAnimated(IF)Z

    .line 294
    return-void

    .line 287
    :cond_3c
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    const/4 v7, 0x0

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->relIndex(I)I

    move-result v7

    aget-object v2, v6, v7

    .line 288
    .local v2, "s":Lcom/samsung/musicplus/glwidget/model/Model;
    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/model/Model;->getX()F

    move-result v6

    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    int-to-float v7, v7

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 289
    .local v3, "selectedDx":F
    iget v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacingAdditional:I

    int-to-float v6, v6

    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbumSpacingK:F

    mul-float/2addr v7, v3

    add-float v4, v6, v7

    .line 290
    .local v4, "spacing":F
    int-to-float v6, p1

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    goto :goto_34
.end method

.method protected realignView()V
    .registers 13

    .prologue
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    .line 335
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    const v8, 0x3dcccccd    # 0.1f

    const v9, 0x459c4000    # 5000.0f

    invoke-virtual {v7, v8, v9}, Lcom/samsung/musicplus/glwidget/utils/Camera;->setDistance(FF)V

    .line 336
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    invoke-virtual {v7, v10, v10, v10}, Lcom/samsung/musicplus/glwidget/utils/Camera;->setLookAt(FFF)V

    .line 337
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    const v8, 0x458ca000    # 4500.0f

    invoke-virtual {v7, v10, v10, v8}, Lcom/samsung/musicplus/glwidget/utils/Camera;->setPosition(FFF)V

    .line 338
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCamera:Lcom/samsung/musicplus/glwidget/utils/Camera;

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mWidth:I

    int-to-float v8, v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHeight:I

    int-to-float v9, v9

    invoke-virtual {v7, v10, v8, v10, v9}, Lcom/samsung/musicplus/glwidget/utils/Camera;->setViewport(FFFF)V

    .line 340
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHeight:I

    invoke-virtual {v7, v8}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->setHeight(I)V

    .line 342
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getAlbSize()I

    move-result v7

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    .line 343
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getAlbSpacing()I

    move-result v7

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacing:I

    .line 344
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getAlbSpacingAdditinal()I

    move-result v7

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacingAdditional:I

    .line 345
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getAlbOpacity()F

    move-result v7

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbOpacity:F

    .line 347
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getSelAlbSize()I

    move-result v7

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelHeight:I

    .line 349
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelHeight:I

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelWidth:I

    .line 351
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mWidth:I

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelWidth:I

    sub-int/2addr v7, v8

    div-int/lit8 v4, v7, 0x2

    .line 352
    .local v4, "restWidth":I
    const/4 v6, 0x1

    .line 353
    .local v6, "visibleCount":I
    :goto_61
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacing:I

    if-le v4, v7, :cond_6e

    .line 354
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacing:I

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    add-int/2addr v7, v8

    sub-int/2addr v4, v7

    .line 355
    add-int/lit8 v6, v6, 0x2

    goto :goto_61

    .line 358
    :cond_6e
    add-int/lit8 v6, v6, 0x2

    .line 360
    const/4 v7, 0x5

    if-ge v6, v7, :cond_74

    .line 361
    const/4 v6, 0x5

    .line 364
    :cond_74
    iget-boolean v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHasShadow:Z

    if-eqz v7, :cond_97

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    if-nez v7, :cond_97

    .line 366
    new-instance v7, Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v8}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    iget-object v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mConfig:Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;

    invoke-virtual {v9}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$Config;->getShadowBitmap()I

    move-result v9

    invoke-static {v8, v9}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mShadow:Lcom/samsung/musicplus/glwidget/utils/ShadowBitmap;

    .line 371
    :cond_97
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    if-eqz v7, :cond_a0

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    array-length v7, v7

    if-eq v7, v6, :cond_a3

    .line 372
    :cond_a0
    invoke-direct {p0, v6}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->fillAlbumsArray(I)V

    .line 375
    :cond_a3
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mWidth:I

    div-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    .line 376
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHeight:I

    div-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterY:I

    .line 379
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelHeight:I

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacingAdditional:I

    add-int v1, v7, v8

    .line 380
    .local v1, "animWidth":I
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    sub-int/2addr v7, v1

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimLeft:I

    .line 381
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    add-int/2addr v7, v1

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimRight:I

    .line 383
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelHeight:I

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    sub-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    int-to-float v0, v7

    .line 384
    .local v0, "animDy":F
    int-to-float v7, v1

    div-float v7, v0, v7

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimK:F

    .line 385
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbOpacity:F

    sub-float v7, v11, v7

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimLeft:I

    sub-int/2addr v8, v9

    int-to-float v8, v8

    div-float/2addr v7, v8

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbOpK:F

    .line 386
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAnimLeft:I

    sub-int/2addr v7, v8

    int-to-float v7, v7

    div-float v7, v11, v7

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbTextOpK:F

    .line 387
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mHeight:I

    div-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbY:I

    .line 415
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    div-int/lit8 v7, v7, 0x2

    int-to-float v7, v7

    add-float/2addr v7, v0

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacing:I

    div-int/lit8 v8, v8, 0x2

    int-to-float v8, v8

    add-float/2addr v7, v8

    int-to-float v8, v1

    div-float v8, v0, v8

    add-float/2addr v8, v11

    div-float/2addr v7, v8

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMaxSelectedDx:F

    .line 417
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "MaxSelectedDx: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMaxSelectedDx:F

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacing:I

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSpacingAdditional:I

    sub-int/2addr v7, v8

    int-to-float v7, v7

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMaxSelectedDx:F

    div-float/2addr v7, v8

    iput v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbumSpacingK:F

    .line 421
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_127
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    array-length v7, v7

    if-ge v3, v7, :cond_147

    .line 422
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    aget-object v2, v7, v3

    .line 423
    .local v2, "cur":Lcom/samsung/musicplus/glwidget/model/Model;
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbY:I

    int-to-float v7, v7

    invoke-virtual {v2, v7}, Lcom/samsung/musicplus/glwidget/model/Model;->setY(F)V

    .line 424
    const/high16 v7, 0x44fa0000    # 2000.0f

    invoke-virtual {v2, v7}, Lcom/samsung/musicplus/glwidget/model/Model;->setZ(F)V

    .line 425
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    int-to-float v7, v7

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbSize:I

    int-to-float v8, v8

    invoke-virtual {v2, v7, v8}, Lcom/samsung/musicplus/glwidget/model/Model;->setSize(FF)V

    .line 421
    add-int/lit8 v3, v3, 0x1

    goto :goto_127

    .line 428
    .end local v2    # "cur":Lcom/samsung/musicplus/glwidget/model/Model;
    :cond_147
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->updateMaxScrollWidth()V

    .line 430
    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    const/4 v8, 0x0

    invoke-virtual {p0, v8}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->relIndex(I)I

    move-result v8

    aget-object v5, v7, v8

    .line 431
    .local v5, "selected":Lcom/samsung/musicplus/glwidget/model/Model;
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelWidth:I

    int-to-float v7, v7

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mSelHeight:I

    int-to-float v8, v8

    invoke-virtual {v5, v7, v8}, Lcom/samsung/musicplus/glwidget/model/Model;->setSize(FF)V

    .line 432
    iget v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterX:I

    int-to-float v7, v7

    iget v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mCenterY:I

    int-to-float v8, v8

    const v9, 0x45098000    # 2200.0f

    invoke-virtual {v5, v7, v8, v9}, Lcom/samsung/musicplus/glwidget/model/Model;->setPosition(FFF)V

    .line 433
    return-void
.end method

.method public setAdapterWrap(Z)V
    .registers 2
    .param p1, "wrap"    # Z

    .prologue
    .line 319
    invoke-super {p0, p1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->setAdapterWrap(Z)V

    .line 320
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->updateMaxScrollWidth()V

    .line 321
    return-void
.end method

.method protected setModelVisible(IZ)V
    .registers 4
    .param p1, "viewIndex"    # I
    .param p2, "visible"    # Z

    .prologue
    .line 270
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    aget-object v0, v0, p1

    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setVisibility(Z)V

    .line 271
    return-void
.end method

.method protected updateItemData(II)V
    .registers 13
    .param p1, "viewIndex"    # I
    .param p2, "adapterIndex"    # I

    .prologue
    const/4 v9, 0x0

    .line 199
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-interface {v6, v7, p2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getAlbArtUri(Landroid/content/Context;I)Landroid/net/Uri;

    move-result-object v4

    .line 201
    .local v4, "uri":Landroid/net/Uri;
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-interface {v6, v7, p2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->getMarkerViewCount(Landroid/content/Context;I)I

    move-result v2

    .line 202
    .local v2, "markersCount":I
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v7

    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    invoke-virtual {v8, v2}, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;->getBindMarkers(I)[Lcom/samsung/musicplus/glwidget/GLGalleryView$MarkerViewInfo;

    move-result-object v8

    invoke-interface {v6, v7, p2, v8}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->updateMarkerViews(Landroid/content/Context;I[Lcom/samsung/musicplus/glwidget/GLGalleryView$MarkerViewInfo;)V

    .line 203
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mMarkers:Lcom/samsung/musicplus/glwidget/utils/MarkerViews;

    invoke-virtual {v6, p1, v2}, Lcom/samsung/musicplus/glwidget/utils/MarkerViews;->updateMakers(II)V

    .line 205
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbums:[Lcom/samsung/musicplus/glwidget/model/BitmapsModel;

    aget-object v1, v6, p1

    .line 206
    .local v1, "cur":Lcom/samsung/musicplus/glwidget/model/BitmapsModel;
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbumTexts:[Lcom/samsung/musicplus/glwidget/render/BitmapView;

    if-eqz v6, :cond_59

    .line 207
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbumTexts:[Lcom/samsung/musicplus/glwidget/render/BitmapView;

    aget-object v6, v6, p1

    invoke-virtual {v6}, Lcom/samsung/musicplus/glwidget/render/BitmapView;->getView()Landroid/view/View;

    move-result-object v5

    .line 208
    .local v5, "view":Landroid/view/View;
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAdapter:Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v7}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-interface {v6, v7, v5, p2}, Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;->bindView(Landroid/content/Context;Landroid/view/View;I)V

    .line 209
    invoke-virtual {v5}, Landroid/view/View;->invalidate()V

    .line 210
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mAlbumTexts:[Lcom/samsung/musicplus/glwidget/render/BitmapView;

    aget-object v6, v6, p1

    invoke-virtual {v6}, Lcom/samsung/musicplus/glwidget/render/BitmapView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v1, v6, v7}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->sendBitmap(Landroid/graphics/Bitmap;I)V

    .line 212
    .end local v5    # "view":Landroid/view/View;
    :cond_59
    invoke-virtual {v1, p2}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setAdapterIndex(I)V

    .line 213
    const/4 v0, 0x0

    .line 214
    .local v0, "bm":Landroid/graphics/Bitmap;
    if-eqz v4, :cond_67

    .line 215
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    move-result-object v6

    invoke-virtual {v6, v4}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 217
    :cond_67
    if-eqz v0, :cond_71

    .line 218
    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setPublisher(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    .line 219
    invoke-virtual {v1, v0, v9}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setBitmap(Landroid/graphics/Bitmap;I)V

    .line 226
    :goto_70
    return-void

    .line 221
    :cond_71
    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v6}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getDefaultAlbumArt()Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v1, v6, v9}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setBitmap(Landroid/graphics/Bitmap;I)V

    .line 222
    new-instance v3, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;

    invoke-direct {v3, p0, p2, v1}, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout$AlbArtPublisher;-><init>(Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;ILcom/samsung/musicplus/glwidget/model/BitmapsModel;)V

    .line 223
    .local v3, "publisher":Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;
    invoke-virtual {v1, v3}, Lcom/samsung/musicplus/glwidget/model/BitmapsModel;->setPublisher(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    .line 224
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    move-result-object v6

    invoke-virtual {v6, v4, v3}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->loadBitmap(Landroid/net/Uri;Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    goto :goto_70
.end method
