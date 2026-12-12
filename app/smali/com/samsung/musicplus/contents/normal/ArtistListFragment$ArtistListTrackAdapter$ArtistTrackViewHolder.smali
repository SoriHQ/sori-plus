.class Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;
.super Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;
.source "ArtistListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ArtistTrackViewHolder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;

.field titleImage:Landroid/widget/ImageView;

.field titleLayout:Landroid/view/View;

.field titleText:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;)V
    .registers 2

    .prologue
    .line 266
    iput-object p1, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->this$0:Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;-><init>(Lcom/samsung/musicplus/contents/TrackListNumberAdapter;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;Lcom/samsung/musicplus/contents/normal/ArtistListFragment$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;
    .param p2, "x1"    # Lcom/samsung/musicplus/contents/normal/ArtistListFragment$1;

    .prologue
    .line 266
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;-><init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;)V

    return-void
.end method
