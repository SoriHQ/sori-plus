.class public Lcom/samsung/musicplus/glwidget/render/Texture;
.super Ljava/lang/Object;
.source "Texture.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field public static final NOT_INITIALIZED:I = -0x1


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private mBitmapByteCount:I

.field private mMipmaps:Z

.field private mName:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 23
    const-class v0, Lcom/samsung/musicplus/glwidget/render/Texture;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/glwidget/render/Texture;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 5
    .param p1, "mipmaps"    # Z

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, -0x1

    aput v2, v0, v1

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    .line 37
    iput-boolean p1, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mMipmaps:Z

    .line 38
    return-void
.end method


# virtual methods
.method protected finalize()V
    .registers 1

    .prologue
    .line 51
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/render/Texture;->release()V

    .line 52
    return-void
.end method

.method public getByteCount()I
    .registers 2

    .prologue
    .line 104
    iget v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmapByteCount:I

    return v0
.end method

.method public invalidate()V
    .registers 4

    .prologue
    .line 63
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    const/4 v1, 0x0

    const/4 v2, -0x1

    aput v2, v0, v1

    .line 64
    return-void
.end method

.method public name()I
    .registers 6

    .prologue
    const/4 v2, -0x1

    const/4 v4, 0x0

    .line 67
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    aget v0, v0, v4

    if-eq v0, v2, :cond_c

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_77

    .line 68
    :cond_c
    monitor-enter p0

    .line 69
    :try_start_d
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_76

    .line 70
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    if-ne v0, v2, :cond_1f

    .line 71
    const/4 v0, 0x1

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 73
    :cond_1f
    const/16 v0, 0xcf5

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glPixelStorei(II)V

    .line 74
    const/16 v0, 0xde1

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 75
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mMipmaps:Z

    if-eqz v0, :cond_7c

    .line 76
    const/16 v0, 0xde1

    const/16 v1, 0x2801

    const/16 v2, 0x2703

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 82
    :goto_3c
    const/16 v0, 0xde1

    const/16 v1, 0x2800

    const/16 v2, 0x2601

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 84
    const/16 v0, 0xde1

    const/16 v1, 0x2802

    const v2, 0x812f

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 86
    const/16 v0, 0xde1

    const/16 v1, 0x2803

    const v2, 0x812f

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 88
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_89

    .line 89
    const/16 v0, 0xde1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 90
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mMipmaps:Z

    if-eqz v0, :cond_73

    .line 91
    const/16 v0, 0xde1

    invoke-static {v0}, Landroid/opengl/GLES20;->glGenerateMipmap(I)V

    .line 96
    :cond_73
    :goto_73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmap:Landroid/graphics/Bitmap;

    .line 98
    :cond_76
    monitor-exit p0
    :try_end_77
    .catchall {:try_start_d .. :try_end_77} :catchall_86

    .line 100
    :cond_77
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    aget v0, v0, v4

    return v0

    .line 79
    :cond_7c
    const/16 v0, 0xde1

    const/16 v1, 0x2801

    const/16 v2, 0x2601

    :try_start_82
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    goto :goto_3c

    .line 98
    :catchall_86
    move-exception v0

    monitor-exit p0
    :try_end_88
    .catchall {:try_start_82 .. :try_end_88} :catchall_86

    throw v0

    .line 94
    :cond_89
    :try_start_89
    sget-object v0, Lcom/samsung/musicplus/glwidget/render/Texture;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Trying to assign recycled bitmap to texture: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a3
    .catchall {:try_start_89 .. :try_end_a3} :catchall_86

    goto :goto_73
.end method

.method public declared-synchronized release()V
    .registers 5

    .prologue
    const/4 v2, -0x1

    .line 55
    monitor-enter p0

    :try_start_2
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    if-eq v0, v2, :cond_33

    .line 56
    sget-object v0, Lcom/samsung/musicplus/glwidget/render/Texture;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Texture released: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    const/4 v0, 0x1

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 58
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mName:[I

    const/4 v1, 0x0

    const/4 v2, -0x1

    aput v2, v0, v1
    :try_end_33
    .catchall {:try_start_2 .. :try_end_33} :catchall_35

    .line 60
    :cond_33
    monitor-exit p0

    return-void

    .line 55
    :catchall_35
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized sendBitmap(Landroid/graphics/Bitmap;)V
    .registers 5
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 42
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmap:Landroid/graphics/Bitmap;

    if-eq p1, v0, :cond_11

    .line 43
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmap:Landroid/graphics/Bitmap;

    .line 44
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/glwidget/render/Texture;->mBitmapByteCount:I
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_2a

    .line 48
    :goto_f
    monitor-exit p0

    return-void

    .line 46
    :cond_11
    :try_start_11
    sget-object v0, Lcom/samsung/musicplus/glwidget/render/Texture;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "skip bitmap: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_29
    .catchall {:try_start_11 .. :try_end_29} :catchall_2a

    goto :goto_f

    .line 42
    :catchall_2a
    move-exception v0

    monitor-exit p0

    throw v0
.end method
