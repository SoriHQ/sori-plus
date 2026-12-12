.class public Lcom/samsung/musicplus/util/ListUtils$TrackQueryArgs;
.super Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
.source "ListUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ListUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TrackQueryArgs"
.end annotation


# direct methods
.method public constructor <init>(J)V
    .registers 6
    .param p1, "audioId"    # J

    .prologue
    .line 769
    invoke-direct {p0}, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;-><init>()V

    .line 770
    sget-object v0, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    .line 771
    sget-object v0, Lcom/samsung/musicplus/util/ListUtils;->ALL_TRACK_PROJECTION:[Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->projection:[Ljava/lang/String;

    .line 772
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->TITLE_ORDER_COLUMN:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " COLLATE LOCALIZED ASC"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    .line 773
    sget-object v0, Lcom/samsung/musicplus/util/ListUtils;->TITLE_ORDER_COLUMN:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->indexBy:Ljava/lang/String;

    .line 774
    const-string v0, "title != \'\' AND is_music=1"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    .line 776
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    long-to-int v2, p1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    .line 782
    const-string v0, "_id"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->audioIdCol:Ljava/lang/String;

    .line 783
    const-string v0, "title"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text1Col:Ljava/lang/String;

    .line 784
    const-string v0, "artist"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text2Col:Ljava/lang/String;

    .line 785
    const-string v0, "album"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text3Col:Ljava/lang/String;

    .line 786
    const-string v0, "duration"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->durationCol:Ljava/lang/String;

    .line 787
    const-string v0, "album_id"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->albumIdCol:Ljava/lang/String;

    .line 788
    const-string v0, "sampling_rate"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->samplingRateCol:Ljava/lang/String;

    .line 789
    const-string v0, "bit_depth"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->bitDepthCol:Ljava/lang/String;

    .line 790
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "keyWord"    # Ljava/lang/String;

    .prologue
    .line 744
    invoke-direct {p0}, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;-><init>()V

    .line 745
    sget-object v0, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    .line 746
    sget-object v0, Lcom/samsung/musicplus/util/ListUtils;->ALL_TRACK_PROJECTION:[Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->projection:[Ljava/lang/String;

    .line 747
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->TITLE_ORDER_COLUMN:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " COLLATE LOCALIZED ASC"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    .line 748
    sget-object v0, Lcom/samsung/musicplus/util/ListUtils;->TITLE_ORDER_COLUMN:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->indexBy:Ljava/lang/String;

    .line 749
    const-string v0, "title != \'\' AND is_music=1"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    .line 750
    if-nez p1, :cond_50

    .line 751
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    .line 759
    :goto_2f
    const-string v0, "_id"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->audioIdCol:Ljava/lang/String;

    .line 760
    const-string v0, "title"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text1Col:Ljava/lang/String;

    .line 761
    const-string v0, "artist"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text2Col:Ljava/lang/String;

    .line 762
    const-string v0, "album"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text3Col:Ljava/lang/String;

    .line 763
    const-string v0, "duration"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->durationCol:Ljava/lang/String;

    .line 764
    const-string v0, "album_id"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->albumIdCol:Ljava/lang/String;

    .line 765
    const-string v0, "sampling_rate"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->samplingRateCol:Ljava/lang/String;

    .line 766
    const-string v0, "bit_depth"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->bitDepthCol:Ljava/lang/String;

    .line 767
    return-void

    .line 753
    :cond_50
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    goto :goto_2f
.end method
