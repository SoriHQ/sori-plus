.class Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout$1;
.super Landroid/os/Handler;
.source "EtcFrameLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout;)V
    .registers 2

    .prologue
    .line 43
    iput-object p1, p0, Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout$1;->this$0:Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 47
    iget-object v0, p0, Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout$1;->this$0:Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout;->access$002(Lcom/samsung/musicplus/widget/scroll/EtcFrameLayout;Z)Z

    .line 48
    return-void
.end method
