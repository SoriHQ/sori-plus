.class Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2$1;
.super Ljava/lang/Object;
.source "GalleryLayoutBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;)V
    .registers 2

    .prologue
    .line 796
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2$1;->this$1:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 799
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2$1;->this$1:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;

    iget-object v0, v0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->access$100(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)V

    .line 801
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 802
    return-void
.end method
