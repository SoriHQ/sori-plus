.class public Lcom/samsung/musicplus/ActivityLauncher;
.super Landroid/app/Activity;
.source "ActivityLauncher.java"

# interfaces
.implements Lcom/samsung/musicplus/service/PlayerServiceCommandAction;
.implements Lcom/samsung/musicplus/service/PlayerServiceStateAction;


# static fields
.field private static final ACTION_PLAY:Ljava/lang/String; = "com.sec.android.music.intent.action.PLAY"

.field private static final ACTION_PLAY_NEXT:Ljava/lang/String; = "com.sec.android.app.music.intent.action.PLAY_NEXT"

.field private static final ACTION_PLAY_PREVIOUS:Ljava/lang/String; = "com.sec.android.app.music.intent.action.PLAY_PREVIOUS"

.field private static final ACTION_SHUFFL_OFF:Ljava/lang/String; = "com.sec.android.app.music.intent.action.SUFFLE_OFF"

.field private static final ACTION_SHUFFL_ON:Ljava/lang/String; = "com.sec.android.app.music.intent.action.SUFFLE_ON"

.field private static final ACTION_STOP:Ljava/lang/String; = "com.sec.android.app.music.intent.action.STOP"

.field private static final EXTRA_LAUNCH_MUSIC_PLAYER:Ljava/lang/String; = "launchMusicPlayer"

