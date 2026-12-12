.class public Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;
.super Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
.source "SelectionListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SelectionViewHolder"
.end annotation


# instance fields
.field checkbox:Landroid/widget/CheckBox;

.field final synthetic this$1:Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;)V
    .registers 2

    .prologue
    .line 593
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;->this$1:Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/TrackListAdapter;)V

    return-void
.end method
