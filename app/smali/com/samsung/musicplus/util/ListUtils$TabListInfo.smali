.class public Lcom/samsung/musicplus/util/ListUtils$TabListInfo;
.super Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
.source "ListUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ListUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TabListInfo"
.end annotation


# direct methods
.method public constructor <init>(I)V
    .registers 5
    .param p1, "list"    # I

    .prologue
    const/4 v1, 0x1

    .line 527
    invoke-direct {p0}, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;-><init>()V

    .line 528
    const v0, 0x7f0e00a8

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 529
    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->getListContentType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_c2

    .line 576
    const-string v0, "MusicListUtils"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TabListInfo > invalid tab list : 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Did you miss something?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    :goto_32
    return-void

    .line 531
    :pswitch_33
    const v0, 0x7f0e00a9

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 532
    const v0, 0x7f0f000a

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->numberOfTextId:I

    .line 533
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$AlbumTabQueryArgs;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ListUtils$AlbumTabQueryArgs;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 534
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_32

    .line 537
    :pswitch_47
    const v0, 0x7f0e00aa

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 538
    const v0, 0x7f0f000b

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->numberOfTextId:I

    .line 539
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$ArtistTabQueryArgs;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ListUtils$ArtistTabQueryArgs;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 540
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_32

    .line 543
    :pswitch_5b
    const v0, 0x7f0e00ab

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 544
    const v0, 0x7f0f000e

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->numberOfTextId:I

    .line 545
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$ComposerTabQueryArgs;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ListUtils$ComposerTabQueryArgs;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 546
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_32

    .line 549
    :pswitch_6f
    const v0, 0x7f0e00ae

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 550
    const v0, 0x7f0f000f

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->numberOfTextId:I

    .line 551
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$YearTabQueryArgs;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ListUtils$YearTabQueryArgs;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 554
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_32

    .line 557
    :pswitch_84
    const v0, 0x7f0e00ac

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 558
    const v0, 0x7f0f000c

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->numberOfTextId:I

    .line 559
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$GenreTabQueryArgs;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ListUtils$GenreTabQueryArgs;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 560
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_32

    .line 563
    :pswitch_98
    const v0, 0x7f0e00af

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 564
    const v0, 0x7f0f000d

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->numberOfTextId:I

    .line 565
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$FolderTabQueryArgs;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ListUtils$FolderTabQueryArgs;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 566
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto :goto_32

    .line 570
    :pswitch_ac
    const v0, 0x7f0e00ad

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    .line 571
    const v0, 0x7f0f0009

    iput v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->numberOfTextId:I

    .line 572
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$PlaylistTabQueryArgs;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ListUtils$PlaylistTabQueryArgs;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 573
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->showIndexView:Z

    goto/16 :goto_32

    .line 529
    nop

    :pswitch_data_c2
    .packed-switch 0x2
        :pswitch_33
        :pswitch_47
        :pswitch_ac
        :pswitch_ac
        :pswitch_84
        :pswitch_98
        :pswitch_5b
        :pswitch_6f
    .end packed-switch
.end method
