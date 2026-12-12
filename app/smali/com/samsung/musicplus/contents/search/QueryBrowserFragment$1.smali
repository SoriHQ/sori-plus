.class Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$1;
.super Landroid/os/Handler;
.source "QueryBrowserFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;)V
    .registers 2

    .prologue
    .line 177
    iput-object p1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$1;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 179
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_c

    .line 183
    :goto_5
    return-void

    .line 181
    :pswitch_6
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$1;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$100(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;)V

    goto :goto_5

    .line 179
    :pswitch_data_c
    .packed-switch 0xb
        :pswitch_6
    .end packed-switch
.end method
