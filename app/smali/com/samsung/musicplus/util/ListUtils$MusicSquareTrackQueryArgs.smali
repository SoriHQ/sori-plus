.class public Lcom/samsung/musicplus/util/ListUtils$MusicSquareTrackQueryArgs;
.super Lcom/samsung/musicplus/util/ListUtils$TrackQueryArgs;
.source "ListUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ListUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MusicSquareTrackQueryArgs"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "keyWord"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 817
    invoke-direct {p0, v1}, Lcom/samsung/musicplus/util/ListUtils$TrackQueryArgs;-><init>(Ljava/lang/String;)V

    .line 818
    if-eqz p1, :cond_e

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 819
    :cond_e
    const-string v0, "_id = \'\' AND is_music=1"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    .line 823
    :goto_12
    iput-object v1, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    .line 824
    const-string v0, "title_key"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    .line 825
    iput-object v1, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->indexBy:Ljava/lang/String;

    .line 826
    return-void

    .line 821
    :cond_1b
    iput-object p1, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    goto :goto_12
.end method
