.class Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$1;
.super Ljava/lang/Object;
.source "QueryBrowserFragment.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->newOtherView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;)V
    .registers 2

    .prologue
    .line 421
    iput-object p1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$1;->this$1:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 425
    const/4 v0, 0x1

    return v0
.end method
