.class Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer$1;
.super Ljava/lang/Object;
.source "GalleryLayoutBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;

.field final synthetic val$height:I

.field final synthetic val$width:I


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;II)V
    .registers 4

    .prologue
    .line 1218
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer$1;->this$1:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;

    iput p2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer$1;->val$width:I

    iput p3, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer$1;->val$height:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 1221
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer$1;->this$1:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer$1;->val$width:I

    iget v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$Renderer$1;->val$height:I

    invoke-static {v0, v1, v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$600(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;II)V

    .line 1222
    return-void
.end method
