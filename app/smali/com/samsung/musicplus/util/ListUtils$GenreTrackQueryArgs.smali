.class public Lcom/samsung/musicplus/util/ListUtils$GenreTrackQueryArgs;
.super Lcom/samsung/musicplus/util/ListUtils$TrackQueryArgs;
.source "ListUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ListUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GenreTrackQueryArgs"
.end annotation


# direct methods
.method public constructor <init>(J)V
    .registers 4
    .param p1, "audioId"    # J

    .prologue
    .line 979
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/util/ListUtils$TrackQueryArgs;-><init>(J)V

    .line 980
    const-string v0, "title != \'\' AND is_music=1 AND _id=?"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    .line 981
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "keyWord"    # Ljava/lang/String;

    .prologue
    .line 973
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/ListUtils$TrackQueryArgs;-><init>(Ljava/lang/String;)V

    .line 974
    const-string v0, "title != \'\' AND is_music=1 AND genre_name=?"

    iput-object v0, p0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    .line 976
    return-void
.end method
