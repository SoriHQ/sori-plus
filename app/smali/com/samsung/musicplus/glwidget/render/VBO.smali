.class public Lcom/samsung/musicplus/glwidget/render/VBO;
.super Ljava/lang/Object;
.source "VBO.java"


# instance fields
.field private mName:[I


# direct methods
.method public constructor <init>([F)V
    .registers 9
    .param p1, "data"    # [F

    .prologue
    const v6, 0x8892

    const/4 v5, 0x0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const/4 v3, 0x1

    new-array v3, v3, [I

    iput-object v3, p0, Lcom/samsung/musicplus/glwidget/render/VBO;->mName:[I

    .line 14
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/render/VBO;->mName:[I

    array-length v3, v3

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/render/VBO;->mName:[I

    invoke-static {v3, v4, v5}, Landroid/opengl/GLES20;->glGenBuffers(I[II)V

    .line 16
    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/render/VBO;->mName:[I

    aget v3, v3, v5

    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 17
    array-length v3, p1

    mul-int/lit8 v0, v3, 0x4

    .line 18
    .local v0, "attribBuferSize":I
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 19
    .local v1, "bb":Ljava/nio/ByteBuffer;
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 20
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    .line 21
    .local v2, "fb":Ljava/nio/FloatBuffer;
    invoke-virtual {v2, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 22
    invoke-virtual {v2, v5}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 23
    const v3, 0x88e8

    invoke-static {v6, v0, v2, v3}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    .line 24
    return-void
.end method


# virtual methods
.method public bind()V
    .registers 4

    .prologue
    .line 27
    const v0, 0x8892

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/render/VBO;->mName:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 28
    return-void
.end method
