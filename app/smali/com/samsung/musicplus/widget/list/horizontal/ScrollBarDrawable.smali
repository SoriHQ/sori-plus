.class public Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ScrollBarDrawable.java"


# instance fields
.field private mAlwaysDrawHorizontalTrack:Z

.field private mAlwaysDrawVerticalTrack:Z

.field private mChanged:Z

.field private mExtent:I

.field private mHorizontalThumb:Landroid/graphics/drawable/Drawable;

.field private mHorizontalTrack:Landroid/graphics/drawable/Drawable;

.field private mOffset:I

.field private mRange:I

.field private mRangeChanged:Z

.field private final mTempBounds:Landroid/graphics/Rect;

.field private mVertical:Z

.field private mVerticalThumb:Landroid/graphics/drawable/Drawable;

.field private mVerticalTrack:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 63
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 59
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mTempBounds:Landroid/graphics/Rect;

    .line 64
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 20
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 119
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVertical:Z

    move/from16 v17, v0

    .line 120
    .local v17, "vertical":Z
    move-object/from16 v0, p0

    iget v11, v0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mExtent:I

    .line 121
    .local v11, "extent":I
    move-object/from16 v0, p0

    iget v14, v0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mRange:I

    .line 123
    .local v14, "range":I
    const/4 v10, 0x1

    .line 124
    .local v10, "drawTrack":Z
    const/4 v9, 0x1

    .line 125
    .local v9, "drawThumb":Z
    if-lez v11, :cond_14

    if-gt v14, v11, :cond_1b

    .line 126
    :cond_14
    if-eqz v17, :cond_36

    move-object/from16 v0, p0

    iget-boolean v10, v0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mAlwaysDrawVerticalTrack:Z

    .line 127
    :goto_1a
    const/4 v9, 0x0

    .line 130
    :cond_1b
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v13

    .line 131
    .local v13, "r":Landroid/graphics/Rect;
    iget v3, v13, Landroid/graphics/Rect;->left:I

    int-to-float v4, v3

    iget v3, v13, Landroid/graphics/Rect;->top:I

    int-to-float v5, v3

    iget v3, v13, Landroid/graphics/Rect;->right:I

    int-to-float v6, v3

    iget v3, v13, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v3

    sget-object v8, Landroid/graphics/Canvas$EdgeType;->AA:Landroid/graphics/Canvas$EdgeType;

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->quickReject(FFFFLandroid/graphics/Canvas$EdgeType;)Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 157
    :cond_35
    :goto_35
    return-void

    .line 126
    .end local v13    # "r":Landroid/graphics/Rect;
    :cond_36
    move-object/from16 v0, p0

    iget-boolean v10, v0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mAlwaysDrawHorizontalTrack:Z

    goto :goto_1a

    .line 135
    .restart local v13    # "r":Landroid/graphics/Rect;
    :cond_3b
    if-eqz v10, :cond_46

    .line 136
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v17

    invoke-virtual {v0, v1, v13, v2}, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->drawTrack(Landroid/graphics/Canvas;Landroid/graphics/Rect;Z)V

    .line 139
    :cond_46
    if-eqz v9, :cond_35

    .line 140
    if-eqz v17, :cond_84

    invoke-virtual {v13}, Landroid/graphics/Rect;->height()I

    move-result v15

    .line 141
    .local v15, "size":I
    :goto_4e
    if-eqz v17, :cond_89

    invoke-virtual {v13}, Landroid/graphics/Rect;->width()I

    move-result v16

    .line 142
    .local v16, "thickness":I
    :goto_54
    int-to-float v3, v15

    int-to-float v4, v11

    mul-float/2addr v3, v4

    int-to-float v4, v14

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 143
    .local v7, "length":I
    sub-int v3, v15, v7

    int-to-float v3, v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mOffset:I

    int-to-float v4, v4

    mul-float/2addr v3, v4

    sub-int v4, v14, v11

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 146
    .local v6, "offset":I
    mul-int/lit8 v12, v16, 0x2

    .line 147
    .local v12, "minLength":I
    if-ge v7, v12, :cond_73

    .line 148
    move v7, v12

    .line 151
    :cond_73
    add-int v3, v6, v7

    if-le v3, v15, :cond_79

    .line 152
    sub-int v6, v15, v7

    :cond_79
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object v5, v13

    move/from16 v8, v17

    .line 155
    invoke-virtual/range {v3 .. v8}, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->drawThumb(Landroid/graphics/Canvas;Landroid/graphics/Rect;IIZ)V

    goto :goto_35

    .line 140
    .end local v6    # "offset":I
    .end local v7    # "length":I
    .end local v12    # "minLength":I
    .end local v15    # "size":I
    .end local v16    # "thickness":I
    :cond_84
    invoke-virtual {v13}, Landroid/graphics/Rect;->width()I

    move-result v15

    goto :goto_4e

    .line 141
    .restart local v15    # "size":I
    :cond_89
    invoke-virtual {v13}, Landroid/graphics/Rect;->height()I

    move-result v16

    goto :goto_54
