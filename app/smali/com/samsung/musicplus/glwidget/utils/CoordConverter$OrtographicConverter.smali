.class public Lcom/samsung/musicplus/glwidget/utils/CoordConverter$OrtographicConverter;
.super Ljava/lang/Object;
.source "CoordConverter.java"

# interfaces
.implements Lcom/samsung/musicplus/glwidget/utils/CoordConverter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/utils/CoordConverter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OrtographicConverter"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPSize(I)F
    .registers 3
    .param p1, "screenSize"    # I

    .prologue
    .line 12
    int-to-float v0, p1

    return v0
.end method

.method public getSSize(F)I
    .registers 3
    .param p1, "psize"    # F

    .prologue
    .line 17
    float-to-int v0, p1

    return v0
.end method
