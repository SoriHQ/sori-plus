.class Lcom/samsung/musicplus/util/bitmap/CollectColorNode;
.super Ljava/lang/Object;
.source "CollectColorNode.java"


# instance fields
.field private mKey:I

.field private mValue:I


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected getKey()I
    .registers 2

    .prologue
    .line 18
    iget v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->mKey:I

    return v0
.end method

.method protected getValue()I
    .registers 2

    .prologue
    .line 21
    iget v0, p0, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->mValue:I

    return v0
.end method

.method protected setKey(I)V
    .registers 2
    .param p1, "key"    # I

    .prologue
    .line 8
    iput p1, p0, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->mKey:I

    .line 9
    return-void
.end method

.method protected setNode(II)V
    .registers 3
    .param p1, "key"    # I
    .param p2, "value"    # I

    .prologue
    .line 14
    iput p1, p0, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->mKey:I

    .line 15
    iput p2, p0, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->mValue:I

    .line 16
    return-void
.end method

.method protected setValue(I)V
    .registers 2
    .param p1, "value"    # I

    .prologue
    .line 11
    iput p1, p0, Lcom/samsung/musicplus/util/bitmap/CollectColorNode;->mValue:I

    .line 12
    return-void
.end method
