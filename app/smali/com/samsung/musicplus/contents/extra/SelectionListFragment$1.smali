.class Lcom/samsung/musicplus/contents/extra/SelectionListFragment$1;
.super Ljava/lang/Object;
.source "SelectionListFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V
    .registers 2

    .prologue
    .line 192
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 196
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$000(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V

    .line 197
    return-void
.end method
