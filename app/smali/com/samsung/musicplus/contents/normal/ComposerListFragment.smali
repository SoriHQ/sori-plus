.class public Lcom/samsung/musicplus/contents/normal/ComposerListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;
.source "ComposerListFragment.java"


# static fields
.field private static final PREF_KEY_COMPOSER_VIEW_TYPE:Ljava/lang/String; = "composer_view_type"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;-><init>()V

    return-void
.end method


# virtual methods
.method protected createAdapter()Landroid/widget/CursorAdapter;
    .registers 7

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 21
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 22
    .local v0, "a":Landroid/app/Activity;
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 23
    new-instance v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter;

    const v2, 0x7f040015

    invoke-direct {v1, v0, v2, v5, v4}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 29
    :goto_16
    return-object v1

    .line 25
    :cond_17
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 26
    new-instance v1, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    const v3, 0x7f04001d

    invoke-direct {v1, v2, v3, v5, v4}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    goto :goto_16

    .line 29
    :cond_2c
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->createAdapter()Landroid/widget/CursorAdapter;

    move-result-object v1

    goto :goto_16
.end method

.method protected getPrefKey()Ljava/lang/String;
    .registers 2

    .prologue
    .line 42
    const-string v0, "composer_view_type"

    return-object v0
.end method

.method public onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V
    .registers 4
    .param p2, "data"    # Landroid/database/Cursor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Loader",
            "<",
            "Landroid/database/Cursor;",
            ">;",
            "Landroid/database/Cursor;",
            ")V"
        }
    .end annotation

    .prologue
    .line 34
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    .line 35
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p2}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_18

    .line 36
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 38
    :cond_18
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 15
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/contents/normal/ComposerListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method
