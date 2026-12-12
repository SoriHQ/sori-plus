.class Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;
.super Ljava/lang/Object;
.source "GLHolder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/layout/GLHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)V
    .registers 2

    .prologue
    .line 71
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 74
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-static {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->access$000(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Z

    move-result v1

    if-eqz v1, :cond_47

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-static {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->access$100(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    move-result-object v1

    if-eqz v1, :cond_47

    .line 75
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-static {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->access$200(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    move-result-object v1

    invoke-interface {v1}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->getSelectedDX()F

    move-result v1

    neg-float v1, v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-static {v2}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->access$200(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;

    move-result-object v2

    invoke-interface {v2}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayout;->getMaxSelectedDx()F

    move-result v2

    div-float v0, v1, v2

    .line 79
    .local v0, "fraction":F
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-static {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->access$100(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-static {v2}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->access$300(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;->onAnimationUpdate(Lcom/samsung/musicplus/glwidget/GLGalleryView;F)V

    .line 80
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-static {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->access$500(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GLHolder$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-static {v2}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->access$400(Lcom/samsung/musicplus/glwidget/layout/GLHolder;)Ljava/lang/Runnable;

    move-result-object v2

    const-wide/16 v3, 0x64

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 82
    .end local v0    # "fraction":F
    :cond_47
    return-void
.end method
