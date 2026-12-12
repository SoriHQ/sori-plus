.class Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
.source "QueryBrowserFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueryBrowserViewHolder"
.end annotation


# instance fields
.field customDivider:Landroid/widget/RelativeLayout;

.field final synthetic this$1:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;

.field titleLayout:Landroid/view/View;

.field titleText:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;)V
    .registers 2

    .prologue
    .line 405
    iput-object p1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->this$1:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/CommonListAdapter;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;
    .param p2, "x1"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$1;

    .prologue
    .line 405
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;-><init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;)V

    return-void
.end method
