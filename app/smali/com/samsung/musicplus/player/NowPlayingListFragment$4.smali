.class Lcom/samsung/musicplus/player/NowPlayingListFragment$4;
.super Ljava/lang/Object;
.source "NowPlayingListFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/NowPlayingListFragment;->setCurrentPosition()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/NowPlayingListFragment;

.field final synthetic val$current:I

.field final synthetic val$lv:Landroid/widget/ListView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/NowPlayingListFragment;Landroid/widget/ListView;I)V
    .registers 4

    .prologue
    .line 409
    iput-object p1, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$4;->this$0:Lcom/samsung/musicplus/player/NowPlayingListFragment;

    iput-object p2, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$4;->val$lv:Landroid/widget/ListView;

    iput p3, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$4;->val$current:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 413
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$4;->val$lv:Landroid/widget/ListView;

    if-eqz v0, :cond_b

    .line 414
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$4;->val$lv:Landroid/widget/ListView;

    iget v1, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$4;->val$current:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    .line 416
    :cond_b
    return-void
.end method
