.class Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment$AddToPlaylistAdapter;
.super Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;
.source "AddToPlaylistFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AddToPlaylistAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 6
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I
    .param p4, "c"    # Landroid/database/Cursor;
    .param p5, "flags"    # I

    .prologue
    .line 133
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment$AddToPlaylistAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;

    .line 134
    invoke-direct/range {p0 .. p5}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;-><init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 135
    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;Landroid/content/Context;ILandroid/database/Cursor;ILcom/samsung/musicplus/contents/extra/AddToPlaylistFragment$1;)V
    .registers 7
    .param p1, "x0"    # Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;
    .param p2, "x1"    # Landroid/content/Context;
    .param p3, "x2"    # I
    .param p4, "x3"    # Landroid/database/Cursor;
    .param p5, "x4"    # I
    .param p6, "x5"    # Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment$1;

    .prologue
    .line 131
    invoke-direct/range {p0 .. p5}, Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment$AddToPlaylistAdapter;-><init>(Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    return-void
.end method


# virtual methods
.method protected bindPlaylistItemView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 12
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    const/4 v4, 0x0

    .line 139
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;

    .line 140
    .local v7, "vh":Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;
    iget-object v0, v7, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    iget v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText1Index:I

    invoke-interface {p3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    iget-object v0, v7, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    if-eqz v0, :cond_31

    .line 142
    iget-object v0, v7, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 143
    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getArtKey(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 144
    .local v5, "plid":J
    invoke-static {}, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;->getPlaylistItemProgress()Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;

    move-result-object v0

    iget-object v2, v7, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->thumbnail:Landroid/widget/ImageView;

    iget-object v3, v7, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    move-object v1, p2

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;->updateListView(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;ZJ)V

    .line 147
    .end local v5    # "plid":J
    :cond_31
    return-void
.end method
