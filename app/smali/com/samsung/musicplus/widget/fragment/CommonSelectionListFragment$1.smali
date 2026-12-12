.class Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment$1;
.super Ljava/lang/Object;
.source "CommonSelectionListFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;)V
    .registers 2

    .prologue
    .line 147
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 151
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->invalidateActionMode()V

    .line 152
    return-void
.end method
