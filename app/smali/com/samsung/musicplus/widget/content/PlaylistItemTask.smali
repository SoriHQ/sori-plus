.class public Lcom/samsung/musicplus/widget/content/PlaylistItemTask;
.super Landroid/os/AsyncTask;
.source "PlaylistItemTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Object;",
        "Ljava/lang/Object;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private final DEBUG:Z

.field private final PLAYLISTITEM_PROJECTION:[Ljava/lang/String;

.field private final TAG:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mImageView:Landroid/widget/ImageView;

.field private mInfo:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Long;",
            "Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mIsShowTotal:Z

.field private mPlaylistId:J

.field private mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

.field private mText1:Landroid/widget/TextView;

.field private mText2:Landroid/widget/TextView;

.field private mViewType:I


# direct methods
.method public constructor <init>()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 56
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 35
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mIsShowTotal:Z

    .line 47
    const-string v0, "MusicUi"

    iput-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->TAG:Ljava/lang/String;

    .line 49
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->DEBUG:Z

    .line 51
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "album_id"

    aput-object v2, v0, v1

    const-string v1, "duration"

    aput-object v1, v0, v3

    iput-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->PLAYLISTITEM_PROJECTION:[Ljava/lang/String;

    .line 57
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;JILjava/util/HashMap;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "image"    # Landroid/widget/ImageView;
    .param p3, "text"    # Landroid/widget/TextView;
    .param p4, "playlistId"    # J
    .param p6, "viewType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/widget/ImageView;",
            "Landroid/widget/TextView;",
            "JI",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Long;",
            "Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p7, "hash":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Long;Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;>;"
    const/4 v3, 0x1

    .line 61
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 35
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mIsShowTotal:Z

    .line 47
    const-string v0, "MusicUi"

    iput-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->TAG:Ljava/lang/String;

    .line 49
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->DEBUG:Z

    .line 51
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "album_id"

    aput-object v2, v0, v1

    const-string v1, "duration"

    aput-object v1, v0, v3

    iput-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->PLAYLISTITEM_PROJECTION:[Ljava/lang/String;

    .line 62
    iput-object p1, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    .line 63
    iput-object p2, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mImageView:Landroid/widget/ImageView;

    .line 64
    iput-object p3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    .line 65
    iput-wide p4, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mPlaylistId:J

    .line 66
    iput p6, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mViewType:I

    .line 67
    iput-object p7, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mInfo:Ljava/util/HashMap;

    .line 68
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;JZLjava/util/HashMap;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "image"    # Landroid/widget/ImageView;
    .param p3, "text"    # Landroid/widget/TextView;
    .param p4, "playlistId"    # J
    .param p6, "isShowTotal"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/widget/ImageView;",
            "Landroid/widget/TextView;",
            "JZ",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Long;",
            "Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p7, "hash":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Long;Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;>;"
    const/4 v3, 0x1

    .line 84
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 35
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mIsShowTotal:Z

    .line 47
    const-string v0, "MusicUi"

    iput-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->TAG:Ljava/lang/String;

    .line 49
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->DEBUG:Z

    .line 51
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "album_id"

    aput-object v2, v0, v1

    const-string v1, "duration"

    aput-object v1, v0, v3

    iput-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->PLAYLISTITEM_PROJECTION:[Ljava/lang/String;

    .line 85
    iput-object p1, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    .line 86
    iput-object p2, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mImageView:Landroid/widget/ImageView;

    .line 87
    iput-object p3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    .line 88
    iput-wide p4, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mPlaylistId:J

    .line 89
    iput-object p7, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mInfo:Ljava/util/HashMap;

    .line 90
    iput-boolean p6, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mIsShowTotal:Z

    .line 91
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;JILjava/util/HashMap;)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "image"    # Landroid/widget/ImageView;
    .param p3, "text1"    # Landroid/widget/TextView;
    .param p4, "text2"    # Landroid/widget/TextView;
    .param p5, "playlistId"    # J
    .param p7, "viewType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/widget/ImageView;",
            "Landroid/widget/TextView;",
            "Landroid/widget/TextView;",
            "JI",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Long;",
            "Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p8, "hash":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Long;Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;>;"
    const/4 v3, 0x1

    .line 72
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 35
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mIsShowTotal:Z

    .line 47
    const-string v0, "MusicUi"

    iput-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->TAG:Ljava/lang/String;

    .line 49
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->DEBUG:Z

    .line 51
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "album_id"

    aput-object v2, v0, v1

    const-string v1, "duration"

    aput-object v1, v0, v3

    iput-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->PLAYLISTITEM_PROJECTION:[Ljava/lang/String;

    .line 73
    iput-object p1, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    .line 74
    iput-object p2, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mImageView:Landroid/widget/ImageView;

    .line 75
    iput-object p3, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    .line 76
    iput-object p4, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText2:Landroid/widget/TextView;

    .line 77
    iput-wide p5, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mPlaylistId:J

    .line 78
    iput p7, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mViewType:I

    .line 79
    iput-object p8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mInfo:Ljava/util/HashMap;

    .line 80
    return-void
.end method

.method private getArtworkInBackground(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "iv"    # Landroid/widget/ImageView;
    .param p3, "artKey"    # Ljava/lang/Object;

    .prologue
    .line 237
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtLoader;->getAlbumArtLoader()Lcom/samsung/musicplus/util/IAlbumArtLoader;

    move-result-object v0

    .line 238
    .local v0, "loader":Lcom/samsung/musicplus/util/IAlbumArtLoader;
    iget v1, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mViewType:I

    if-nez v1, :cond_1f

    .line 239
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0c0013

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    .line 240
    .local v5, "size":I
    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    const v6, 0x7f02002a

    move-object v1, p1

    move-object v3, p3

    move-object v4, p2

    invoke-interface/range {v0 .. v6}, Lcom/samsung/musicplus/util/IAlbumArtLoader;->loadArtwork(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;Landroid/widget/ImageView;II)V

    .line 247
    :goto_1e
    return-void

    .line 243
    .end local v5    # "size":I
    :cond_1f
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0c0015

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    .line 244
    .restart local v5    # "size":I
    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    const v6, 0x7f020029

    move-object v1, p1

    move-object v3, p3

    move-object v4, p2

    invoke-interface/range {v0 .. v6}, Lcom/samsung/musicplus/util/IAlbumArtLoader;->loadGridArtwork(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;Landroid/widget/ImageView;II)V

    goto :goto_1e
.end method

.method private isSameTag()Z
    .registers 3

    .prologue
    .line 250
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 251
    .local v0, "code":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    if-nez v1, :cond_15

    const/4 v1, 0x0

    :goto_d
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    .line 252
    const/4 v1, 0x0

    .line 254
    :goto_14
    return v1

    .line 251
    :cond_15
    iget-object v1, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    goto :goto_d

    .line 254
    :cond_1c
    const/4 v1, 0x1

    goto :goto_14
.end method

.method private updateView(Z)V
    .registers 15
    .param p1, "isPreExecute"    # Z

    .prologue
    .line 176
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->isSameTag()Z

    move-result v8

    if-nez v8, :cond_7

    .line 233
    :cond_6
    :goto_6
    return-void

    .line 179
    :cond_7
    const/4 v2, 0x0

    .line 180
    .local v2, "count":I
    const/4 v7, 0x0

    .line 181
    .local v7, "total":I
    const-wide/16 v0, -0x1

    .line 182
    .local v0, "albumId":J
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mInfo:Ljava/util/HashMap;

    iget-wide v9, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mPlaylistId:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;

    .line 183
    .local v6, "info":Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;
    if-eqz v6, :cond_22

    .line 184
    iget v2, v6, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;->mCount:I

    .line 185
    iget-wide v8, v6, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;->mTime:J

    long-to-int v7, v8

    .line 186
    iget-wide v0, v6, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;->mAlbumId:J

    .line 189
    :cond_22
    const-string v8, "MusicUi"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "isPreExecute = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " playlistId = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-wide v10, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mPlaylistId:J

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " hash = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " PlaylistSongInfo info = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " count = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " total = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " albumId = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    if-lez v2, :cond_d4

    .line 195
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f0f0008

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-virtual {v8, v9, v2, v10}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 199
    .local v3, "countText":Ljava/lang/String;
    :goto_95
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    int-to-long v9, v7

    invoke-static {v8, v9, v10}, Lcom/samsung/musicplus/util/UiUtils;->makeTimeString(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v5

    .line 200
    .local v5, "durationText":Ljava/lang/String;
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText2:Landroid/widget/TextView;

    if-eqz v8, :cond_e2

    .line 201
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText2:Landroid/widget/TextView;

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    :goto_aa
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mImageView:Landroid/widget/ImageView;

    if-eqz v8, :cond_6

    .line 217
    const-wide/16 v8, -0x1

    cmp-long v8, v0, v8

    if-eqz v8, :cond_137

    .line 218
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mImageView:Landroid/widget/ImageView;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 220
    iget v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mViewType:I

    if-nez v8, :cond_12b

    .line 221
    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getCachedArtwork(J)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 225
    .local v4, "d":Landroid/graphics/drawable/Drawable;
    :goto_c5
    if-nez v4, :cond_130

    .line 226
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mImageView:Landroid/widget/ImageView;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-direct {p0, v8, v9, v10}, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->getArtworkInBackground(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;)V

    goto/16 :goto_6

    .line 197
    .end local v3    # "countText":Ljava/lang/String;
    .end local v4    # "d":Landroid/graphics/drawable/Drawable;
    .end local v5    # "durationText":Ljava/lang/String;
    :cond_d4
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f0e00a8

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "countText":Ljava/lang/String;
    goto :goto_95

    .line 204
    .restart local v5    # "durationText":Ljava/lang/String;
    :cond_e2
    iget-boolean v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mIsShowTotal:Z

    if-eqz v8, :cond_125

    .line 205
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " / "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " / "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    invoke-static {v10, v5}, Lcom/samsung/musicplus/util/UiUtils;->getDurationTalkback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_aa

    .line 209
    :cond_125
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_aa

    .line 223
    :cond_12b
    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getGridCachedArtwork(J)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .restart local v4    # "d":Landroid/graphics/drawable/Drawable;
    goto :goto_c5

    .line 228
    :cond_130
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v8, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_6

    .line 231
    .end local v4    # "d":Landroid/graphics/drawable/Drawable;
    :cond_137
    iget-object v8, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mImageView:Landroid/widget/ImageView;

    const v9, 0x7f020029

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_6
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .registers 21
    .param p1, "obj"    # [Ljava/lang/Object;

    .prologue
    .line 109
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->isSameTag()Z

    move-result v16

    if-nez v16, :cond_d

    .line 110
    const/16 v16, 0x0

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    .line 164
    :cond_c
    :goto_c
    return-object v16

    .line 112
    :cond_d
    const/4 v10, 0x0

    .line 113
    .local v10, "count":I
    const-wide/16 v13, 0x0

    .line 114
    .local v13, "totalDuration":J
    const/4 v15, 0x0

    .line 115
    .local v15, "update":Z
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    move-object/from16 v16, v0

    if-eqz v16, :cond_136

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    move-object/from16 v16, v0

    if-eqz v16, :cond_136

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    move-object/from16 v16, v0

    if-eqz v16, :cond_136

    .line 116
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 117
    .local v2, "resolver":Landroid/content/ContentResolver;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->PLAYLISTITEM_PROJECTION:[Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v5, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v7, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 120
    .local v9, "c":Landroid/database/Cursor;
    const-wide/16 v7, -0x1

    .line 122
    .local v7, "albumId":J
    if-eqz v9, :cond_132

    :try_start_64
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v16

    if-eqz v16, :cond_132

    .line 123
    invoke-interface {v9}, Landroid/database/Cursor;->getCount()I
    :try_end_6d
    .catchall {:try_start_64 .. :try_end_6d} :catchall_124

    move-result v4

    .line 124
    .end local v10    # "count":I
    .local v4, "count":I
    if-lez v4, :cond_12f

    .line 125
    const-wide/16 v5, 0x0

    .line 127
    .end local v13    # "totalDuration":J
    .local v5, "totalDuration":J
    :goto_72
    const/16 v16, 0x0

    :try_start_74
    move/from16 v0, v16

    invoke-interface {v9, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 129
    :cond_7a
    const/16 v16, 0x1

    move/from16 v0, v16

    invoke-interface {v9, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    .line 130
    .local v11, "duration":J
    const-wide/16 v16, 0x0

    cmp-long v16, v11, v16

    if-lez v16, :cond_8e

    .line 131
    const-wide/16 v16, 0x3e8

    div-long v16, v11, v16

    add-long v5, v5, v16

    .line 133
    :cond_8e
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v16

    if-nez v16, :cond_7a

    .line 138
    .end local v11    # "duration":J
    :goto_94
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/widget/TextView;->isAttachedToWindow()Z

    move-result v16

    if-nez v16, :cond_ad

    .line 139
    const/16 v16, 0x0

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_a5
    .catchall {:try_start_74 .. :try_end_a5} :catchall_12d

    move-result-object v16

    .line 158
    if-eqz v9, :cond_c

    .line 159
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    goto/16 :goto_c

    .line 141
    :cond_ad
    :try_start_ad
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mInfo:Ljava/util/HashMap;

    move-object/from16 v16, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mPlaylistId:J

    move-wide/from16 v17, v0

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    invoke-virtual/range {v16 .. v17}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;

    .line 142
    .local v3, "info":Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;
    if-nez v3, :cond_ed

    .line 143
    new-instance v3, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;

    .end local v3    # "info":Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;
    invoke-direct/range {v3 .. v8}, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;-><init>(IJJ)V

    .line 144
    .restart local v3    # "info":Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mInfo:Ljava/util/HashMap;

    move-object/from16 v16, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mPlaylistId:J

    move-wide/from16 v17, v0

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e1
    .catchall {:try_start_ad .. :try_end_e1} :catchall_12d

    .line 145
    const/4 v15, 0x1

    .line 158
    :cond_e2
    :goto_e2
    if-eqz v9, :cond_e7

    .line 159
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 164
    .end local v2    # "resolver":Landroid/content/ContentResolver;
    .end local v3    # "info":Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;
    .end local v7    # "albumId":J
    .end local v9    # "c":Landroid/database/Cursor;
    :cond_e7
    :goto_e7
    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    goto/16 :goto_c

    .line 148
    .restart local v2    # "resolver":Landroid/content/ContentResolver;
    .restart local v3    # "info":Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;
    .restart local v7    # "albumId":J
    .restart local v9    # "c":Landroid/database/Cursor;
    :cond_ed
    :try_start_ed
    iget v0, v3, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;->mCount:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ne v0, v4, :cond_105

    iget-wide v0, v3, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;->mTime:J

    move-wide/from16 v16, v0

    cmp-long v16, v16, v5

    if-nez v16, :cond_105

    iget-wide v0, v3, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;->mAlbumId:J

    move-wide/from16 v16, v0

    cmp-long v16, v16, v7

    if-eqz v16, :cond_e2

    .line 150
    :cond_105
    iput v4, v3, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;->mCount:I

    .line 151
    iput-wide v5, v3, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;->mTime:J

    .line 152
    iput-wide v7, v3, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;->mAlbumId:J

    .line 153
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mInfo:Ljava/util/HashMap;

    move-object/from16 v16, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mPlaylistId:J

    move-wide/from16 v17, v0

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_122
    .catchall {:try_start_ed .. :try_end_122} :catchall_12d

    .line 154
    const/4 v15, 0x1

    goto :goto_e2

    .line 158
    .end local v3    # "info":Lcom/samsung/musicplus/widget/content/PlaylistItemProgress$PlaylistSongInfo;
    .end local v4    # "count":I
    .end local v5    # "totalDuration":J
    .restart local v10    # "count":I
    .restart local v13    # "totalDuration":J
    :catchall_124
    move-exception v16

    move-wide v5, v13

    .end local v13    # "totalDuration":J
    .restart local v5    # "totalDuration":J
    move v4, v10

    .end local v10    # "count":I
    .restart local v4    # "count":I
    :goto_127
    if-eqz v9, :cond_12c

    .line 159
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    :cond_12c
    throw v16

    .line 158
    :catchall_12d
    move-exception v16

    goto :goto_127

    .end local v5    # "totalDuration":J
    .restart local v13    # "totalDuration":J
    :cond_12f
    move-wide v5, v13

    .end local v13    # "totalDuration":J
    .restart local v5    # "totalDuration":J
    goto/16 :goto_72

    .end local v4    # "count":I
    .end local v5    # "totalDuration":J
    .restart local v10    # "count":I
    .restart local v13    # "totalDuration":J
    :cond_132
    move-wide v5, v13

    .end local v13    # "totalDuration":J
    .restart local v5    # "totalDuration":J
    move v4, v10

    .end local v10    # "count":I
    .restart local v4    # "count":I
    goto/16 :goto_94

    .end local v2    # "resolver":Landroid/content/ContentResolver;
    .end local v4    # "count":I
    .end local v5    # "totalDuration":J
    .end local v7    # "albumId":J
    .end local v9    # "c":Landroid/database/Cursor;
    .restart local v10    # "count":I
    .restart local v13    # "totalDuration":J
    :cond_136
    move-wide v5, v13

    .end local v13    # "totalDuration":J
    .restart local v5    # "totalDuration":J
    move v4, v10

    .end local v10    # "count":I
    .restart local v4    # "count":I
    goto :goto_e7
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 27
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .registers 3
    .param p1, "result"    # Ljava/lang/Boolean;

    .prologue
    .line 169
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 170
    iget-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_11

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 171
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->updateView(Z)V

    .line 173
    :cond_11
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 27
    check-cast p1, Ljava/lang/Boolean;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected onPreExecute()V
    .registers 4

    .prologue
    .line 95
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 96
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$PlaylistTrackQueryArgs;

    iget-wide v1, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mPlaylistId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/util/ListUtils$PlaylistTrackQueryArgs;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 99
    iget-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 100
    iget-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    .line 102
    :cond_25
    iget-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mText1:Landroid/widget/TextView;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_31

    .line 103
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/widget/content/PlaylistItemTask;->updateView(Z)V

    .line 105
    :cond_31
    return-void
.end method
