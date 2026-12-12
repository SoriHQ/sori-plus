.class public Lcom/samsung/musicplus/util/bitmap/CollectColor;
.super Ljava/lang/Object;
.source "CollectColor.java"


# static fields
.field private static final REPRESENTATION_IMAGE_COUNT:I = 0x1

.field private static final TARGET_SIZE:I = 0x3c


# instance fields
.field private final ColorMask:I

.field private mBitmapSmall:Landroid/graphics/Bitmap;

.field private mFindResultIndex:I

.field private mHash:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mHeight:I

.field private mRand:Ljava/util/Random;

.field private mResultCount:I

.field private mSort:Lcom/samsung/musicplus/util/bitmap/CollectColorSort;

.field private mWidth:I


# direct methods
.method public constructor <init>()V
    .registers 4

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const v0, -0x1f1f20

    iput v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->ColorMask:I

    .line 34
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mHash:Ljava/util/Hashtable;

    .line 35
    new-instance v0, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mSort:Lcom/samsung/musicplus/util/bitmap/CollectColorSort;

    .line 37
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    .line 38
    iget-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Random;->setSeed(J)V

    .line 39
    return-void
.end method

.method private addHash(I)V
    .registers 6
    .param p1, "key"    # I

    .prologue
    .line 85
    const v0, -0x1f1f20

    and-int/2addr p1, v0

    .line 86
    iget-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mHash:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 87
    iget-object v1, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mHash:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mHash:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    :goto_2f
    return-void

    .line 89
    :cond_30
    iget-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mHash:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2f
.end method