.end method

.method protected drawThumb(Landroid/graphics/Canvas;Landroid/graphics/Rect;IIZ)V
    .registers 13
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "bounds"    # Landroid/graphics/Rect;
    .param p3, "offset"    # I
    .param p4, "length"    # I
    .param p5, "vertical"    # Z

    .prologue
    .line 181
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mTempBounds:Landroid/graphics/Rect;

    .line 182
    .local v2, "thumbRect":Landroid/graphics/Rect;
    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mRangeChanged:Z

    if-nez v3, :cond_a

    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mChanged:Z

    if-eqz v3, :cond_2a

    :cond_a
    const/4 v0, 0x1

    .line 183
    .local v0, "changed":Z
    :goto_b
    if-eqz v0, :cond_1d

    .line 184
    if-eqz p5, :cond_2c

    .line 185
    iget v3, p2, Landroid/graphics/Rect;->left:I

    iget v4, p2, Landroid/graphics/Rect;->top:I

    add-int/2addr v4, p3

    iget v5, p2, Landroid/graphics/Rect;->right:I

    iget v6, p2, Landroid/graphics/Rect;->top:I

    add-int/2addr v6, p3

    add-int/2addr v6, p4

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    .line 193
    :cond_1d
    :goto_1d
    if-eqz p5, :cond_3b

    .line 194
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalThumb:Landroid/graphics/drawable/Drawable;

    .line 195
    .local v1, "thumb":Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_26

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 196
    :cond_26
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 202
    :goto_29
    return-void

    .line 182
    .end local v0    # "changed":Z
    .end local v1    # "thumb":Landroid/graphics/drawable/Drawable;
    :cond_2a
    const/4 v0, 0x0

    goto :goto_b

    .line 188
    .restart local v0    # "changed":Z
    :cond_2c
    iget v3, p2, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, p3

    iget v4, p2, Landroid/graphics/Rect;->top:I

    iget v5, p2, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, p3

    add-int/2addr v5, p4

    iget v6, p2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_1d

    .line 198
    :cond_3b
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalThumb:Landroid/graphics/drawable/Drawable;

    .line 199
    .restart local v1    # "thumb":Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_42

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 200
    :cond_42
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_29
.end method

.method protected drawTrack(Landroid/graphics/Canvas;Landroid/graphics/Rect;Z)V
    .registers 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "bounds"    # Landroid/graphics/Rect;
    .param p3, "vertical"    # Z

    .prologue
    .line 167
    if-eqz p3, :cond_11

    .line 168
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalTrack:Landroid/graphics/drawable/Drawable;

    .line 172
    .local v0, "track":Landroid/graphics/drawable/Drawable;
    :goto_4
    if-eqz v0, :cond_10

    .line 173
    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mChanged:Z

    if-eqz v1, :cond_d

    .line 174
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 176
    :cond_d
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 178
    :cond_10
    return-void

    .line 170
    .end local v0    # "track":Landroid/graphics/drawable/Drawable;
    :cond_11
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalTrack:Landroid/graphics/drawable/Drawable;

    .restart local v0    # "track":Landroid/graphics/drawable/Drawable;
    goto :goto_4
.end method

.method public getAlwaysDrawHorizontalTrack()Z
    .registers 2

    .prologue
    .line 99
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mAlwaysDrawHorizontalTrack:Z

    return v0
.end method

