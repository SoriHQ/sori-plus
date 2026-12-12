.class public Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;
.super Landroid/os/AsyncTask;
.source "FowardRewindControlTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Object;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field public static final FAST_FORWARD:I = 0x1

.field public static final INTERVAL_TIME:I = 0x190

.field public static final REWIND:I = 0x2

.field public static final SINGLE_CLICK_TIME:I = 0x12c

.field private static final TAG:Ljava/lang/String; = "MusicControl"


# instance fields
.field private mIsCancel:Z

.field private mIsInfoEventSent:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 57
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 77
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsCancel:Z

    .line 83
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsInfoEventSent:Z

    return-void
.end method

.method private sendInfo(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "command"    # Ljava/lang/String;

    .prologue
    .line 162
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.musicplus.info"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 163
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "command"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 164
    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 165
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 57
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->doInBackground([Ljava/lang/Object;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Void;
    .registers 11
    .param p1, "params"    # [Ljava/lang/Object;

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 94
    aget-object v0, p1, v6

    check-cast v0, Landroid/content/Context;

    .line 95
    .local v0, "context":Landroid/content/Context;
    aget-object v3, p1, v5

    .line 96
    .local v3, "v":Ljava/lang/Object;
    const/4 v4, 0x2

    aget-object v1, p1, v4

    check-cast v1, Ljava/lang/Integer;

    .line 100
    .local v1, "direction":Ljava/lang/Integer;
    :cond_d
    :goto_d
    const-wide/16 v7, 0x190

    :try_start_f
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_12} :catch_23

    .line 105
    :goto_12
    iget-boolean v4, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsCancel:Z

    if-eqz v4, :cond_28

    .line 140
    iget-boolean v4, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsInfoEventSent:Z

    if-eqz v4, :cond_21

    .line 141
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    packed-switch v4, :pswitch_data_c0

    .line 152
    :cond_21
    :goto_21
    const/4 v4, 0x0

    return-object v4

    .line 101
    :catch_23
    move-exception v2

    .line 102
    .local v2, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_12

    .line 109
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :cond_28
    instance-of v4, v3, Landroid/view/View;

    if-eqz v4, :cond_55

    move-object v4, v3

    .line 112
    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->isPressed()Z

    move-result v4

    if-nez v4, :cond_96

    move v4, v5

    :goto_36
    iput-boolean v4, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsCancel:Z

    .line 113
    const-string v7, "MusicControl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "FF, REW Task second check isPressed ? "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-boolean v4, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsCancel:Z

    if-nez v4, :cond_98

    move v4, v5

    :goto_4a
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    :cond_55
    const-string v4, "MusicControl"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "FF, REW Task v ? "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " direction : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    packed-switch v4, :pswitch_data_c8

    goto :goto_d

    .line 118
    :pswitch_7f
    new-instance v4, Landroid/content/Intent;

    const-string v7, "com.samsung.musicplus.action.PLAYBACK_FORWARD"

    invoke-direct {v4, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 119
    iget-boolean v4, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsInfoEventSent:Z

    if-nez v4, :cond_d

    .line 121
    const-string v4, "fastforward_down"

    invoke-direct {p0, v0, v4}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->sendInfo(Landroid/content/Context;Ljava/lang/String;)V

    .line 122
    iput-boolean v5, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsInfoEventSent:Z

    goto/16 :goto_d

    :cond_96
    move v4, v6

    .line 112
    goto :goto_36

    :cond_98
    move v4, v6

    .line 113
    goto :goto_4a

    .line 126
    :pswitch_9a
    new-instance v4, Landroid/content/Intent;

    const-string v7, "com.samsung.musicplus.action.PLAYBACK_REWIND"

    invoke-direct {v4, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 127
    iget-boolean v4, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsInfoEventSent:Z

    if-nez v4, :cond_d

    .line 129
    const-string v4, "rewind_down"

    invoke-direct {p0, v0, v4}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->sendInfo(Landroid/content/Context;Ljava/lang/String;)V

    .line 130
    iput-boolean v5, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsInfoEventSent:Z

    goto/16 :goto_d

    .line 143
    :pswitch_b1
    const-string v4, "fastforward_up"

    invoke-direct {p0, v0, v4}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->sendInfo(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_21

    .line 146
    :pswitch_b8
    const-string v4, "rewind_up"

    invoke-direct {p0, v0, v4}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->sendInfo(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_21

    .line 141
    nop

    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_b1
        :pswitch_b8
    .end packed-switch

    .line 116
    :pswitch_data_c8
    .packed-switch 0x1
        :pswitch_7f
        :pswitch_9a
    .end packed-switch
.end method

.method public setCancel()V
    .registers 2

    .prologue
    .line 89
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->mIsCancel:Z

    .line 90
    return-void
.end method
