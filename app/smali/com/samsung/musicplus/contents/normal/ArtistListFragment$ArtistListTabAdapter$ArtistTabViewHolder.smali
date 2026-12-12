.class Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
.source "ArtistListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ArtistTabViewHolder"
.end annotation


# instance fields
.field dummy:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;

.field thumbnails:[Landroid/widget/ImageView;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;)V
    .registers 2

    .prologue
    .line 122
    iput-object p1, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->this$0:Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/CommonListAdapter;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;Lcom/samsung/musicplus/contents/normal/ArtistListFragment$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;
    .param p2, "x1"    # Lcom/samsung/musicplus/contents/normal/ArtistListFragment$1;

    .prologue
    .line 122
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;-><init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;)V

    return-void
.end method
