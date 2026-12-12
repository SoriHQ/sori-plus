.class public Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;
.super Landroid/widget/SeekBar;
.source "VerticalSeekBar.java"


# instance fields
.field private downProgess:I

.field private isMove:Z

.field private lastProgress:I

.field private onChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 91
    iput v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->lastProgress:I

    .line 92
    iput v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    .line 93
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->isMove:Z

    .line 34
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 91
    iput v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->lastProgress:I

    .line 92
    iput v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    .line 93
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->isMove:Z

    .line 46
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 91
    iput v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->lastProgress:I

    .line 92
    iput v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    .line 93
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->isMove:Z

    .line 40
    return-void
.end method


# virtual methods
.method public declared-synchronized getMaximum()I
    .registers 2

    .prologue
    .line 208
    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_7

    move-result v0

    monitor-exit p0

    return v0

    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 4
    .param p1, "c"    # Landroid/graphics/Canvas;

    .prologue
    .line 67
    const/high16 v0, -0x3d4c0000    # -90.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 69
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 71
    invoke-super {p0, p1}, Landroid/widget/AbsSeekBar;->onDraw(Landroid/graphics/Canvas;)V

    .line 73
    return-void
.end method

.method protected declared-synchronized onMeasure(II)V
    .registers 5
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 57
    monitor-enter p0

    :try_start_1
    invoke-super {p0, p2, p1}, Landroid/widget/AbsSeekBar;->onMeasure(II)V

    .line 59
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setMeasuredDimension(II)V
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    .line 61
    monitor-exit p0

    return-void

    .line 57
    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected onSizeChanged(IIII)V
    .registers 5
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 50
    invoke-super {p0, p2, p1, p4, p3}, Landroid/widget/AbsSeekBar;->onSizeChanged(IIII)V

    .line 52
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 95
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_9

    .line 177
    :goto_8
    return v1

    .line 100
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    packed-switch v3, :pswitch_data_d6

    :cond_10
    :goto_10
    move v1, v2

    .line 177
    goto :goto_8

    .line 104
    :pswitch_12
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->isMove:Z

    .line 105
    iget-object v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->onChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-interface {v3, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Landroid/widget/SeekBar;)V

    .line 107
    invoke-virtual {p0, v2}, Landroid/view/View;->setPressed(Z)V

    .line 109
    invoke-virtual {p0, v2}, Landroid/view/View;->setSelected(Z)V

    .line 111
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v3

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    mul-float/2addr v4, v5

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    float-to-int v4, v4

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    .line 113
    iget v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    if-gez v3, :cond_3d

    iput v1, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    .line 115
    :cond_3d
    iget v1, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v3

    if-le v1, v3, :cond_10

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    goto :goto_10

    .line 119
    :pswitch_4c
    iput-boolean v2, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->isMove:Z

    .line 120
    invoke-super {p0, p1}, Landroid/widget/AbsSeekBar;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 122
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v3

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    mul-float/2addr v4, v5

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    float-to-int v4, v4

    sub-int v0, v3, v4

    .line 124
    .local v0, "progress":I
    if-gez v0, :cond_6b

    const/4 v0, 0x0

    .line 126
    :cond_6b
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v3

    if-le v0, v3, :cond_75

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v0

    .line 128
    :cond_75
    invoke-virtual {p0, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 130
    iget v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->lastProgress:I

    if-eq v0, v3, :cond_83

    .line 132
    iput v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->lastProgress:I

    .line 133
    iget-object v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->onChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-interface {v3, p0, v0, v2}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 137
    :cond_83
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {p0, v3, v4, v1, v1}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->onSizeChanged(IIII)V

    .line 139
    invoke-virtual {p0, v2}, Landroid/view/View;->setPressed(Z)V

    .line 141
    invoke-virtual {p0, v2}, Landroid/view/View;->setSelected(Z)V

    goto/16 :goto_10

    .line 148
    .end local v0    # "progress":I
    :pswitch_96
    iget-object v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->onChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-interface {v3, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    .line 149
    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->isMove:Z

    if-eqz v3, :cond_a9

    .line 150
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->isMove:Z

    .line 159
    :goto_a1
    invoke-virtual {p0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 161
    invoke-virtual {p0, v1}, Landroid/view/View;->setSelected(Z)V

    goto/16 :goto_10

    .line 152
    :cond_a9
    iget v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    invoke-virtual {p0, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 153
    iget v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    iget v4, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->lastProgress:I

    if-eq v3, v4, :cond_bf

    .line 154
    iget v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    iput v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->lastProgress:I

    .line 155
    iget-object v3, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->onChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget v4, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->downProgess:I

    invoke-interface {v3, p0, v4, v2}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 157
    :cond_bf
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {p0, v3, v4, v1, v1}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->onSizeChanged(IIII)V

    goto :goto_a1

    .line 167
    :pswitch_cb
    invoke-super {p0, p1}, Landroid/widget/AbsSeekBar;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 169
    invoke-virtual {p0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 171
    invoke-virtual {p0, v1}, Landroid/view/View;->setSelected(Z)V

    goto/16 :goto_10

    .line 100
    :pswitch_data_d6
    .packed-switch 0x0
        :pswitch_12
        :pswitch_96
        :pswitch_4c
        :pswitch_cb
    .end packed-switch
.end method

.method public setDualProgressDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2
    .param p1, "d"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 80
    invoke-static {p0, p1}, Lcom/sori/shim/S;->ProgressBar_setDualProgressDrawable(Landroid/widget/ProgressBar;Landroid/graphics/drawable/Drawable;)V

    .line 81
    return-void
.end method

.method public declared-synchronized setMaximum(I)V
    .registers 3
    .param p1, "maximum"    # I

    .prologue
    .line 200
    monitor-enter p0

    :try_start_1
    invoke-virtual {p0, p1}, Landroid/widget/AbsSeekBar;->setMax(I)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 202
    monitor-exit p0

    return-void

    .line 200
    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    .registers 2
    .param p1, "onChangeListener"    # Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .prologue
    .line 87
    iput-object p1, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->onChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 89
    return-void
.end method

.method public declared-synchronized setProgressAndThumb(I)V
    .registers 6
    .param p1, "progress"    # I

    .prologue
    .line 185
    monitor-enter p0

    :try_start_1
    iput p1, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->lastProgress:I

    .line 187
    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 189
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->onSizeChanged(IIII)V
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    .line 190
    monitor-exit p0

    return-void

    .line 185
    :catchall_15
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setProgressAndThumbForced(I)V
    .registers 4
    .param p1, "progress"    # I

    .prologue
    .line 194
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->onChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    const/4 v1, 0x1

    invoke-interface {v0, p0, p1, v1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 195
    monitor-exit p0

    return-void

    .line 194
    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method
