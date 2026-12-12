.class Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;
.super Ljava/lang/Object;
.source "ID3TagLyricParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ID3TagLyricParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ID3TagHeader"
.end annotation


# static fields
.field public static final FLAG:I = 0x1

.field public static final IDENTIFIER:I = 0x3

.field public static final SIZE:I = 0x4

.field public static final VERSION:I = 0x2


# instance fields
.field flags:[B

.field identifier:[B

.field size:[B

.field version:[B


# direct methods
.method private constructor <init>()V
    .registers 2

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const/4 v0, 0x3

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->identifier:[B

    .line 49
    const/4 v0, 0x2

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->version:[B

    .line 51
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->flags:[B

    .line 53
    const/4 v0, 0x4

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;->size:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/util/ID3TagLyricParser$1;)V
    .registers 2
    .param p1, "x0"    # Lcom/samsung/musicplus/util/ID3TagLyricParser$1;

    .prologue
    .line 38
    invoke-direct {p0}, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagHeader;-><init>()V

    return-void
.end method
