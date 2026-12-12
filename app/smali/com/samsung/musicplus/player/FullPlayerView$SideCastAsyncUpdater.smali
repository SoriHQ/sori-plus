.class public Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;
.super Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler;
.source "FullPlayerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/FullPlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SideCastAsyncUpdater"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/FullPlayerView;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/content/ContentResolver;)V
    .registers 9
    .param p2, "res"    # Landroid/content/ContentResolver;

    .prologue
    const/4 v4, 0x0

    .line 1807
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    .line 1808
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    invoke-static {p1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$3400(Lcom/samsung/musicplus/player/FullPlayerView;)[Ljava/lang/String;

    move-result-object v3

    move-object v0, p0

    move-object v1, p2

    move-object v5, v4

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler;-><init>(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 1809
    return-void
.end method

.method private compareSameSongList(Landroid/database/Cursor;Landroid/database/Cursor;)Z
    .registers 13
    .param p1, "newCursor"    # Landroid/database/Cursor;
    .param p2, "oldCursor"    # Landroid/database/Cursor;

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 1851
    if-nez p1, :cond_7

    if-nez p2, :cond_7

    .line 1882
    :cond_6
    :goto_6
    return v4

    .line 1855
    :cond_7
    if-nez p1, :cond_1d

    move v0, v5

    .line 1856
    .local v0, "newCount":I
    :goto_a
    if-nez p2, :cond_22

    move v2, v5

    .line 1858
    .local v2, "oldCount":I
    :goto_d
    if-nez v0, :cond_11

    if-eqz v2, :cond_6

    .line 1864
    :cond_11
    if-nez p1, :cond_15

    if-nez p2, :cond_1b

    :cond_15
    if-eqz p1, :cond_19

    if-eqz p2, :cond_1b

    :cond_19
    if-eq v0, v2, :cond_27

    :cond_1b
    move v4, v5

    .line 1866
    goto :goto_6

    .line 1855
    .end local v0    # "newCount":I
    .end local v2    # "oldCount":I
    :cond_1d
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v0

    goto :goto_a

    .line 1856
    .restart local v0    # "newCount":I
    :cond_22
    invoke-interface {p2}, Landroid/database/Cursor;->getCount()I

    move-result v2

    goto :goto_d

    .line 1869
    .restart local v2    # "oldCount":I
    :cond_27
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1870
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1871
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->getIdIndex(Landroid/database/Cursor;)I

    move-result v3

    .line 1872
    .local v3, "oldIndex":I
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->getIdIndex(Landroid/database/Cursor;)I

    move-result v1

    .line 1876
    .local v1, "newIndex":I
    :cond_35
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-interface {p2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-eqz v6, :cond_43

    move v4, v5

    .line 1877
    goto :goto_6

    .line 1879
    :cond_43
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    .line 1880
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-nez v6, :cond_35

    goto :goto_6
.end method

.method private getIdIndex(Landroid/database/Cursor;)I
    .registers 4
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 1844
    :try_start_0
    const-string v1, "audio_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_7

    move-result v1

    .line 1846
    :goto_6
    return v1

    .line 1845
    :catch_7
    move-exception v0

    .line 1846
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    const-string v1, "_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    goto :goto_6
.end method


# virtual methods
.method protected onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V
    .registers 10
    .param p1, "token"    # I
    .param p2, "cookie"    # Ljava/lang/Object;
    .param p3, "data"    # Landroid/database/Cursor;

    .prologue
    .line 1813
    const-string v1, "MusicSideCast"

    const-string v2, "onQueryComplete() start"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1816
    const/4 v0, 0x0

    .line 1818
    .local v0, "oldCursor":Landroid/database/Cursor;
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$3300(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    move-result-object v1

    if-eqz v1, :cond_1a

    .line 1819
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$3300(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryCursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    .line 1821
    :cond_1a
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    new-instance v2, Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v3, v3, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0c00ab

    const v5, 0x7f0c00ac

    invoke-direct {v2, v3, p3, v4, v5}, Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;II)V

    invoke-static {v1, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$3302(Lcom/samsung/musicplus/player/FullPlayerView;Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;)Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    .line 1825
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2700(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$3300(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setAdapter(Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;)V

    .line 1826
    invoke-direct {p0, p3, v0}, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->compareSameSongList(Landroid/database/Cursor;Landroid/database/Cursor;)Z

    move-result v1

    if-nez v1, :cond_51

    .line 1827
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$2700(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setSelection(I)V

    .line 1829
    :cond_51
    if-eqz v0, :cond_5c

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v1

    if-nez v1, :cond_5c

    .line 1830
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1832
    :cond_5c
    const-string v1, "MusicSideCast"

    const-string v2, "onQueryComplete() finish"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1839
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1, p3}, Lcom/samsung/musicplus/player/FullPlayerView;->access$3500(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/database/Cursor;)V

    .line 1840
    return-void
.end method
