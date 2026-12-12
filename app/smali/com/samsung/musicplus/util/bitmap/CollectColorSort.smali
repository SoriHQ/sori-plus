.class Lcom/samsung/musicplus/util/bitmap/CollectColorSort;
.super Ljava/lang/Object;
.source "CollectColorSort.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected checkTree([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V
    .registers 4
    .param p1, "nodes"    # [Lcom/samsung/musicplus/util/bitmap/CollectColorNode;

    .prologue
    .line 59
    const/4 v0, 0x0

    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;->siftDown([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;II)Z

    .line 60
    return-void
.end method

.method protected makeTree([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V
    .registers 4
    .param p1, "nodes"    # [Lcom/samsung/musicplus/util/bitmap/CollectColorNode;

    .prologue
    .line 14
    array-length v1, p1

    add-int/lit8 v1, v1, -0x2

    div-int/lit8 v0, v1, 0x2

    .line 15
    .local v0, "start":I
    :goto_5
    if-ltz v0, :cond_10

    .line 16
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;->siftDown([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;II)Z

    .line 17
    add-int/lit8 v0, v0, -0x1

    goto :goto_5

    .line 19
    :cond_10
    return-void
.end method

.method protected siftDown([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;II)Z
    .registers 9
    .param p1, "array"    # [Lcom/samsung/musicplus/util/bitmap/CollectColorNode;
    .param p2, "start"    # I
    .param p3, "end"    # I

    .prologue
    .line 22
    move v1, p2

    .line 26
    .local v1, "root":I
    :goto_1
    mul-int/lit8 v3, v1, 0x2

    add-int/lit8 v3, v3, 0x1

    if-gt v3, p3, :cond_3e

    .line 27
    mul-int/lit8 v3, v1, 0x2

    add-int/lit8 v0, v3, 0x1

    .line 28
    .local v0, "child":I
    move v2, v1

    .line 30
    .local v2, "swap":I
    aget-object v3, p1, v2

    invoke-virtual {v3}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getValue()I

    move-result v3

    aget-object v4, p1, v0

    invoke-virtual {v4}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getValue()I

    move-result v4

    if-le v3, v4, :cond_1b

    .line 31
    move v2, v0

    .line 33
    :cond_1b
    add-int/lit8 v3, v0, 0x1

    if-gt v3, p3, :cond_31

    aget-object v3, p1, v2

    invoke-virtual {v3}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getValue()I

    move-result v3

    add-int/lit8 v4, v0, 0x1

    aget-object v4, p1, v4

    invoke-virtual {v4}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getValue()I

    move-result v4

    if-le v3, v4, :cond_31

    .line 34
    add-int/lit8 v2, v0, 0x1

    .line 36
    :cond_31
    if-eq v2, v1, :cond_3c

    .line 37
    aget-object v3, p1, v2

    aget-object v4, p1, v1

    invoke-virtual {p0, v3, v4}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;->swap(Lcom/samsung/musicplus/util/bitmap/CollectColorNode;Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V

    .line 38
    move v1, v2

    goto :goto_1

    .line 41
    :cond_3c
    const/4 v3, 0x1

    .line 43
    .end local v0    # "child":I
    .end local v2    # "swap":I
    :goto_3d
    return v3

    :cond_3e
    const/4 v3, 0x0

    goto :goto_3d
.end method

.method protected sort([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V
    .registers 6
    .param p1, "nodes"    # [Lcom/samsung/musicplus/util/bitmap/CollectColorNode;

    .prologue
    const/4 v3, 0x0

    .line 5
    array-length v1, p1

    add-int/lit8 v0, v1, -0x1

    .line 6
    .local v0, "end":I
    :goto_4
    if-lez v0, :cond_13

    .line 7
    aget-object v1, p1, v3

    aget-object v2, p1, v0

    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;->swap(Lcom/samsung/musicplus/util/bitmap/CollectColorNode;Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V

    .line 8
    add-int/lit8 v0, v0, -0x1

    .line 9
    invoke-virtual {p0, p1, v3, v0}, Lcom/samsung/musicplus/util/bitmap/CollectColorSort;->siftDown([Lcom/samsung/musicplus/util/bitmap/CollectColorNode;II)Z

    goto :goto_4

    .line 11
    :cond_13
    return-void
.end method

.method protected swap(Lcom/samsung/musicplus/util/bitmap/CollectColorNode;Lcom/samsung/musicplus/util/bitmap/CollectColorNode;)V
    .registers 5
    .param p1, "a1"    # Lcom/samsung/musicplus/util/bitmap/CollectColorNode;
    .param p2, "a2"    # Lcom/samsung/musicplus/util/bitmap/CollectColorNode;

    .prologue
    .line 49
    invoke-virtual {p1}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getKey()I

    move-result v0

    .line 50
    .local v0, "temp":I
    invoke-virtual {p2}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getKey()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->setKey(I)V

    .line 51
    invoke-virtual {p2, v0}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->setKey(I)V

    .line 53
    invoke-virtual {p1}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getValue()I

    move-result v0

    .line 54
    invoke-virtual {p2}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->getValue()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->setValue(I)V

    .line 55
    invoke-virtual {p2, v0}, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->setValue(I)V

    .line 56
    return-void
.end method
