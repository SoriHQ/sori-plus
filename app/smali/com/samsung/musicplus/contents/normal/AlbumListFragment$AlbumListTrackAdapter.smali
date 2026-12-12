.class Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumListTrackAdapter;
.super Lcom/samsung/musicplus/contents/TrackListNumberAdapter;
.source "AlbumListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/normal/AlbumListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlbumListTrackAdapter"
.end annotation


# static fields
.field private static final NUMBER_DOT:Ljava/lang/String; = "."


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/normal/AlbumListFragment;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 6
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I
    .param p4, "c"    # Landroid/database/Cursor;
    .param p5, "flags"    # I

    .prologue
    .line 180
    iput-object p1, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumListTrackAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/AlbumListFragment;

    .line 181
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/samsung/musicplus/contents/TrackListNumberAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 182
    return-void
.end method


# virtual methods
.method protected bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 9
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 200
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 201
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;

    .line 202
    .local v1, "vh":Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v0

    .line 203
    .local v0, "position":I
    iget-object v2, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumListTrackAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/AlbumListFragment;

    iget-object v3, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumListTrackAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/AlbumListFragment;

    invoke-static {v3}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->access$100(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->access$200(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;I)Z

    move-result v2

    if-nez v2, :cond_1d

    .line 204
    add-int/lit8 v0, v0, 0x1

    .line 206
    :cond_1d
    iget-object v2, v1, Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;->number:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    return-void
.end method

.method protected newTextView(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 186
    invoke-super {p0, p1}, Lcom/samsung/musicplus/contents/TrackListNumberAdapter;->newTextView(Landroid/view/View;)V

    .line 187
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;

    .line 188
    .local v0, "vh":Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;
    const v1, 0x7f0a006a

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    .line 189
    const v1, 0x7f0a006b

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    .line 190
    iget-object v1, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumListTrackAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/AlbumListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->access$000(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 191
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 195
    :goto_2e
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 196
    return-void

    .line 193
    :cond_32
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2e
.end method
