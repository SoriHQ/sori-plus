.class Lcom/samsung/musicplus/glwidget/GLTextureViewBase;
.super Landroid/view/TextureView;
.source "GLTextureViewBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;,
        Lcom/samsung/musicplus/glwidget/GLTextureViewBase$LogWriter;
    }
.end annotation


# static fields
.field public static final DEBUG_CHECK_GL_ERROR:I = 0x1

.field public static final DEBUG_LOG_GL_CALLS:I = 0x2

.field static final EGL_CONTEXT_CLIENT_VERSION:I = 0x3098

.field static final EGL_OPENGL_ES2_BIT:I = 0x4

.field private static LOG_TAG:Ljava/lang/String; = null

.field private static final MSG_REQUEST_RENDER:I = 0x3

.field private static final MSG_TEXTURE_AVAILABLE:I = 0x2

.field private static final MSG_TEXTURE_DESTROYED:I = 0x4

.field private static final MSG_TEXTURE_SIZE_CHANGED:I


# instance fields
.field private mDebugFlags:I

.field private volatile mEgl:Ljavax/microedition/khronos/egl/EGL10;

.field private volatile mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

.field private volatile mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

.field private volatile mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field private volatile mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field private mGLWrapper:Landroid/opengl/GLSurfaceView$GLWrapper;

.field private mGl:Ljavax/microedition/khronos/opengles/GL10;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerCallback:Landroid/os/Handler$Callback;

.field private mHeight:I

.field private mListener:Landroid/view/TextureView$SurfaceTextureListener;

.field private mRenderer:Landroid/opengl/GLSurfaceView$Renderer;

.field private volatile mRenderingThread:Landroid/os/HandlerThread;

.field private mSurface:Landroid/graphics/SurfaceTexture;

.field private volatile mSurfaceCreated:Z

.field private volatile mSurfaceDestroyed:Z

.field private mThreadName:Ljava/lang/String;

