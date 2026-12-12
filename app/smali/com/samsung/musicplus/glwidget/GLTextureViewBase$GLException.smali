.class public Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;
.super Ljava/lang/RuntimeException;
.source "GLTextureViewBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/GLTextureViewBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GLException"
.end annotation


# instance fields
.field public code:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 3
    .param p1, "code"    # I
    .param p2, "msg"    # Ljava/lang/String;

    .prologue
    .line 523
    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 524
    iput p1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;->code:I

    .line 525
    return-void
.end method
