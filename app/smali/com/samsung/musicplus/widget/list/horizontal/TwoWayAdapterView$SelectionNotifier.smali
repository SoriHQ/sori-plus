.class Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;
.super Landroid/os/Handler;
.source "TwoWayAdapterView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SelectionNotifier"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;)V
    .registers 2

    .prologue
    .line 860
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>.SelectionNotifier;"
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;
    .param p2, "x1"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$1;

    .prologue
    .line 860
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>.SelectionNotifier;"
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;-><init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 862
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>.SelectionNotifier;"
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    if-eqz v0, :cond_a

    .line 866
    invoke-virtual {p0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 870
    :goto_9
    return-void

    .line 868
    :cond_a
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->access$000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;)V

    goto :goto_9
.end method
