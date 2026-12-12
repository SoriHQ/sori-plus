.class public Lcom/samsung/musicplus/util/ListUtils$TrackListInfo;
.super Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
.source "ListUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ListUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TrackListInfo"
.end annotation


# direct methods
.method public constructor <init>(IJ)V
    .registers 7
    .param p1, "list"    # I
    .param p2, "audioId"    # J

    .prologue
    .line 503
    invoke-direct {p0}, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;-><init>()V

    .line 504
    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->getListContentType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_58

    .line 518
    :pswitch_a
    const-string v0, "MusicListUtils"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TrackListInfo > invalid track list : 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Did you miss something? audioId is < "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " >"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    :goto_36
    return-void

    .line 506
    :pswitch_37
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$AlbumTrackQueryArgs;

    invoke-direct {v0, p2, p3}, Lcom/samsung/musicplus/util/ListUtils$AlbumTrackQueryArgs;-><init>(J)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    goto :goto_36

    .line 509
    :pswitch_3f
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$ArtistTrackQueryArgs;

    invoke-direct {v0, p2, p3}, Lcom/samsung/musicplus/util/ListUtils$ArtistTrackQueryArgs;-><init>(J)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    goto :goto_36

    .line 512
    :pswitch_47
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$ComposerTrackQueryArgs;

    invoke-direct {v0, p2, p3}, Lcom/samsung/musicplus/util/ListUtils$ComposerTrackQueryArgs;-><init>(J)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    goto :goto_36

    .line 515
    :pswitch_4f
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$GenreTrackQueryArgs;

    invoke-direct {v0, p2, p3}, Lcom/samsung/musicplus/util/ListUtils$GenreTrackQueryArgs;-><init>(J)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    goto :goto_36

    .line 504
    nop

    :pswitch_data_58
    .packed-switch 0x2
        :pswitch_37
        :pswitch_3f
        :pswitch_a
        :pswitch_a
        :pswitch_4f
        :pswitch_a
        :pswitch_47
    .end packed-switch
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .registers 6
    .param p1, "list"    # I
    .param p2, "keyWord"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 451
    invoke-direct {p0}, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;-><init>()V

    .line 452
    const v0, 0x7f0e00a8

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 453
    const v0, 0x7f0f0008

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->numberOfTextId:I

    .line 454
    iput-boolean v2, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    .line 456
    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->getListContentType(I)I

    move-result v0

    sparse-switch v0, :sswitch_data_a4

    .line 496
    const-string v0, "MusicListUtils"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TrackListInfo > invalid track list : 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Did you miss something? keyWord is < "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " >"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    :goto_44
    return-void

    .line 458
    :sswitch_45
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$AllTrackQueryArgs;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ListUtils$AllTrackQueryArgs;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    goto :goto_44

    .line 461
    :sswitch_4d
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$AlbumTrackQueryArgs;

    invoke-direct {v0, p2}, Lcom/samsung/musicplus/util/ListUtils$AlbumTrackQueryArgs;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 464
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_44

    .line 467
    :sswitch_57
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$ArtistTrackQueryArgs;

    invoke-direct {v0, p2}, Lcom/samsung/musicplus/util/ListUtils$ArtistTrackQueryArgs;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 468
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_44

    .line 471
    :sswitch_61
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$ComposerTrackQueryArgs;

    invoke-direct {v0, p2}, Lcom/samsung/musicplus/util/ListUtils$ComposerTrackQueryArgs;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    goto :goto_44

    .line 474
    :sswitch_69
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$YearTrackQueryArgs;

    invoke-direct {v0, p2}, Lcom/samsung/musicplus/util/ListUtils$YearTrackQueryArgs;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    goto :goto_44

    .line 477
    :sswitch_71
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$GenreTrackQueryArgs;

    invoke-direct {v0, p2}, Lcom/samsung/musicplus/util/ListUtils$GenreTrackQueryArgs;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    goto :goto_44

    .line 480
    :sswitch_79
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$FolderTrackQueryArgs;

    invoke-direct {v0, p2}, Lcom/samsung/musicplus/util/ListUtils$FolderTrackQueryArgs;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    goto :goto_44

    .line 483
    :sswitch_81
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$PlaylistTrackQueryArgs;

    invoke-direct {v0, p2}, Lcom/samsung/musicplus/util/ListUtils$PlaylistTrackQueryArgs;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 484
    invoke-static {p2}, Lcom/samsung/musicplus/util/ListUtils;->access$000(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_91

    .line 485
    iput-boolean v2, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_44

    .line 487
    :cond_91
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_44

    .line 491
    :sswitch_94
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$SearchTrackQueryArgs;

    invoke-direct {v0, p2}, Lcom/samsung/musicplus/util/ListUtils$SearchTrackQueryArgs;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 492
    const v0, 0x7f0e00a7

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 493
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_44

    .line 456
    nop

    :sswitch_data_a4
    .sparse-switch
        0x1 -> :sswitch_45
        0x2 -> :sswitch_4d
        0x3 -> :sswitch_57
        0x4 -> :sswitch_81
        0x6 -> :sswitch_71
        0x7 -> :sswitch_79
        0x8 -> :sswitch_61
        0x9 -> :sswitch_69
        0x24 -> :sswitch_94
    .end sparse-switch
.end method