.field private static final TAG:Ljava/lang/String; = "MusicExtraLauncher"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private play(ILjava/lang/String;[JILjava/lang/String;)V
    .registers 10
    .param p1, "listType"    # I
    .param p2, "keyWord"    # Ljava/lang/String;
    .param p3, "list"    # [J
    .param p4, "position"    # I
    .param p5, "deviceId"    # Ljava/lang/String;

    .prologue
    .line 156
    const-string v1, "MusicExtraLauncher"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "play() list type : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " position : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " deviceId : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 161
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "com.samsung.musicplus.action.SERVICE_COMMAND"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 162
    const-string v1, "command"

    const-string v2, "openList"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    const-string v1, "listType"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 164
    const-string v1, "listQueryKey"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 165
    const-string v1, "list"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[J)Landroid/content/Intent;

    .line 166
    const-string v1, "listPosition"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 167
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/ActivityLauncher;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 168
    return-void
.end method

.method private playAndStartPlayerActivity(ILjava/lang/String;[JI)V
    .registers 11
    .param p1, "listType"    # I
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "list"    # [J
    .param p4, "position"    # I

    .prologue
    .line 121
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/ActivityLauncher;->playAndStartPlayerActivity(ILjava/lang/String;[JILjava/lang/String;)V

    .line 122
    return-void
.end method

.method private playAndStartPlayerActivity(ILjava/lang/String;[JILjava/lang/String;)V
    .registers 6
    .param p1, "listType"    # I
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "list"    # [J
    .param p4, "position"    # I
    .param p5, "deviceId"    # Ljava/lang/String;

    .prologue
    .line 126
    invoke-direct/range {p0 .. p5}, Lcom/samsung/musicplus/ActivityLauncher;->play(ILjava/lang/String;[JILjava/lang/String;)V

    .line 133
    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->launchPlayerActivity(Landroid/app/Activity;)V

    .line 134
    return-void
.end method

.method private setShuffleMode(Z)V
    .registers 6
    .param p1, "on"    # Z

    .prologue
    .line 171
    const-string v1, "MusicExtraLauncher"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setShuffleMode() - on : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 173
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "com.android.music.settingchanged"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 174
    const-string v2, "shuffle"

    if-eqz p1, :cond_30

    const/4 v1, 0x1

    :goto_29
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 176
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/ActivityLauncher;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 177
    return-void

    .line 174
    :cond_30
    const/4 v1, 0x0

    goto :goto_29
.end method

.method private startService(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "command"    # Ljava/lang/String;
    .param p3, "force"    # Z

    .prologue
    .line 146
    const-string v1, "MusicExtraLauncher"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startService() context : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " command: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " force: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 149
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "com.samsung.musicplus.action.SERVICE_COMMAND"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 150
    const-string v1, "command"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 151
    const-string v1, "force"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 152
    invoke-virtual {p1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 153
    return-void
.end method


# virtual methods
.method public handleIntent(Landroid/content/Intent;)V
    .registers 15
    .param p1, "i"    # Landroid/content/Intent;

    .prologue
    const/4 v12, 0x0

    const/4 v11, 0x1

    .line 75
    const-string v8, "MusicExtraLauncher"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleIntent intent : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    invoke-virtual {p0}, Lcom/samsung/musicplus/ActivityLauncher;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 78
    .local v1, "context":Landroid/content/Context;
    const-string v8, "launchMusicPlayer"

    invoke-virtual {p1, v8, v12}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    .line 80
    .local v3, "launchMusic":Z
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 81
    .local v0, "action":Ljava/lang/String;
    const-string v8, "MusicExtraLauncher"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleIntent: action: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", lauch music : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v8, "com.sec.android.music.intent.action.PLAY"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_58

    .line 84
    const-string v8, "play"

    invoke-direct {p0, v1, v8, v11}, Lcom/samsung/musicplus/ActivityLauncher;->startService(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 118
    :cond_57
    :goto_57
    return-void

    .line 85
    :cond_58
    const-string v8, "com.sec.android.app.music.intent.action.PLAY_PREVIOUS"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_66

    .line 86
    const-string v8, "previous"

    invoke-direct {p0, v1, v8, v11}, Lcom/samsung/musicplus/ActivityLauncher;->startService(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_57

    .line 87
    :cond_66
    const-string v8, "com.sec.android.app.music.intent.action.PLAY_NEXT"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_74

    .line 88
    const-string v8, "next"

    invoke-direct {p0, v1, v8, v11}, Lcom/samsung/musicplus/ActivityLauncher;->startService(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_57

    .line 89
    :cond_74
    const-string v8, "com.sec.android.app.music.intent.action.STOP"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_82

    .line 92
    const-string v8, "pause"

    invoke-direct {p0, v1, v8, v11}, Lcom/samsung/musicplus/ActivityLauncher;->startService(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_57

    .line 93
    :cond_82
    const-string v8, "com.sec.android.app.music.intent.action.SUFFLE_ON"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8e

    .line 94
    invoke-direct {p0, v11}, Lcom/samsung/musicplus/ActivityLauncher;->setShuffleMode(Z)V

    goto :goto_57

    .line 95
    :cond_8e
    const-string v8, "com.sec.android.app.music.intent.action.SUFFLE_OFF"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9a

    .line 96
    invoke-direct {p0, v12}, Lcom/samsung/musicplus/ActivityLauncher;->setShuffleMode(Z)V

    goto :goto_57

    .line 97
    :cond_9a
    const-string v8, "com.samsung.musicplus.intent.action.PLAY_CONTENTS"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_57

    .line 99
    const-string v8, "base_uri"

    invoke-virtual {p1, v8}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v7

    check-cast v7, Landroid/net/Uri;

    .line 102
    .local v7, "uri":Landroid/net/Uri;
    if-eqz v7, :cond_57

    .line 105
    invoke-static {v7}, Lcom/samsung/musicplus/util/ListUtils;->convertToListType(Landroid/net/Uri;)I

    move-result v5

    .line 106
    .local v5, "listType":I
    const/4 v8, -0x1

    if-eq v5, v8, :cond_57

    .line 112
    const-string v8, "list"

    invoke-virtual {p1, v8}, Landroid/content/Intent;->getLongArrayExtra(Ljava/lang/String;)[J

    move-result-object v4

    .line 113
    .local v4, "list":[J
    const-string v8, "listPosition"

    invoke-virtual {p1, v8, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    .line 114
    .local v6, "position":I
    const-string v8, "listQueryKey"

    invoke-virtual {p1, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 116
    .local v2, "key":Ljava/lang/String;
    invoke-direct {p0, v5, v2, v4, v6}, Lcom/samsung/musicplus/ActivityLauncher;->playAndStartPlayerActivity(ILjava/lang/String;[JI)V

    goto :goto_57
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 38
    const-string v1, "MusicExtraLauncher"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onCreate() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 40
    invoke-virtual {p0}, Lcom/samsung/musicplus/ActivityLauncher;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 41
    .local v0, "i":Landroid/content/Intent;
    if-nez v0, :cond_25

    .line 42
    invoke-virtual {p0}, Lcom/samsung/musicplus/ActivityLauncher;->finish()V

    .line 47
    :goto_24
    return-void

    .line 45
    :cond_25
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/ActivityLauncher;->handleIntent(Landroid/content/Intent;)V

    .line 46
    invoke-virtual {p0}, Lcom/samsung/musicplus/ActivityLauncher;->finish()V

    goto :goto_24
.end method

.method protected onDestroy()V
    .registers 3

    .prologue
    .line 70
    const-string v0, "MusicExtraLauncher"

    const-string v1, "onDestroy()"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 72
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 51
    const-string v0, "MusicExtraLauncher"

    const-string v1, "onNewIntent"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    if-nez p1, :cond_d

    .line 53
    invoke-virtual {p0}, Lcom/samsung/musicplus/ActivityLauncher;->finish()V

    .line 59
    :goto_c
    return-void

    .line 56
    :cond_d
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/ActivityLauncher;->handleIntent(Landroid/content/Intent;)V

    .line 57
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 58
    invoke-virtual {p0}, Lcom/samsung/musicplus/ActivityLauncher;->finish()V

    goto :goto_c
.end method

.method protected onPause()V
    .registers 3

    .prologue
    .line 63
    const-string v0, "MusicExtraLauncher"

    const-string v1, "onPause()"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Lcom/samsung/musicplus/ActivityLauncher;->finish()V

    .line 65
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 66
    return-void
.end method
