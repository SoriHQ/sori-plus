.class public Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;
.super Ljava/lang/Object;
.source "GLGalleryUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$1;,
        Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;
    }
.end annotation


# static fields
.field static mHSV1:Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

.field static mHSV2:Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

.field static mRes:Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 106
    new-instance v0, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;-><init>(Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$1;)V

    sput-object v0, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mHSV1:Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

    .line 108
    new-instance v0, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;-><init>(Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$1;)V

    sput-object v0, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mHSV2:Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

    .line 110
    new-instance v0, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;-><init>(Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$1;)V

    sput-object v0, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mRes:Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static mix(FFF)F
    .registers 5
    .param p0, "v1"    # F
    .param p1, "v2"    # F
    .param p2, "fraction"    # F

    .prologue
    .line 23
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    mul-float/2addr v0, p0

    mul-float v1, p2, p1

    add-float/2addr v0, v1

    return v0
.end method

.method public static mix(IIF)I
    .registers 7
    .param p0, "v1"    # I
    .param p1, "v2"    # I
    .param p2, "fraction"    # F

    .prologue
    .line 37
    int-to-float v0, p0

    .line 38
    .local v0, "fv1":F
    int-to-float v1, p1

    .line 39
    .local v1, "fv2":F
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p2

    mul-float/2addr v2, v0

    mul-float v3, p2, v1

    add-float/2addr v2, v3

    float-to-int v2, v2

    return v2
.end method

.method public static mix(JJF)J
    .registers 7
    .param p0, "v1"    # J
    .param p2, "v2"    # J
    .param p4, "fraction"    # F

    .prologue
    .line 53
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p4

    long-to-float v1, p0

    mul-float/2addr v0, v1

    long-to-float v1, p2

    mul-float/2addr v1, p4

    add-float/2addr v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method public static mixColorsHSV(IIF)I
    .registers 11
    .param p0, "c1"    # I
    .param p1, "c2"    # I
    .param p2, "fraction"    # F

    .prologue
    .line 88
    sget-object v6, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mHSV1:Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 89
    .local v2, "hsv1":[F
    sget-object v6, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mHSV2:Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 90
    .local v3, "hsv2":[F
    sget-object v6, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mRes:Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils$ThreadLoacalFloatBuffer;

    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 91
    .local v5, "res":[F
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    .line 92
    .local v0, "a1":I
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    .line 94
    .local v1, "a2":I
    invoke-static {p0, v2}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 95
    invoke-static {p1, v3}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 96
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_27
    const/4 v6, 0x3

    if-ge v4, v6, :cond_37

    .line 97
    aget v6, v2, v4

    aget v7, v3, v4

    invoke-static {v6, v7, p2}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mix(FFF)F

    move-result v6

    aput v6, v5, v4

    .line 96
    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    .line 99
    :cond_37
    invoke-static {v0, v1, p2}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mix(IIF)I

    move-result v6

    invoke-static {v6, v5}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v6

    return v6
.end method

.method public static mixColorsRGB(IIF)I
    .registers 15
    .param p0, "c1"    # I
    .param p1, "c2"    # I
    .param p2, "fraction"    # F

    .prologue
    .line 66
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v6

    .line 67
    .local v6, "r1":I
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v7

    .line 68
    .local v7, "r2":I
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    .line 69
    .local v4, "g1":I
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v5

    .line 70
    .local v5, "g2":I
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    .line 71
    .local v2, "b1":I
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    .line 72
    .local v3, "b2":I
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    .line 73
    .local v0, "a1":I
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    .line 74
    .local v1, "a2":I
    invoke-static {v0, v1, p2}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mix(IIF)I

    move-result v8

    invoke-static {v6, v7, p2}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mix(IIF)I

    move-result v9

    invoke-static {v4, v5, p2}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mix(IIF)I

    move-result v10

    invoke-static {v2, v3, p2}, Lcom/samsung/musicplus/glwidget/utils/GLGalleryUtils;->mix(IIF)I

    move-result v11

    invoke-static {v8, v9, v10, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    return v8
.end method
