.class Lcom/samsung/musicplus/glwidget/layout/FlatLayout$1;
.super Ljava/lang/Object;
.source "FlatLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/layout/FlatLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/glwidget/layout/FlatLayout;)V
    .registers 2

    .prologue
    .line 448
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 451
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    invoke-static {v1}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->access$000(Lcom/samsung/musicplus/glwidget/layout/FlatLayout;)[Lcom/samsung/musicplus/glwidget/model/BitmapModel;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/musicplus/glwidget/model/ModelUtils;->hasStartedAnimation([Lcom/samsung/musicplus/glwidget/model/AnimationModel;)Z

    move-result v1

    if-nez v1, :cond_18

    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    invoke-static {v1}, Lcom/samsung/musicplus/glwidget/layout/FlatLayout;->access$100(Lcom/samsung/musicplus/glwidget/layout/FlatLayout;)[Lcom/samsung/musicplus/glwidget/model/ViewModel;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/musicplus/glwidget/model/ModelUtils;->hasStartedAnimation([Lcom/samsung/musicplus/glwidget/model/AnimationModel;)Z

    move-result v1

    if-eqz v1, :cond_2a

    :cond_18
    const/4 v0, 0x1

    .line 452
    .local v0, "more":Z
    :goto_19
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    iget-object v1, v1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->requestRender()V

    .line 453
    if-eqz v0, :cond_29

    .line 454
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/FlatLayout$1;->this$0:Lcom/samsung/musicplus/glwidget/layout/FlatLayout;

    iget-object v1, v1, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v1, p0}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 456
    :cond_29
    return-void

    .line 451
    .end local v0    # "more":Z
    :cond_2a
    const/4 v0, 0x0

    goto :goto_19
.end method
