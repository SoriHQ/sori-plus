.class Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;
.super Ljava/lang/Object;
.source "ID3TagLyricParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ID3TagLyricParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ID3TagFields"
.end annotation


# static fields
.field static final TAG_FLAG:I = 0x2

.field static final TAG_SIZE:I = 0x4

.field static final TAG_TYPE:I = 0x4


# instance fields
.field flag:[B

.field size:[B

.field type:[B


# direct methods
.method private constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x4

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->type:[B

    .line 65
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->size:[B

    .line 67
    const/4 v0, 0x2

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;->flag:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/util/ID3TagLyricParser$1;)V
    .registers 2
    .param p1, "x0"    # Lcom/samsung/musicplus/util/ID3TagLyricParser$1;

    .prologue
    .line 56
    invoke-direct {p0}, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagFields;-><init>()V

    return-void
.end method
