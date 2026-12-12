.class Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack$1;
.super Ljava/lang/Object;
.source "TabHostTabTalkBack.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack;-><init>(Landroid/content/Context;Landroid/widget/TabHost;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack;)V
    .registers 2

    .prologue
    .line 19
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack$1;->this$0:Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 23
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack$1;->this$0:Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack;->access$000(Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack;)Landroid/widget/TabHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->sendAccessibilityEvent(I)V

    .line 25
    return-void
.end method
