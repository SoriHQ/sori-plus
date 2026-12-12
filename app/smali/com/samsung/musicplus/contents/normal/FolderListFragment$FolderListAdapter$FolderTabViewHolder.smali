.class Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
.source "FolderListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FolderTabViewHolder"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;)V
    .registers 2

    .prologue
    .line 70
    iput-object p1, p0, Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;->this$1:Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/CommonListAdapter;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;Lcom/samsung/musicplus/contents/normal/FolderListFragment$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;
    .param p2, "x1"    # Lcom/samsung/musicplus/contents/normal/FolderListFragment$1;

    .prologue
    .line 70
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;-><init>(Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;)V

    return-void
.end method
