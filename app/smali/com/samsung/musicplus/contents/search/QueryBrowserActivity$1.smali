.class Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$1;
.super Ljava/lang/Object;
.source "QueryBrowserActivity.java"

# interfaces
.implements Lcom/samsung/musicplus/widget/DispatchKeyRelativeLayout$KeyPadDisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->setKeyPadListener()V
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
    .line 138
    iput-object p1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$1;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSoftKeyboardShow(Z)V
    .registers 4
    .param p1, "isShowing"    # Z

    .prologue
    .line 141
    iget-object v1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$1;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->access$000(Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;)Lcom/samsung/musicplus/player/MiniPlayer;

    move-result-object v0

    .line 142
    .local v0, "m":Lcom/samsung/musicplus/player/MiniPlayer;
    if-eqz v0, :cond_b

    .line 143
    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/player/MiniPlayer;->setSoftKeyVisibility(Z)V

    .line 145
    :cond_b
    return-void
.end method
