.class public Lcom/samsung/musicplus/glwidget/GLTFlatResizeGalleryView;
.super Lcom/samsung/musicplus/glwidget/GLGalleryTextureView;
.source "GLTFlatResizeGalleryView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 35
    const/4 v0, 0x0

    const-class v1, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;

    invoke-direct {p0, p1, v0, v1}, Lcom/samsung/musicplus/glwidget/GLGalleryTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Ljava/lang/Class;)V

    .line 36
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 31
    const-class v0, Lcom/samsung/musicplus/glwidget/layout/FlatResizeLayout;

    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/musicplus/glwidget/GLGalleryTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Ljava/lang/Class;)V

    .line 32
    return-void
.end method