.field private mWidth:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 50
    const-class v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Ljava/lang/String;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "threadName"    # Ljava/lang/String;

    .prologue
    .line 59
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 125
    new-instance v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$1;-><init>(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mListener:Landroid/view/TextureView$SurfaceTextureListener;

    .line 195
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceCreated:Z

    .line 467
    new-instance v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$2;-><init>(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHandlerCallback:Landroid/os/Handler$Callback;

    .line 60
    iput-object p3, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mThreadName:Ljava/lang/String;

    .line 61
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->startRenderingThread()V

    .line 62
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "threadName"    # Ljava/lang/String;

    .prologue
    .line 53
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 125
    new-instance v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$1;-><init>(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mListener:Landroid/view/TextureView$SurfaceTextureListener;

    .line 195
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceCreated:Z

    .line 467
    new-instance v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$2;-><init>(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHandlerCallback:Landroid/os/Handler$Callback;

    .line 54
    iput-object p2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mThreadName:Ljava/lang/String;

    .line 55
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->startRenderingThread()V

    .line 56
    return-void
.end method

.method static synthetic access$002(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/GLTextureViewBase;
    .param p1, "x1"    # Z

    .prologue
    .line 40
    iput-boolean p1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    return p1
.end method

.method static synthetic access$100()Ljava/lang/String;
    .registers 1

    .prologue
    .line 40
    sget-object v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/GLTextureViewBase;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$302(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/GLTextureViewBase;
    .param p1, "x1"    # Z

    .prologue
    .line 40
    iput-boolean p1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceCreated:Z

    return p1
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;ZLandroid/graphics/SurfaceTexture;II)Z
    .registers 6
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/GLTextureViewBase;
    .param p1, "x1"    # Z
    .param p2, "x2"    # Landroid/graphics/SurfaceTexture;
    .param p3, "x3"    # I
    .param p4, "x4"    # I

    .prologue
    .line 40
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->handleTextureAvailableSizeChanged(ZLandroid/graphics/SurfaceTexture;II)Z

    move-result v0

    return v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/GLTextureViewBase;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->handleRequestRender()Z

    move-result v0

    return v0
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/glwidget/GLTextureViewBase;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->handleTextureDestroyed()Z

    move-result v0

    return v0
.end method

.method private checkGLCurrent()V
    .registers 6

    .prologue
    .line 355
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    if-nez v0, :cond_11

    .line 356
    :cond_c
    const-string v0, "invalid egl/eglContext/eglSurface"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->failRuntimeException(Ljava/lang/String;)V

    .line 358
    :cond_11
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetCurrentContext()Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    const/16 v2, 0x3059

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglGetCurrentSurface(I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    .line 360
    :cond_2f
    sget-object v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "switching GLContext back to ours"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v0

    if-nez v0, :cond_4c

    .line 362
    const-string v0, "eglMakeCurrent failed"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->failRuntimeException(Ljava/lang/String;)V

    .line 367
    :cond_4b
    :goto_4b
    return-void

    .line 364
    :cond_4c
    sget-object v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "switching GLContext back succeded"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4b
.end method

.method private chooseEglConfig()Ljavax/microedition/khronos/egl/EGLConfig;
    .registers 8

    .prologue
    const/4 v6, 0x0

    const/4 v4, 0x1

    .line 312
    new-array v5, v4, [I

    .line 313
    .local v5, "configsCount":[I
    new-array v3, v4, [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 314
    .local v3, "configs":[Ljavax/microedition/khronos/egl/EGLConfig;
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->getConfig()[I

    move-result-object v2

    .line 315
    .local v2, "configSpec":[I
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface/range {v0 .. v5}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v0

    if-nez v0, :cond_37

    .line 316
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "eglChooseConfig failed "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v4}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v4

    invoke-static {v4}, Landroid/opengl/GLUtils;->getEGLErrorString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 318
    :cond_37
    aget v0, v5, v6

    if-lez v0, :cond_3e

    .line 319
    aget-object v0, v3, v6

    .line 321
    :goto_3d
    return-object v0

    :cond_3e
    const/4 v0, 0x0

    goto :goto_3d
.end method

.method private createContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLContext;
    .registers 6
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "eglDisplay"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "eglConfig"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 305
    const/4 v1, 0x3

    new-array v0, v1, [I

    fill-array-data v0, :array_e

    .line 308
    .local v0, "attrib_list":[I
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {p1, p2, p3, v1, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v1

    return-object v1

    .line 305
    nop

    :array_e
    .array-data 4
        0x3098
        0x2
        0x3038
    .end array-data
.end method

.method private failRuntimeException(Ljava/lang/String;)V
    .registers 8
    .param p1, "error"    # Ljava/lang/String;

    .prologue
    .line 297
    const/4 v0, -0x1

    .line 298
    .local v0, "code":I
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    if-eqz v1, :cond_b

    .line 299
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    .line 301
    :cond_b
    new-instance v1, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;

    const-string v2, "%s code: %d msg: %s"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x2

    invoke-static {v0}, Landroid/opengl/GLUtils;->getEGLErrorString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;-><init>(ILjava/lang/String;)V

    throw v1
.end method

.method private getConfig()[I
    .registers 2

    .prologue
    .line 325
    const/16 v0, 0xf

    new-array v0, v0, [I

    fill-array-data v0, :array_8

    return-object v0

    :array_8
    .array-data 4
        0x3040
        0x4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3025
        0x10
        0x3026
        0x0
        0x3038
    .end array-data
.end method

.method private handleRequestRender()Z
    .registers 6

    .prologue
    const/4 v4, 0x1

    .line 333
    iget-boolean v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-nez v1, :cond_33

    iget-boolean v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceCreated:Z

    if-eqz v1, :cond_33

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderer:Landroid/opengl/GLSurfaceView$Renderer;

    if-eqz v1, :cond_33

    .line 335
    :try_start_d
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->checkGLCurrent()V

    .line 336
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderer:Landroid/opengl/GLSurfaceView$Renderer;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mGl:Ljavax/microedition/khronos/opengles/GL10;

    invoke-interface {v1, v2}, Landroid/opengl/GLSurfaceView$Renderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 337
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    if-eqz v1, :cond_33

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v1, :cond_33

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v1, :cond_33

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v1, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    move-result v1

    if-nez v1, :cond_33

    .line 339
    iget-boolean v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-eqz v1, :cond_34

    .line 351
    :cond_33
    :goto_33
    return v4

    .line 342
    :cond_34
    const-string v1, "Cannot swap buffers"

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->failRuntimeException(Ljava/lang/String;)V
    :try_end_39
    .catch Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException; {:try_start_d .. :try_end_39} :catch_3a

    goto :goto_33

    .line 344
    :catch_3a
    move-exception v0

    .line 345
    .local v0, "e":Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;
    iget-boolean v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-nez v1, :cond_33

    .line 348
    throw v0
.end method

.method private handleTextureAvailableSizeChanged(ZLandroid/graphics/SurfaceTexture;II)Z
    .registers 13
    .param p1, "sizeChangedEvent"    # Z
    .param p2, "texture"    # Landroid/graphics/SurfaceTexture;
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    const/4 v2, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x1

    .line 371
    sget-object v4, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleTextureAvailableSizeChanged sizeChangedEvent: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " width: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " height: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    iget-boolean v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-eqz v4, :cond_3b

    .line 374
    sget-object v2, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "surface already destroyed 1"

    invoke-static {v2, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    :cond_3a
    :goto_3a
    return v3

    .line 377
    :cond_3b
    if-nez p1, :cond_43

    .line 379
    :try_start_3d
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->initGL(Landroid/graphics/SurfaceTexture;)Ljavax/microedition/khronos/opengles/GL10;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mGl:Ljavax/microedition/khronos/opengles/GL10;
    :try_end_43
    .catch Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException; {:try_start_3d .. :try_end_43} :catch_4f

    .line 390
    :cond_43
    iget-boolean v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-eqz v4, :cond_5d

    .line 391
    sget-object v2, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "surface already destroyed 2"

    invoke-static {v2, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3a

    .line 380
    :catch_4f
    move-exception v0

    .line 382
    .local v0, "e":Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;
    iget-boolean v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-eqz v2, :cond_5c

    .line 383
    sget-object v2, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "surface already destroyed 5"

    invoke-static {v2, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3a

    .line 386
    :cond_5c
    throw v0

    .line 394
    .end local v0    # "e":Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;
    :cond_5d
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mGl:Ljavax/microedition/khronos/opengles/GL10;

    if-nez v4, :cond_69

    .line 395
    sget-object v2, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "mGl == null"

    invoke-static {v2, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3a

    .line 398
    :cond_69
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->checkGLCurrent()V

    .line 400
    invoke-static {v2, v2, p3, p4}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 401
    invoke-static {v7, v7, v7, v7}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 402
    const/16 v4, 0x4000

    invoke-static {v4}, Landroid/opengl/GLES20;->glClear(I)V

    .line 403
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    if-eqz v4, :cond_d4

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v4, v5, v6}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    move-result v4

    if-nez v4, :cond_d4

    .line 404
    iget-boolean v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-eqz v4, :cond_93

    .line 405
    sget-object v2, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "surface already destroyed 3"

    invoke-static {v2, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3a

    .line 409
    :cond_93
    :try_start_93
    const-string v4, "Cannot swap buffers"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->failRuntimeException(Ljava/lang/String;)V
    :try_end_98
    .catch Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException; {:try_start_93 .. :try_end_98} :catch_c3

    .line 425
    :cond_98
    const/4 v1, 0x0

    .line 426
    .local v1, "sizeChanged":Z
    iget-boolean v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceCreated:Z

    if-nez v4, :cond_a9

    .line 427
    iput-boolean v3, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceCreated:Z

    .line 428
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderer:Landroid/opengl/GLSurfaceView$Renderer;

    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mGl:Ljavax/microedition/khronos/opengles/GL10;

    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v4, v5, v6}, Landroid/opengl/GLSurfaceView$Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 430
    const/4 v1, 0x1

    .line 432
    :cond_a9
    if-nez v1, :cond_b3

    iget v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mWidth:I

    if-ne p3, v4, :cond_b3

    iget v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHeight:I

    if-eq p4, v4, :cond_e1

    :cond_b3
    move v1, v3

    .line 433
    :goto_b4
    if-eqz v1, :cond_3a

    .line 434
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderer:Landroid/opengl/GLSurfaceView$Renderer;

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mGl:Ljavax/microedition/khronos/opengles/GL10;

    invoke-interface {v2, v4, p3, p4}, Landroid/opengl/GLSurfaceView$Renderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    .line 435
    iput p3, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mWidth:I

    .line 436
    iput p4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHeight:I

    goto/16 :goto_3a

    .line 410
    .end local v1    # "sizeChanged":Z
    :catch_c3
    move-exception v0

    .line 412
    .restart local v0    # "e":Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;
    iget v2, v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;->code:I

    const/16 v4, 0x300d

    if-ne v2, v4, :cond_d3

    .line 413
    const-wide/16 v4, 0x32

    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    .line 414
    iget-boolean v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-nez v2, :cond_3a

    .line 418
    :cond_d3
    throw v0

    .line 420
    .end local v0    # "e":Lcom/samsung/musicplus/glwidget/GLTextureViewBase$GLException;
    :cond_d4
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    if-nez v4, :cond_98

    .line 421
    sget-object v2, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v4, "mEgl == null"

    invoke-static {v2, v4}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3a

    .restart local v1    # "sizeChanged":Z
    :cond_e1
    move v1, v2

    .line 432
    goto :goto_b4
.end method

.method private declared-synchronized handleTextureDestroyed()Z
    .registers 7

    .prologue
    .line 442
    monitor-enter p0

    :try_start_1
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 443
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_58

    if-eqz v1, :cond_49

    .line 445
    :try_start_b
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 448
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v1, :cond_29

    .line 449
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 451
    :cond_29
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v1, :cond_3a

    .line 452
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v1, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 454
    :cond_3a
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 455
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 456
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 457
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 458
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;
    :try_end_49
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_49} :catch_4f
    .catchall {:try_start_b .. :try_end_49} :catchall_58

    .line 463
    :cond_49
    :goto_49
    :try_start_49
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->stopRenderingThread()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_58

    .line 464
    const/4 v1, 0x1

    monitor-exit p0

    return v1

    .line 459
    :catch_4f
    move-exception v0

    .line 460
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    :try_start_50
    sget-object v1, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleTextureDestoyed"

    invoke-static {v1, v2, v0}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_57
    .catchall {:try_start_50 .. :try_end_57} :catchall_58

    goto :goto_49

    .line 442
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catchall_58
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method private declared-synchronized initGL(Landroid/graphics/SurfaceTexture;)Ljavax/microedition/khronos/opengles/GL10;
    .registers 11
    .param p1, "texture"    # Landroid/graphics/SurfaceTexture;

    .prologue
    const/4 v1, 0x0

    .line 240
    monitor-enter p0

    :try_start_2
    sget-object v4, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "initGL texture: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-boolean v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-eqz v4, :cond_27

    .line 242
    sget-object v4, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v5, "surface already destroyed 4"

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_25
    .catchall {:try_start_2 .. :try_end_25} :catchall_f2

    .line 293
    :goto_25
    monitor-exit p0

    return-object v1

    .line 245
    :cond_27
    :try_start_27
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurface:Landroid/graphics/SurfaceTexture;

    .line 247
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v4

    check-cast v4, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 249
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 250
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-ne v4, v5, :cond_46

    .line 251
    const-string v4, "eglGetDisplay failed"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->failRuntimeException(Ljava/lang/String;)V

    .line 254
    :cond_46
    const/4 v4, 0x2

    new-array v3, v4, [I

    .line 255
    .local v3, "version":[I
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v4, v5, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    move-result v4

    if-nez v4, :cond_58

    .line 256
    const-string v4, "eglInitialize failed"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->failRuntimeException(Ljava/lang/String;)V

    .line 259
    :cond_58
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->chooseEglConfig()Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 260
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    if-nez v4, :cond_67

    .line 261
    const-string v4, "eglConfig not initialized"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->failRuntimeException(Ljava/lang/String;)V

    .line 264
    :cond_67
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-direct {p0, v4, v5, v6}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->createContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 266
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurface:Landroid/graphics/SurfaceTexture;

    const/4 v8, 0x0

    invoke-interface {v4, v5, v6, v7, v8}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 268
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v4, :cond_8c

    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-ne v4, v5, :cond_91

    .line 269
    :cond_8c
    const-string v4, "createWindowSurface failed"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->failRuntimeException(Ljava/lang/String;)V

    .line 272
    :cond_91
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v6, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v7, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v8, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v4, v5, v6, v7, v8}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v4

    if-nez v4, :cond_a6

    .line 273
    const-string v4, "eglMakeCurrent failed"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->failRuntimeException(Ljava/lang/String;)V

    .line 276
    :cond_a6
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-virtual {v4}, Ljavax/microedition/khronos/egl/EGLContext;->getGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v1

    .line 277
    .local v1, "gl":Ljavax/microedition/khronos/opengles/GL;
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mGLWrapper:Landroid/opengl/GLSurfaceView$GLWrapper;

    if-eqz v4, :cond_b6

    .line 278
    iget-object v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mGLWrapper:Landroid/opengl/GLSurfaceView$GLWrapper;

    invoke-interface {v4, v1}, Landroid/opengl/GLSurfaceView$GLWrapper;->wrap(Ljavax/microedition/khronos/opengles/GL;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v1

    .line 281
    :cond_b6
    iget v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mDebugFlags:I

    and-int/lit8 v4, v4, 0x3

    if-eqz v4, :cond_d6

    .line 282
    const/4 v0, 0x0

    .line 283
    .local v0, "configFlags":I
    const/4 v2, 0x0

    .line 284
    .local v2, "log":Ljava/io/Writer;
    iget v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mDebugFlags:I

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_c6

    .line 285
    or-int/lit8 v0, v0, 0x1

    .line 287
    :cond_c6
    iget v4, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mDebugFlags:I

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_d2

    .line 288
    new-instance v2, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$LogWriter;

    .end local v2    # "log":Ljava/io/Writer;
    const/4 v4, 0x0

    invoke-direct {v2, v4}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$LogWriter;-><init>(Lcom/samsung/musicplus/glwidget/GLTextureViewBase$1;)V

    .line 290
    .restart local v2    # "log":Ljava/io/Writer;
    :cond_d2
    invoke-static {v1, v0, v2}, Landroid/opengl/GLDebugHelper;->wrap(Ljavax/microedition/khronos/opengles/GL;ILjava/io/Writer;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v1

    .line 292
    .end local v0    # "configFlags":I
    .end local v2    # "log":Ljava/io/Writer;
    :cond_d6
    sget-object v4, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "initGL end texture: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    check-cast v1, Ljavax/microedition/khronos/opengles/GL10;
    :try_end_f0
    .catchall {:try_start_27 .. :try_end_f0} :catchall_f2

    goto/16 :goto_25

    .line 240
    .end local v1    # "gl":Ljavax/microedition/khronos/opengles/GL;
    .end local v3    # "version":[I
    :catchall_f2
    move-exception v4

    monitor-exit p0

    throw v4
.end method


# virtual methods
.method public getDebugFlags()I
    .registers 2

    .prologue
    .line 83
    iget v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mDebugFlags:I

    return v0
.end method

.method public requestRender()V
    .registers 3

    .prologue
    const/4 v1, 0x3

    .line 108
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mSurfaceDestroyed:Z

    if-eqz v0, :cond_d

    .line 109
    sget-object v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "requestRender surface already destroyed"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    :goto_c
    return-void

    .line 113
    :cond_d
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 114
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_c
.end method

.method public setDebugFlags(I)V
    .registers 2
    .param p1, "debugFlags"    # I

    .prologue
    .line 74
    iput p1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mDebugFlags:I

    .line 75
    return-void
.end method

.method public setGLWrapper(Landroid/opengl/GLSurfaceView$GLWrapper;)V
    .registers 2
    .param p1, "glWrapper"    # Landroid/opengl/GLSurfaceView$GLWrapper;

    .prologue
    .line 100
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mGLWrapper:Landroid/opengl/GLSurfaceView$GLWrapper;

    .line 101
    return-void
.end method

.method public setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V
    .registers 2
    .param p1, "renderer"    # Landroid/opengl/GLSurfaceView$Renderer;

    .prologue
    .line 104
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderer:Landroid/opengl/GLSurfaceView$Renderer;

    .line 105
    return-void
.end method

.method protected startRenderingThread()V
    .registers 4

    .prologue
    .line 169
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mListener:Landroid/view/TextureView$SurfaceTextureListener;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 170
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderingThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_51

    .line 171
    sget-object v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "startRenderingThread"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    new-instance v0, Landroid/os/HandlerThread;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mThreadName:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderingThread:Landroid/os/HandlerThread;

    .line 173
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderingThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 174
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderingThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHandlerCallback:Landroid/os/Handler$Callback;

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mHandler:Landroid/os/Handler;

    .line 175
    sget-object v0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startRenderingThread done "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderingThread:Landroid/os/HandlerThread;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderingThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    :cond_51
    return-void
.end method

.method protected stopRenderingThread()V
    .registers 5

    .prologue
    .line 180
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderingThread:Landroid/os/HandlerThread;

    if-eqz v1, :cond_33

    .line 181
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderingThread:Landroid/os/HandlerThread;

    .line 182
    .local v0, "cur":Landroid/os/HandlerThread;
    sget-object v1, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stopRenderingThread "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->mRenderingThread:Landroid/os/HandlerThread;

    .line 184
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 185
    sget-object v1, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->LOG_TAG:Ljava/lang/String;

    const-string v2, "stopRenderingThread done"

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    .end local v0    # "cur":Landroid/os/HandlerThread;
    :cond_33
    return-void
.end method
