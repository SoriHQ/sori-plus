.class Lcom/samsung/musicplus/glwidget/GLTextureViewBase$2;
.super Ljava/lang/Object;
.source "GLTextureViewBase.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/glwidget/GLTextureViewBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/glwidget/GLTextureViewBase;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)V
    .registers 2

    .prologue
    .line 467
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$2;->this$0:Lcom/samsung/musicplus/glwidget/GLTextureViewBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v0, 0x0

    .line 470
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_2c

    .line 480
    :goto_6
    :pswitch_6
    return v0

    .line 473
    :pswitch_7
    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$2;->this$0:Lcom/samsung/musicplus/glwidget/GLTextureViewBase;

    iget v1, p1, Landroid/os/Message;->what:I

    if-nez v1, :cond_1c

    const/4 v0, 0x1

    move v1, v0

    :goto_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/SurfaceTexture;

    iget v3, p1, Landroid/os/Message;->arg1:I

    iget v4, p1, Landroid/os/Message;->arg2:I

    invoke-static {v2, v1, v0, v3, v4}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->access$500(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;ZLandroid/graphics/SurfaceTexture;II)Z

    move-result v0

    goto :goto_6

    :cond_1c
    move v1, v0

    goto :goto_f

    .line 476
    :pswitch_1e
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$2;->this$0:Lcom/samsung/musicplus/glwidget/GLTextureViewBase;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->access$600(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)Z

    move-result v0

    goto :goto_6

    .line 478
    :pswitch_25
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/GLTextureViewBase$2;->this$0:Lcom/samsung/musicplus/glwidget/GLTextureViewBase;

    invoke-static {v0}, Lcom/samsung/musicplus/glwidget/GLTextureViewBase;->access$700(Lcom/samsung/musicplus/glwidget/GLTextureViewBase;)Z

    move-result v0

    goto :goto_6

    .line 470
    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_7
        :pswitch_1e
        :pswitch_25
    .end packed-switch
.end method
