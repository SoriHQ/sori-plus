.class Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;
.super Ljava/lang/Object;
.source "MultiPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/MultiPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DataInfo"
.end annotation


# instance fields
.field path:Ljava/lang/String;

.field seekPosition:J

.field uri:Landroid/net/Uri;


# direct methods
.method private constructor <init>()V
    .registers 3

    .prologue
    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;->seekPosition:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/service/MultiPlayer$1;)V
    .registers 2
    .param p1, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer$1;

    .prologue
    .line 192
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;-><init>()V

    return-void
.end method
