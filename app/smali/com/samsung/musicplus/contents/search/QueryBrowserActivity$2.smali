.class Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$2;
.super Ljava/lang/Object;
.source "QueryBrowserActivity.java"

# interfaces
.implements Landroid/widget/SearchView$OnCloseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->setSearchView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;)V
    .registers 2

    .prologue
    .line 162
    iput-object p1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$2;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()Z
    .registers 2

    .prologue
    .line 165
    const/4 v0, 0x1

    return v0
.end method
