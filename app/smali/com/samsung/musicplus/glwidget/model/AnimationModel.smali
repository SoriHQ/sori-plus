.class public Lcom/samsung/musicplus/glwidget/model/AnimationModel;
.super Lcom/samsung/musicplus/glwidget/model/Model;
.source "AnimationModel.java"


# instance fields
.field private mAdapterIndex:I

.field private mAnimation:Landroid/animation/AnimatorSet;

.field private mPublisher:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Lcom/samsung/musicplus/glwidget/model/Model;-><init>()V

    return-void
.end method


# virtual methods
.method public cancelAnimation()V
    .registers 3

    .prologue
    .line 49
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->mAnimation:Landroid/animation/AnimatorSet;

    .line 50
    .local v0, "a":Landroid/animation/AnimatorSet;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->mAnimation:Landroid/animation/AnimatorSet;

    .line 51
    if-eqz v0, :cond_a

    .line 52
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 54
    :cond_a
    return-void
.end method

.method public getAdapterIndex()I
    .registers 2

    .prologue
    .line 79
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->mAdapterIndex:I

    return v0
.end method

.method public getPublisher()Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;
    .registers 2

    .prologue
    .line 42
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->mPublisher:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    return-object v0
.end method

.method public isAnimationStarted()Z
    .registers 2

    .prologue
    .line 62
    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->mAnimation:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->mAnimation:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method public setAdapterIndex(I)V
    .registers 2
    .param p1, "adapterIndex"    # I

    .prologue
    .line 71
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->mAdapterIndex:I

    .line 72
    return-void
.end method

.method public setAnimation(Landroid/animation/AnimatorSet;)V
    .registers 2
    .param p1, "animation"    # Landroid/animation/AnimatorSet;

    .prologue
    .line 32
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->cancelAnimation()V

    .line 33
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->mAnimation:Landroid/animation/AnimatorSet;

    .line 34
    invoke-virtual {p1, p0}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 35
    return-void
.end method

.method public setPublisher(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V
    .registers 2
    .param p1, "publisher"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .prologue
    .line 38
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/model/AnimationModel;->mPublisher:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .line 39
    return-void
.end method
