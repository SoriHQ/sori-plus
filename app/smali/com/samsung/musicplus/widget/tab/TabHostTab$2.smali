.class Lcom/samsung/musicplus/widget/tab/TabHostTab$2;
.super Ljava/lang/Object;
.source "TabHostTab.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/tab/TabHostTab;->onTabChanged(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/tab/TabHostTab;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/tab/TabHostTab;)V
    .registers 2

    .prologue
    .line 238
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab$2;->this$0:Lcom/samsung/musicplus/widget/tab/TabHostTab;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 242
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab$2;->this$0:Lcom/samsung/musicplus/widget/tab/TabHostTab;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/tab/TabHostTab;->access$000(Lcom/samsung/musicplus/widget/tab/TabHostTab;)V

    .line 243
    return-void
.end method