.method private copyToArrayForThread(Ljava/util/Hashtable;)[Lcom/samsung/musicplus/util/bitmap/CollectColorNode;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)[",
            "Lcom/samsung/musicplus/util/bitmap/CollectColorNode;"
        }
    .end annotation

    .prologue
    .line 94
    .local p1, "hash":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    iget v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mResultCount:I

    new-array v2, v6, [Lcom/samsung/musicplus/util/bitmap/CollectColorNode;

    .line 95
    .local v2, "nodes":[Lcom/samsung/musicplus/util/bitmap/CollectColorNode;
    const/4 v4, 0x0

    .line 97
    .local v4, "nodes_index":I
    const/4 v3, 0x0

    .line 98
    .local v3, "nodesIsFull":Z
    invoke-virtual {p1}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v0

    .line 100
    .local v0, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    array-length v6, v2

    if-ge v1, v6, :cond_18

    .line 101
    new-instance v6, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;

    invoke-direct {v6}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;-><init>()V

    aput-object v6, v2, v1

    .line 100
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 103
    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_59

    .line 104
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 106
    .local v5, "temp_key":I
    if-eqz v3, :cond_3c

    .line 107
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {p0, v5, v6, v2}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->insert(II[Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)Z

    goto :goto_18

    .line 109
    :cond_3c
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {p0, v5, v6, v2, v4}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->insert(II[Lcom/samsung/musicplus/util/bitmap/CollectColorNode;I)Z

    .line 110
    add-int/lit8 v4, v4, 0x1

    .line 111
    array-length v6, v2

    if-ne v4, v6, :cond_18

    .line 112
    const/4 v3, 0x1

    .line 113
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mSort:Lcom/samsung/musicplus/util/bitmap/CollectColorSort;

    invoke-virtual {v6, v2}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;->makeTree([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V

    goto :goto_18

    .line 118
    .end local v5    # "temp_key":I
    :cond_59
    iput v4, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mFindResultIndex:I

    .line 120
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mSort:Lcom/samsung/musicplus/util/bitmap/CollectColorSort;

    invoke-virtual {v6, v2}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;->makeTree([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V

    .line 121
    return-object v2
.end method

.method private decodeImage(Landroid/graphics/Bitmap;)V
    .registers 4
    .param p1, "bm"    # Landroid/graphics/Bitmap;

    .prologue
    const/16 v1, 0x3c

    .line 68
    const/4 v0, 0x1

    invoke-static {p1, v1, v1, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mBitmapSmall:Landroid/graphics/Bitmap;

    .line 70
    iget-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mBitmapSmall:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mWidth:I

    .line 71
    iget-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mBitmapSmall:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mHeight:I

    .line 72
    return-void
.end method

.method private getImage(Landroid/graphics/Bitmap;I)I
    .registers 11
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .param p2, "resultCount"    # I

    .prologue
    .line 46
    const/4 v6, 0x0

    iput v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mFindResultIndex:I

    .line 47
    iput p2, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mResultCount:I

    .line 48
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->decodeImage(Landroid/graphics/Bitmap;)V

    .line 49
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mHash:Ljava/util/Hashtable;

    invoke-virtual {v6}, Ljava/util/Hashtable;->clear()V

    .line 50
    invoke-direct {p0}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->runDetail()V

    .line 52
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mHash:Ljava/util/Hashtable;

    invoke-direct {p0, v6}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->copyToArrayForThread(Ljava/util/Hashtable;)[Lcom/samsung/musicplus/util/bitmap/CollectColorNode;

    move-result-object v4

    .line 53
    .local v4, "nodes":[Lcom/samsung/musicplus/util/bitmap/CollectColorNode;
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mSort:Lcom/samsung/musicplus/util/bitmap/CollectColorSort;

    invoke-virtual {v6, v4}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;->sort([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V

    .line 54
    invoke-direct {p0, v4}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->getResult([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)[I

    move-result-object v1

    .line 55
    .local v1, "colors":[I
    invoke-direct {p0, v1}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->getRGB([I)[I

    move-result-object v5

    .line 57
    .local v5, "result":[I
    const/4 v0, 0x0

    .line 58
    .local v0, "color":I
    const/4 v3, 0x0

    .line 59
    .local v3, "index":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_26
    iget v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mResultCount:I

    if-ge v2, v6, :cond_43

    .line 60
    const/high16 v6, -0x1000000

    aget v7, v5, v3

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v6, v7

    add-int/lit8 v7, v3, 0x1

    aget v7, v5, v7

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v6, v7

    add-int/lit8 v7, v3, 0x2

    aget v7, v5, v7

    or-int v0, v6, v7

    .line 62
    add-int/lit8 v3, v3, 0x3

    .line 59
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 64
    :cond_43
    return v0
.end method

.method private getInt(III)I
    .registers 7
    .param p1, "r"    # I
    .param p2, "g"    # I
    .param p3, "b"    # I

    .prologue
    .line 191
    const/high16 v1, -0x1000000

    shl-int/lit8 v2, p1, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, p2, 0x8

    or-int/2addr v1, v2

    or-int v0, v1, p3

    .line 192
    .local v0, "result":I
    return v0
.end method

.method private getRGB([I)[I
    .registers 8
    .param p1, "color"    # [I

    .prologue
    .line 196
    array-length v4, p1

    mul-int/lit8 v4, v4, 0x3

    new-array v3, v4, [I

    .line 197
    .local v3, "result":[I
    const/4 v1, 0x0

    .line 198
    .local v1, "index":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_7
    array-length v4, p1

    if-ge v0, v4, :cond_2d

    .line 199
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "index":I
    .local v2, "index":I
    aget v4, p1, v0

    const/high16 v5, 0xff0000

    and-int/2addr v4, v5

    shr-int/lit8 v4, v4, 0x10

    aput v4, v3, v1

    .line 200
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "index":I
    .restart local v1    # "index":I
    aget v4, p1, v0

    const v5, 0xff00

    and-int/2addr v4, v5

    shr-int/lit8 v4, v4, 0x8

    aput v4, v3, v2

    .line 201
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "index":I
    .restart local v2    # "index":I
    aget v4, p1, v0

    and-int/lit16 v4, v4, 0xff

    aput v4, v3, v1

    .line 198
    add-int/lit8 v0, v0, 0x1

    move v1, v2

    .end local v2    # "index":I
    .restart local v1    # "index":I
    goto :goto_7

    .line 203
    :cond_2d
    return-object v3
.end method

.method private getResult([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)[I
    .registers 5
    .param p1, "nodes"    # [Lcom/samsung/musicplus/util/bitmap/CollectColorNode;

    .prologue
    .line 140
    iget v2, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mResultCount:I

    new-array v1, v2, [I

    .line 141
    .local v1, "result":[I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    array-length v2, v1

    if-ge v0, v2, :cond_21

    .line 142
    iget v2, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mFindResultIndex:I

    if-gt v2, v0, :cond_18

    .line 143
    const/4 v2, 0x0

    aget v2, v1, v2

    invoke-direct {p0, v2}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->getSimAverage(I)I

    move-result v2

    aput v2, v1, v0

    .line 141
    :goto_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 147
    :cond_18
    aget-object v2, p1, v0

    invoke-virtual {v2}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getKey()I

    move-result v2

    aput v2, v1, v0

    goto :goto_15

    .line 149
    :cond_21
    return-object v1
.end method

.method private getSimAverage(I)I
    .registers 11
    .param p1, "color"    # I

    .prologue
    const/16 v8, 0xff

    const/4 v7, 0x1

    .line 153
    const/16 v3, 0x8

    .line 154
    .local v3, "multi":I
    const/high16 v6, 0xff0000

    and-int/2addr v6, p1

    shr-int/lit8 v4, v6, 0x10

    .line 155
    .local v4, "r":I
    const v6, 0xff00

    and-int/2addr v6, p1

    shr-int/lit8 v2, v6, 0x8

    .line 156
    .local v2, "g":I
    and-int/lit16 v1, p1, 0xff

    .line 157
    .local v1, "b":I
    add-int v6, v4, v2

    add-int/2addr v6, v1

    div-int/lit8 v6, v6, 0x3

    div-int/lit8 v6, v6, 0x2

    div-int v0, v6, v3

    .line 159
    .local v0, "average":I
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-virtual {v6}, Ljava/util/Random;->nextBoolean()Z

    move-result v6

    if-ne v6, v7, :cond_5c

    .line 160
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-virtual {v6, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    mul-int/2addr v6, v3

    add-int/2addr v4, v6

    .line 163
    :goto_2b
    if-le v4, v8, :cond_65

    .line 164
    const/16 v4, 0xff

    .line 168
    :cond_2f
    :goto_2f
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-virtual {v6}, Ljava/util/Random;->nextBoolean()Z

    move-result v6

    if-ne v6, v7, :cond_69

    .line 169
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-virtual {v6, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    mul-int/2addr v6, v3

    add-int/2addr v2, v6

    .line 172
    :goto_3f
    if-le v2, v8, :cond_72

    .line 173
    const/16 v2, 0xff

    .line 177
    :cond_43
    :goto_43
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-virtual {v6}, Ljava/util/Random;->nextBoolean()Z

    move-result v6

    if-ne v6, v7, :cond_76

    .line 178
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-virtual {v6, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    mul-int/2addr v6, v3

    add-int/2addr v1, v6

    .line 181
    :goto_53
    if-le v1, v8, :cond_7f

    .line 182
    const/16 v1, 0xff

    .line 186
    :cond_57
    :goto_57
    invoke-direct {p0, v4, v2, v1}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->getInt(III)I

    move-result v5

    .line 187
    .local v5, "result":I
    return v5

    .line 162
    .end local v5    # "result":I
    :cond_5c
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-virtual {v6, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    mul-int/2addr v6, v3

    sub-int/2addr v4, v6

    goto :goto_2b

    .line 165
    :cond_65
    if-gez v4, :cond_2f

    .line 166
    const/4 v4, 0x0

    goto :goto_2f

    .line 171
    :cond_69
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-virtual {v6, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    mul-int/2addr v6, v3

    sub-int/2addr v2, v6

    goto :goto_3f

    .line 174
    :cond_72
    if-gez v2, :cond_43

    .line 175
    const/4 v2, 0x0

    goto :goto_43

    .line 180
    :cond_76
    iget-object v6, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mRand:Ljava/util/Random;

    invoke-virtual {v6, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    mul-int/2addr v6, v3

    sub-int/2addr v1, v6

    goto :goto_53

    .line 183
    :cond_7f
    if-gez v1, :cond_57

    .line 184
    const/4 v1, 0x0

    goto :goto_57
.end method

.method private insert(II[Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)Z
    .registers 6
    .param p1, "key"    # I
    .param p2, "value"    # I
    .param p3, "nodes"    # [Lcom/samsung/musicplus/util/bitmap/CollectColorNode;

    .prologue
    const/4 v0, 0x0

    .line 125
    aget-object v1, p3, v0

    invoke-virtual {v1}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getValue()I

    move-result v1

    if-ge v1, p2, :cond_14

    .line 126
    aget-object v0, p3, v0

    invoke-virtual {v0, p1, p2}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->setNode(II)V

    .line 127
    iget-object v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mSort:Lcom/samsung/musicplus/util/bitmap/CollectColorSort;

    invoke-virtual {v0, p3}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;->checkTree([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V

    .line 128
    const/4 v0, 0x1

    .line 130
    :cond_14
    return v0
.end method

.method private insert(II[Lcom/samsung/musicplus/util/bitmap/CollectColorNode;I)Z
    .registers 6
    .param p1, "key"    # I
    .param p2, "value"    # I
    .param p3, "nodes"    # [Lcom/samsung/musicplus/util/bitmap/CollectColorNode;
    .param p4, "nodes_count"    # I

    .prologue
    .line 134
    aget-object v0, p3, p4

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->setKey(I)V

    .line 135
    aget-object v0, p3, p4

    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->setValue(I)V

    .line 136
    const/4 v0, 0x1

    return v0
.end method

.method private runDetail()V
    .registers 5

    .prologue
    .line 76
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v3, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mHeight:I

    if-ge v0, v3, :cond_19

    .line 77
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_6
    iget v3, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mWidth:I

    if-ge v1, v3, :cond_16

    .line 78
    iget-object v3, p0, Lcom/samsung/musicplus/util/bitmap/CollectColor;->mBitmapSmall:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v1, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    .line 79
    .local v2, "key":I
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->addHash(I)V

    .line 77
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 76
    .end local v2    # "key":I
    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 82
    .end local v1    # "j":I
    :cond_19
    return-void
.end method


# virtual methods
.method public getImage(Landroid/graphics/Bitmap;)I
    .registers 3
    .param p1, "bm"    # Landroid/graphics/Bitmap;

    .prologue
    .line 42
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->getImage(Landroid/graphics/Bitmap;I)I

    move-result v0

    return v0
.end method
