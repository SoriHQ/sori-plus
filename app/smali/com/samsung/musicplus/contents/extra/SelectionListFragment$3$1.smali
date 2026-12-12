.class Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3$1;
.super Landroid/os/Handler;
.source "SelectionListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;)V
    .registers 2

    .prologue
    .line 394
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3$1;->this$1:Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 397
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_e

    .line 404
    :goto_5
    return-void

    .line 399
    :pswitch_6
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3$1;->this$1:Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->access$402(Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;Z)Z

    goto :goto_5

    .line 397
    nop

    :pswitch_data_e
    .packed-switch 0x3e8
        :pswitch_6
    .end packed-switch
.end method