.method public getAlwaysDrawVerticalTrack()Z
    .registers 2

    .prologue
    .line 91
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mAlwaysDrawVerticalTrack:Z

    return v0
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 260
    const/4 v0, -0x3

    return v0
.end method

.method public getSize(Z)I
    .registers 3
    .param p1, "vertical"    # Z

    .prologue
    .line 225
    if-eqz p1, :cond_10

    .line 226
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalTrack:Landroid/graphics/drawable/Drawable;

    :goto_8
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 229
    :goto_c
    return v0

    .line 226
    :cond_d
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalThumb:Landroid/graphics/drawable/Drawable;

    goto :goto_8

    .line 229
    :cond_10
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalTrack:Landroid/graphics/drawable/Drawable;

    :goto_16
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    goto :goto_c

    :cond_1b
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalThumb:Landroid/graphics/drawable/Drawable;

    goto :goto_16
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .registers 3
    .param p1, "bounds"    # Landroid/graphics/Rect;

    .prologue
    .line 161
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 162
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mChanged:Z

    .line 163
    return-void
.end method

.method public setAlpha(I)V
    .registers 3
    .param p1, "alpha"    # I

    .prologue
    .line 236
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    .line 237
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 239
    :cond_9
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalThumb:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 240
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_17

    .line 241
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 243
    :cond_17
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalThumb:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 244
    return-void
.end method

.method public setAlwaysDrawHorizontalTrack(Z)V
    .registers 2
    .param p1, "alwaysDrawTrack"    # Z

    .prologue
    .line 73
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mAlwaysDrawHorizontalTrack:Z

    .line 74
    return-void
.end method

.method public setAlwaysDrawVerticalTrack(Z)V
    .registers 2
    .param p1, "alwaysDrawTrack"    # Z

    .prologue
    .line 83
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mAlwaysDrawVerticalTrack:Z

    .line 84
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3
    .param p1, "cf"    # Landroid/graphics/ColorFilter;

    .prologue
    .line 248
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    .line 249
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 251
    :cond_9
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalThumb:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 252
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_17

    .line 253
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 255
    :cond_17
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalThumb:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 256
    return-void
.end method

.method public setHorizontalThumbDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2
    .param p1, "thumb"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 215
    if-eqz p1, :cond_4

    .line 216
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalThumb:Landroid/graphics/drawable/Drawable;

    .line 218
    :cond_4
    return-void
.end method

.method public setHorizontalTrackDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2
    .param p1, "track"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 221
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mHorizontalTrack:Landroid/graphics/drawable/Drawable;

    .line 222
    return-void
.end method

.method public setParameters(IIIZ)V
    .registers 7
    .param p1, "range"    # I
    .param p2, "offset"    # I
    .param p3, "extent"    # I
    .param p4, "vertical"    # Z

    .prologue
    const/4 v1, 0x1

    .line 103
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVertical:Z

    if-eq v0, p4, :cond_7

    .line 104
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mChanged:Z

    .line 107
    :cond_7
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mRange:I

    if-ne v0, p1, :cond_13

    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mOffset:I

    if-ne v0, p2, :cond_13

    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mExtent:I

    if-eq v0, p3, :cond_15

    .line 108
    :cond_13
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mRangeChanged:Z

    .line 111
    :cond_15
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mRange:I

    .line 112
    iput p2, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mOffset:I

    .line 113
    iput p3, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mExtent:I

    .line 114
    iput-boolean p4, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVertical:Z

    .line 115
    return-void
.end method

.method public setVerticalThumbDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2
    .param p1, "thumb"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 205
    if-eqz p1, :cond_4

    .line 206
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalThumb:Landroid/graphics/drawable/Drawable;

    .line 208
    :cond_4
    return-void
.end method

.method public setVerticalTrackDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2
    .param p1, "track"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 211
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVerticalTrack:Landroid/graphics/drawable/Drawable;

    .line 212
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .prologue
    .line 265
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ScrollBarDrawable: range="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mRange:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mOffset:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " extent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mExtent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/ScrollBarDrawable;->mVertical:Z

    if-eqz v0, :cond_38

    const-string v0, " V"

    :goto_2f
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_38
    const-string v0, " H"

    goto :goto_2f
.end method
