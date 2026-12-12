.class Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout$1;
.super Landroid/os/Handler;
.source "MusicFrameLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout;)V
    .registers 2

    .prologue
    .line 57
    iput-object p1, p0, Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout$1;->this$0:Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 61
    iget-object v0, p0, Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout$1;->this$0:Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout;->access$002(Lcom/samsung/musicplus/widget/scroll/MusicFrameLayout;Z)Z

    .line 62
    return-void
.end method
