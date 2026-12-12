.class Lcom/samsung/musicplus/widget/tab/TabHostTab$1;
.super Ljava/lang/Object;
.source "TabHostTab.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/tab/TabHostTab;->setEnableTab(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/tab/TabHostTab;

.field final synthetic val$enable:Z


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/tab/TabHostTab;Z)V
    .registers 3

    .prologue
    .line 171
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab$1;->this$0:Lcom/samsung/musicplus/widget/tab/TabHostTab;

    iput-boolean p2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab$1;->val$enable:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4
    .param p1, "arg0"    # Landroid/view/View;
    .param p2, "arg1"    # Landroid/view/MotionEvent;

    .prologue
    .line 175
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab$1;->val$enable:Z

    if-eqz v0, :cond_6

    .line 176
    const/4 v0, 0x0

    .line 178
    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    goto :goto_5
.end method
