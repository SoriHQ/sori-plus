.class Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;
.super Ljava/lang/Object;
.source "ID3TagLyricParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ID3TagLyricParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ID3TagUSLT"
.end annotation


# static fields
.field static final TAG_LYRIC_CONTENTS_DESCRIPTO_NONUNICODE:I = 0x1

.field static final TAG_LYRIC_CONTENTS_DESCRIPTO_UNICODE:I = 0x2

.field static final TAG_LYRIC_ENCODING:I = 0x1

.field static final TAG_LYRIC_LANGUAGE:I = 0x3

.field static final USLT:Ljava/lang/String; = "USLT"


# instance fields
.field encoding:[B

.field language:[B

.field nonUnicodDescripto:[B

.field unicodDescripto:[B


# direct methods
.method private constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->encoding:[B

    .line 84
    const/4 v0, 0x3

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->language:[B

    .line 86
    const/4 v0, 0x2

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->unicodDescripto:[B

    .line 88
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;->nonUnicodDescripto:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/util/ID3TagLyricParser$1;)V
    .registers 2
    .param p1, "x0"    # Lcom/samsung/musicplus/util/ID3TagLyricParser$1;

    .prologue
    .line 70
    invoke-direct {p0}, Lcom/samsung/musicplus/util/ID3TagLyricParser$ID3TagUSLT;-><init>()V

    return-void
.end method
