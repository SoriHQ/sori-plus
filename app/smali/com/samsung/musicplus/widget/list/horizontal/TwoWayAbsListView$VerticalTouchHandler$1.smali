.class Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;
.super Ljava/lang/Object;
.source "TwoWayAbsListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;->onTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;

.field final synthetic val$child:Landroid/view/View;

.field final synthetic val$performClick:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$PerformClick;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;Landroid/view/View;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$PerformClick;)V
    .registers 4

    .prologue
    .line 4010
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;->this$1:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;

    iput-object p2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;->val$child:Landroid/view/View;

    iput-object p3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;->val$performClick:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$PerformClick;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 4012
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;->val$child:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 4013
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;->this$1:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 4014
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;->this$1:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    if-nez v0, :cond_1e

    .line 4015
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;->this$1:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;->val$performClick:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$PerformClick;

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 4017
    :cond_1e
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler$1;->this$1:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$VerticalTouchHandler;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    const/4 v1, -0x1

    iput v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mTouchMode:I

    .line 4018
    return-void
.end method
