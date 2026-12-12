.class public Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
.source "PlayListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "PlaylistTabHolder"
.end annotation


# instance fields
.field public duration:Landroid/widget/TextView;

.field final synthetic this$1:Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;


# direct methods
.method protected constructor <init>(Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;)V
    .registers 2

    .prologue
    .line 564
    iput-object p1, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->this$1:Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/CommonListAdapter;)V

    return-void
.end method
