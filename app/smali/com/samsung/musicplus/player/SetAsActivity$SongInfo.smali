.class Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;
.super Ljava/lang/Object;
.source "SetAsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/SetAsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SongInfo"
.end annotation


# instance fields
.field filePath:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 497
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/player/SetAsActivity$1;)V
    .registers 2
    .param p1, "x0"    # Lcom/samsung/musicplus/player/SetAsActivity$1;

    .prologue
    .line 497
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;-><init>()V

    return-void
.end method
