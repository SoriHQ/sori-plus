.class Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;
.super Ljava/lang/Object;
.source "GalleryLayoutBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->performanceTest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;)V
    .registers 2

    .prologue
    .line 791
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 794
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 795
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 796
    .local v0, "handler":Landroid/os/Handler;
    new-instance v1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2$1;-><init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 804
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 805
    return-void
.end method
