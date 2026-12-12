.class public Lcom/samsung/musicplus/glwidget/model/Model;
.super Ljava/lang/Object;
.source "Model.java"


# instance fields
.field protected mAngle:F

.field protected mHeight:F

.field private mModified:Z

.field protected mRotX:F

.field protected mRotY:F

.field protected mRotZ:F

.field private mVisible:Z

.field protected mWidth:F

.field protected mX:F

.field protected mY:F

.field protected mZ:F


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotY:F

    return-void
.end method


# virtual methods
.method public getAngle()F
    .registers 2

    .prologue
    .line 172
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mAngle:F

    return v0
.end method

.method public getDebugState()Ljava/lang/String;
    .registers 5

    .prologue
    .line 301
    const-string v0, "{V<-%b X<-%.2f Y<-%.2f Z<-%.2f W<-%.2f H<-%.2f Angle<-%.2f}"

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-boolean v3, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mVisible:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mX:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget v3, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mY:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x3

    iget v3, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mZ:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x4

    iget v3, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mWidth:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x5

    iget v3, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mHeight:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x6

    iget v3, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mAngle:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeight()F
    .registers 2

    .prologue
    .line 64
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mHeight:F

    return v0
.end method

.method public getRotX()F
    .registers 2

    .prologue
    .line 153
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotX:F

    return v0
.end method

.method public getRotY()F
    .registers 2

    .prologue
    .line 134
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotY:F

    return v0
.end method

.method public getRotZ()F
    .registers 2

    .prologue
    .line 115
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotZ:F

    return v0
.end method

.method public getWidth()F
    .registers 2

    .prologue
    .line 84
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mWidth:F

    return v0
.end method

.method public getX()F
    .registers 2

    .prologue
    .line 245
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mX:F

    return v0
.end method

.method public getY()F
    .registers 2

    .prologue
    .line 226
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mY:F

    return v0
.end method

.method public getZ()F
    .registers 2

    .prologue
    .line 207
    iget v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mZ:F

    return v0
.end method

.method public isModified()Z
    .registers 2

    .prologue
    .line 41
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mModified:Z

    return v0
.end method

.method public isVisible()Z
    .registers 2

    .prologue
    .line 290
    iget-boolean v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mVisible:Z

    return v0
.end method

.method public resetModified()V
    .registers 2

    .prologue
    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mModified:Z

    .line 49
    return-void
.end method

.method public setAngle(F)V
    .registers 2
    .param p1, "angle"    # F

    .prologue
    .line 181
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mAngle:F

    .line 182
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 183
    return-void
.end method

.method public setHeight(F)V
    .registers 2
    .param p1, "height"    # F

    .prologue
    .line 73
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mHeight:F

    .line 74
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 75
    return-void
.end method

.method protected setModified()V
    .registers 2

    .prologue
    .line 55
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mModified:Z

    .line 56
    return-void
.end method

.method public setPosition(FFF)V
    .registers 4
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "z"    # F

    .prologue
    .line 266
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mX:F

    .line 267
    iput p2, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mY:F

    .line 268
    iput p3, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mZ:F

    .line 269
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 270
    return-void
.end method

.method public setRotX(F)V
    .registers 2
    .param p1, "rotX"    # F

    .prologue
    .line 162
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotX:F

    .line 163
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 164
    return-void
.end method

.method public setRotY(F)V
    .registers 2
    .param p1, "rotY"    # F

    .prologue
    .line 143
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotY:F

    .line 144
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 145
    return-void
.end method

.method public setRotZ(F)V
    .registers 2
    .param p1, "rotZ"    # F

    .prologue
    .line 124
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotZ:F

    .line 125
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 126
    return-void
.end method

.method public setRotation(FFFF)V
    .registers 5
    .param p1, "angle"    # F
    .param p2, "rotX"    # F
    .param p3, "rotY"    # F
    .param p4, "rotZ"    # F

    .prologue
    .line 194
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mAngle:F

    .line 195
    iput p2, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotX:F

    .line 196
    iput p3, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotY:F

    .line 197
    iput p4, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mRotZ:F

    .line 198
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 199
    return-void
.end method

.method public setSize(FF)V
    .registers 3
    .param p1, "width"    # F
    .param p2, "height"    # F

    .prologue
    .line 104
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mWidth:F

    .line 105
    iput p2, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mHeight:F

    .line 106
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 107
    return-void
.end method

.method public setVisibility(Z)V
    .registers 2
    .param p1, "visible"    # Z

    .prologue
    .line 281
    iput-boolean p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mVisible:Z

    .line 282
    return-void
.end method

.method public setWidth(F)V
    .registers 2
    .param p1, "width"    # F

    .prologue
    .line 93
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mWidth:F

    .line 94
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 95
    return-void
.end method

.method public setX(F)V
    .registers 2
    .param p1, "x"    # F

    .prologue
    .line 254
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mX:F

    .line 255
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 256
    return-void
.end method

.method public setY(F)V
    .registers 2
    .param p1, "y"    # F

    .prologue
    .line 235
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mY:F

    .line 236
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 237
    return-void
.end method

.method public setZ(F)V
    .registers 2
    .param p1, "z"    # F

    .prologue
    .line 216
    iput p1, p0, Lcom/samsung/musicplus/glwidget/model/Model;->mZ:F

    .line 217
    invoke-virtual {p0}, Lcom/samsung/musicplus/glwidget/model/Model;->setModified()V

    .line 218
    return-void
.end method
