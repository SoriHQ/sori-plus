.class public Lcom/samsung/musicplus/util/SoundAliveUtils;
.super Ljava/lang/Object;
.source "SoundAliveUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;
    }
.end annotation


# static fields
.field private static ID3_TO_SQUARE_POSITION:[I = null

.field private static final SEC_GENRES_STR:[Ljava/lang/String;

.field public static final SOUNDALIVE_GENRE_NONE:I = 0xc

.field private static final TAG:Ljava/lang/String; = "MusicService"

.field private static final sGenreEqMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/16 v1, 0x1c

    .line 15
    new-array v0, v1, [I

    fill-array-data v0, :array_b6

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils;->ID3_TO_SQUARE_POSITION:[I

    .line 27
    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Alternative/Indie"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Blues"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Children\'s"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Classical"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Comedy/Spoken"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Country"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Dance"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Easy Listening"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Electronic"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Folk"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Holiday"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "House"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "Jazz"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "Latin"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "New Age"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "Others"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "Pop"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "Rap/Hip Hop"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "Reggae"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "Religious"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "R&B/Soul"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "Rock"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "Soundtrack"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "Trance"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "<unknown>"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "Vocal"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "World"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "Rap / Hip-hop"

    aput-object v2, v0, v1

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils;->SEC_GENRES_STR:[Ljava/lang/String;

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils;->sGenreEqMap:Ljava/util/HashMap;

    return-void

    .line 15
    nop

    :array_b6
    .array-data 4
        0x2
        0x4
        0x1
        0x5
        0x1
        0x1
        0x1
        0x1
        0x1
        0x2
        0x1
        0x1
        0x4
        0x1
        0x5
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x2
        0x5
        0x1
        0x0
        0x1
        0x1
        0x1
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    return-void
.end method

.method public static getSoundaliveAudioEffect(Ljava/lang/String;)I
    .registers 4
    .param p0, "genreName"    # Ljava/lang/String;

    .prologue
    .line 44
    const/16 v0, 0xc

    .line 46
    .local v0, "soundAlive":I
    if-nez p0, :cond_6

    move v1, v0

    .line 56
    .end local v0    # "soundAlive":I
    .local v1, "soundAlive":I
    :goto_5
    return v1

    .line 49
    .end local v1    # "soundAlive":I
    .restart local v0    # "soundAlive":I
    :cond_6
    sget-object v2, Lcom/samsung/musicplus/util/SoundAliveUtils;->sGenreEqMap:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 50
    invoke-static {}, Lcom/samsung/musicplus/util/SoundAliveUtils;->initGenreHashMap()V

    .line 53
    :cond_11
    sget-object v2, Lcom/samsung/musicplus/util/SoundAliveUtils;->sGenreEqMap:Ljava/util/HashMap;

    invoke-virtual {v2, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 54
    sget-object v2, Lcom/samsung/musicplus/util/SoundAliveUtils;->sGenreEqMap:Ljava/util/HashMap;

    invoke-virtual {v2, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_25
    move v1, v0

    .line 56
    .end local v0    # "soundAlive":I
    .restart local v1    # "soundAlive":I
    goto :goto_5
.end method

.method public static getSquareEffectName(I)I
    .registers 6
    .param p0, "mode"    # I

    .prologue
    .line 91
    invoke-static {}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->values()[Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    move-result-object v0

    .local v0, "arr$":[Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;
    array-length v3, v0

    .local v3, "len$":I
    const/4 v2, 0x0

    .local v2, "i$":I
    :goto_6
    if-ge v2, v3, :cond_18

    aget-object v1, v0, v2

    .line 92
    .local v1, "el":Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;
    invoke-virtual {v1}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->getValue()I

    move-result v4

    if-ne v4, p0, :cond_15

    .line 93
    invoke-virtual {v1}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->getName()I

    move-result v4

    .line 96
    .end local v1    # "el":Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;
    :goto_14
    return v4

    .line 91
    .restart local v1    # "el":Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;
    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 96
    .end local v1    # "el":Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;
    :cond_18
    const v4, 0x7f0e004e

    goto :goto_14
.end method

.method private static initGenreHashMap()V
    .registers 4

    .prologue
    .line 38
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    sget-object v1, Lcom/samsung/musicplus/util/SoundAliveUtils;->SEC_GENRES_STR:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_1a

    .line 39
    sget-object v1, Lcom/samsung/musicplus/util/SoundAliveUtils;->sGenreEqMap:Ljava/util/HashMap;

    sget-object v2, Lcom/samsung/musicplus/util/SoundAliveUtils;->SEC_GENRES_STR:[Ljava/lang/String;

    aget-object v2, v2, v0

    sget-object v3, Lcom/samsung/musicplus/util/SoundAliveUtils;->ID3_TO_SQUARE_POSITION:[I

    aget v3, v3, v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 41
    :cond_1a
    return-void
.end method
