.class public Lcom/samsung/musicplus/player/SetAsActivity;
.super Landroid/app/Activity;
.source "SetAsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;
    }
.end annotation


# static fields
.field private static final ALARM_PACKAGE_NAME:Ljava/lang/String; = "com.sec.android.app.clockpackage"

.field private static final CLASSNAME:Ljava/lang/String;

.field private static final COTACT_PACKAGE_NAME:Ljava/lang/String; = "com.android.contacts"

.field private static final PHONE_PACKAGE_NAME:Ljava/lang/String; = "com.android.phone"

.field public static final SIMSLOT1:I = 0x0

.field public static final SIMSLOT2:I = 0x1

.field private static final SIM_SLOT_1:Ljava/lang/String; = "gsm.sim.state"

.field private static final SIM_SLOT_2:Ljava/lang/String; = "gsm.sim.state2"

.field private static final SIM_SLOT_DSDS:Ljava/lang/String; = "gsm.sim.state_1"

.field private static final SIM_SLOT_NUM:Ljava/lang/String; = "ril.MSIMM"

.field private static final SIM_STATE_ABSENT:Ljava/lang/String; = "ABSENT"

.field private static final SIM_STATE_READY:Ljava/lang/String; = "READY"


# instance fields
.field private mAlarmtoneRadioButton:Landroid/widget/RadioButton;

.field private final mAudioFocusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

.field private mCustomDone:Landroid/widget/TextView;

.field private mFilePath:Ljava/lang/String;

.field private mIsMultiSIMSetAsMode:Z

.field private mMediaPlayer:Landroid/media/MediaPlayer;

.field private mOffset:I

.field private mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

.field private mUri:Landroid/net/Uri;

.field private simCardDialog:Landroid/app/AlertDialog$Builder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 51
    const-class v0, Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    .line 49
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->simCardDialog:Landroid/app/AlertDialog$Builder;

    .line 71
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mIsMultiSIMSetAsMode:Z

    .line 473
    new-instance v0, Lcom/samsung/musicplus/player/SetAsActivity$4;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/SetAsActivity$4;-><init>(Lcom/samsung/musicplus/player/SetAsActivity;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAudioFocusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 497
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/player/SetAsActivity;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/SetAsActivity;

    .prologue
    .line 49
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->handleMenuOk()V

    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/player/SetAsActivity;)Landroid/net/Uri;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/SetAsActivity;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .registers 1

    .prologue
    .line 49
    sget-object v0, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/player/SetAsActivity;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/SetAsActivity;

    .prologue
    .line 49
    iget v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mOffset:I

    return v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/player/SetAsActivity;)Landroid/media/MediaPlayer;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/SetAsActivity;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mMediaPlayer:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/player/SetAsActivity;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/SetAsActivity;

    .prologue
    .line 49
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->stopMediaPlayer()V

    return-void
.end method

.method private checkRadioButtonState()Z
    .registers 2

    .prologue
    .line 338
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method private doSetAs()V
    .registers 10

    .prologue
    const/4 v6, 0x1

    const/4 v8, 0x0

    .line 342
    sget-object v4, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    const-string v5, "doSetAs()"

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    iput-boolean v8, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mIsMultiSIMSetAsMode:Z

    .line 344
    iget-object v4, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v4}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_ab

    .line 345
    const-string v4, "gsm.sim.state"

    const-string v5, "ABSENT"

    invoke-static {v4, v5}, Lcom/samsung/library/music/os/SystemPropertiesCompat;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 346
    .local v2, "sim1State":Ljava/lang/String;
    const-string v4, "gsm.sim.state2"

    const-string v5, "ABSENT"

    invoke-static {v4, v5}, Lcom/samsung/library/music/os/SystemPropertiesCompat;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 347
    .local v3, "sim2State":Ljava/lang/String;
    const-string v4, "READY"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    const-string v4, "READY"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    .line 348
    iput-boolean v6, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mIsMultiSIMSetAsMode:Z

    .line 349
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->showChooseSimCardDialog()V

    .line 390
    .end local v2    # "sim1State":Ljava/lang/String;
    .end local v3    # "sim2State":Ljava/lang/String;
    :cond_38
    :goto_38
    return-void

    .line 353
    .restart local v2    # "sim1State":Ljava/lang/String;
    .restart local v3    # "sim2State":Ljava/lang/String;
    :cond_39
    invoke-static {}, Lcom/samsung/musicplus/player/SetAsActivity;->isSIMInsertedOnlyInSlot2()Z

    move-result v4

    if-nez v4, :cond_47

    const-string v4, "READY"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a5

    .line 354
    :cond_47
    const/16 v4, 0x8

    iget-object v5, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-static {p0, v4, v5}, Lcom/sori/shim/S;->RingtoneManager_setActualDefaultRingtoneUri(Landroid/content/Context;ILandroid/net/Uri;)V

    .line 358
    :goto_4e
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "DEBUG_RINGTONE"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MusicPlayer : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/sori/shim/S;->System_putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 360
    sget-object v4, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "doSetAs() - PhoneRingtone - mUri: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " mOffset: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mOffset:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    const v4, 0x7f0e00a1

    invoke-virtual {p0, v4}, Lcom/samsung/musicplus/player/SetAsActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    goto :goto_38

    .line 356
    :cond_a5
    iget-object v4, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-static {p0, v6, v4}, Lcom/sori/shim/S;->RingtoneManager_setActualDefaultRingtoneUri(Landroid/content/Context;ILandroid/net/Uri;)V

    goto :goto_4e

    .line 364
    .end local v2    # "sim1State":Ljava/lang/String;
    .end local v3    # "sim2State":Ljava/lang/String;
    :cond_ab
    iget-object v4, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v4}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_10f

    .line 365
    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.intent.action.INSERT_OR_EDIT"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 367
    .local v1, "i":Landroid/content/Intent;
    const-string v4, "ringtone_uri"

    iget-object v5, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 368
    const-string v4, "vnd.android.cursor.item/contact"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 371
    :try_start_ca
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/SetAsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_cd
    .catch Landroid/content/ActivityNotFoundException; {:try_start_ca .. :try_end_cd} :catch_f5

    .line 375
    :goto_cd
    sget-object v4, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "doSetAs() - CallerRingtone - mUri: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " mOffset: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mOffset:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_38

    .line 372
    :catch_f5
    move-exception v0

    .line 373
    .local v0, "e":Landroid/content/ActivityNotFoundException;
    sget-object v4, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "doSetAs() - Not found contact application :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_cd

    .line 376
    .end local v0    # "e":Landroid/content/ActivityNotFoundException;
    .end local v1    # "i":Landroid/content/Intent;
    :cond_10f
    iget-object v4, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v4}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_38

    .line 378
    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    const-string v5, "alarm://com.sec.android.app.clockpackage/alarmlist/"

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 381
    .restart local v1    # "i":Landroid/content/Intent;
    const-string v4, "alarm_uri"

    iget-object v5, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 383
    :try_start_12f
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/SetAsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_132
    .catch Landroid/content/ActivityNotFoundException; {:try_start_12f .. :try_end_132} :catch_14e

    .line 387
    :goto_132
    sget-object v4, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "doSetAs() - AlarmTone mUri: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_38

    .line 384
    :catch_14e
    move-exception v0

    .line 385
    .restart local v0    # "e":Landroid/content/ActivityNotFoundException;
    sget-object v4, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "doSetAs() - Not found alarm application :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_132
.end method

.method private getAppIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;

    .prologue
    const/16 v10, 0x8

    .line 166
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    .line 167
    .local v6, "packageManager":Landroid/content/pm/PackageManager;
    const/4 v5, 0x0

    .line 169
    .local v5, "icon":Landroid/graphics/drawable/Drawable;
    if-eqz v6, :cond_d

    .line 170
    :try_start_9
    invoke-virtual {v6, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    :try_end_c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9 .. :try_end_c} :catch_e

    move-result-object v5

    .line 195
    :cond_d
    :goto_d
    return-object v5

    .line 172
    :catch_e
    move-exception v4

    .line 175
    .local v4, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v9, "com.sec.android.app.clockpackage"

    invoke-virtual {v9, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2b

    .line 176
    const v9, 0x7f0a0100

    invoke-virtual {p0, v9}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 177
    .local v0, "alarmTone":Landroid/view/View;
    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    .line 178
    const v9, 0x7f0a0104

    invoke-virtual {p0, v9}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 179
    .local v1, "alarmToneDivider":Landroid/view/View;
    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    .line 181
    .end local v0    # "alarmTone":Landroid/view/View;
    .end local v1    # "alarmToneDivider":Landroid/view/View;
    :cond_2b
    const-string v9, "com.android.phone"

    invoke-virtual {v9, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_47

    .line 182
    const v9, 0x7f0a00f6

    invoke-virtual {p0, v9}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 183
    .local v7, "phoneRington":Landroid/view/View;
    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    .line 184
    const v9, 0x7f0a00fa

    invoke-virtual {p0, v9}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 185
    .local v8, "phoneRingtonDivider":Landroid/view/View;
    invoke-virtual {v8, v10}, Landroid/view/View;->setVisibility(I)V

    .line 187
    .end local v7    # "phoneRington":Landroid/view/View;
    .end local v8    # "phoneRingtonDivider":Landroid/view/View;
    :cond_47
    const-string v9, "com.android.contacts"

    invoke-virtual {v9, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_63

    .line 188
    const v9, 0x7f0a00fb

    invoke-virtual {p0, v9}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 189
    .local v2, "callerRington":Landroid/view/View;
    invoke-virtual {v2, v10}, Landroid/view/View;->setVisibility(I)V

    .line 190
    const v9, 0x7f0a00ff

    invoke-virtual {p0, v9}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 191
    .local v3, "callerRingtonDivider":Landroid/view/View;
    invoke-virtual {v3, v10}, Landroid/view/View;->setVisibility(I)V

    .line 193
    .end local v2    # "callerRington":Landroid/view/View;
    .end local v3    # "callerRingtonDivider":Landroid/view/View;
    :cond_63
    sget-object v9, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getAppIcon() - not found exception!! : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d
.end method

.method private getSongInfo(Landroid/net/Uri;)Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;
    .registers 10
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    const/4 v0, 0x0

    .line 443
    new-instance v7, Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;

    invoke-direct {v7, v0}, Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;-><init>(Lcom/samsung/musicplus/player/SetAsActivity$1;)V

    .line 444
    .local v7, "info":Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;
    const/4 v6, 0x0

    .line 446
    .local v6, "c":Landroid/database/Cursor;
    :try_start_7
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v3, "_data"

    aput-object v3, v2, v1

    const/4 v1, 0x1

    const-string v3, "title"

    aput-object v3, v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 449
    if-eqz v6, :cond_4a

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 450
    const-string v0, "_data"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;->filePath:Ljava/lang/String;

    .line 451
    const-string v0, "title"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;->title:Ljava/lang/String;
    :try_end_44
    .catchall {:try_start_7 .. :try_end_44} :catchall_5d

    .line 458
    :goto_44
    if-eqz v6, :cond_49

    .line 459
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 462
    :cond_49
    return-object v7

    .line 453
    :cond_4a
    const v0, 0x7f0e00a6

    :try_start_4d
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/SetAsActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 455
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->finish()V
    :try_end_5c
    .catchall {:try_start_4d .. :try_end_5c} :catchall_5d

    goto :goto_44

    .line 458
    :catchall_5d
    move-exception v0

    if-eqz v6, :cond_63

    .line 459
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_63
    throw v0
.end method

.method private handleMenuOk()V
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 255
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mFilePath:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 256
    .local v1, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_21

    .line 257
    const v3, 0x7f0e00a6

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/player/SetAsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {p0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 259
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->finish()V

    .line 279
    :cond_20
    :goto_20
    return-void

    .line 262
    :cond_21
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 264
    .local v2, "values":Landroid/content/ContentValues;
    :try_start_26
    iget-object v3, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v3}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v3

    if-nez v3, :cond_36

    iget-object v3, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v3}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_51

    .line 265
    :cond_36
    const-string v3, "is_ringtone"

    const-string v4, "1"

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_26 .. :try_end_3d} :catch_61
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_26 .. :try_end_3d} :catch_7f

    .line 274
    :cond_3d
    :goto_3d
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-static {v3, v4, v2, v6, v6}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 275
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->doSetAs()V

    .line 276
    iget-boolean v3, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mIsMultiSIMSetAsMode:Z

    if-nez v3, :cond_20

    .line 277
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->finish()V

    goto :goto_20

    .line 266
    :cond_51
    :try_start_51
    iget-object v3, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v3}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_3d

    .line 267
    const-string v3, "is_alarm"

    const-string v4, "1"

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_60
    .catch Ljava/lang/IllegalArgumentException; {:try_start_51 .. :try_end_60} :catch_61
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_51 .. :try_end_60} :catch_7f

    goto :goto_3d

    .line 269
    :catch_61
    move-exception v0

    .line 270
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    sget-object v3, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "IllegalArgumentException occured :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3d

    .line 271
    .end local v0    # "ex":Ljava/lang/IllegalArgumentException;
    :catch_7f
    move-exception v0

    .line 272
    .local v0, "ex":Ljava/lang/UnsupportedOperationException;
    sget-object v3, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UnsupportedOperationException occured :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/UnsupportedOperationException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3d
.end method

.method private static isSIMInsertedOnlyInSlot2()Z
    .registers 3

    .prologue
    .line 393
    const-string v2, "ril.MSIMM"

    invoke-static {v2}, Lcom/samsung/library/music/os/SystemPropertiesCompat;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 394
    .local v1, "simm":Ljava/lang/String;
    const/4 v0, 0x1

    .line 395
    .local v0, "onlyInSlot2":Z
    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 396
    const/4 v0, 0x1

    .line 400
    :goto_10
    return v0

    .line 398
    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method private setAppIconImage()V
    .registers 6

    .prologue
    .line 154
    const v4, 0x7f0a00f8

    invoke-virtual {p0, v4}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 155
    .local v3, "phone":Landroid/widget/ImageView;
    const-string v4, "com.android.phone"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/player/SetAsActivity;->getAppIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 156
    .local v2, "icon":Landroid/graphics/drawable/Drawable;
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 158
    const v4, 0x7f0a00fd

    invoke-virtual {p0, v4}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 159
    .local v1, "contact":Landroid/widget/ImageView;
    const-string v4, "com.android.contacts"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/player/SetAsActivity;->getAppIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 161
    const v4, 0x7f0a0102

    invoke-virtual {p0, v4}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 162
    .local v0, "alarm":Landroid/widget/ImageView;
    const-string v4, "com.sec.android.app.clockpackage"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/player/SetAsActivity;->getAppIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 163
    return-void
.end method

.method private setCustomCancelDone()V
    .registers 5

    .prologue
    .line 228
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/ActionBar;->getCustomView()Landroid/view/View;

    move-result-object v1

    .line 229
    .local v1, "customView":Landroid/view/View;
    const v2, 0x7f0a0043

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    .line 230
    iget-object v2, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 231
    iget-object v2, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 232
    iget-object v2, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    new-instance v3, Lcom/samsung/musicplus/player/SetAsActivity$1;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/player/SetAsActivity$1;-><init>(Lcom/samsung/musicplus/player/SetAsActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    const v2, 0x7f0a0042

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 240
    .local v0, "customCancel":Landroid/widget/TextView;
    new-instance v2, Lcom/samsung/musicplus/player/SetAsActivity$2;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/player/SetAsActivity$2;-><init>(Lcom/samsung/musicplus/player/SetAsActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    return-void
.end method

.method private showChooseSimCardDialog()V
    .registers 7

    .prologue
    .line 404
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "select_name_1"

    invoke-static {v4, v5}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 405
    .local v2, "strSim1":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "select_name_2"

    invoke-static {v4, v5}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 407
    .local v3, "strSim2":Ljava/lang/String;
    const/4 v4, 0x2

    new-array v1, v4, [Ljava/lang/CharSequence;

    const/4 v4, 0x0

    aput-object v2, v1, v4

    const/4 v4, 0x1

    aput-object v3, v1, v4

    .line 411
    .local v1, "items":[Ljava/lang/CharSequence;
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/samsung/musicplus/player/SetAsActivity;->simCardDialog:Landroid/app/AlertDialog$Builder;

    .line 412
    iget-object v4, p0, Lcom/samsung/musicplus/player/SetAsActivity;->simCardDialog:Landroid/app/AlertDialog$Builder;

    const v5, 0x7f0e00a5

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 413
    iget-object v4, p0, Lcom/samsung/musicplus/player/SetAsActivity;->simCardDialog:Landroid/app/AlertDialog$Builder;

    new-instance v5, Lcom/samsung/musicplus/player/SetAsActivity$3;

    invoke-direct {v5, p0}, Lcom/samsung/musicplus/player/SetAsActivity$3;-><init>(Lcom/samsung/musicplus/player/SetAsActivity;)V

    invoke-virtual {v4, v1, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 438
    iget-object v4, p0, Lcom/samsung/musicplus/player/SetAsActivity;->simCardDialog:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 439
    .local v0, "alert":Landroid/app/AlertDialog;
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 440
    return-void
.end method

.method private stopMediaPlayer()V
    .registers 2

    .prologue
    .line 466
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    .line 467
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 468
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 469
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 471
    :cond_11
    return-void
.end method

.method private updateRadioButon(Landroid/widget/RadioButton;)V
    .registers 5
    .param p1, "selectedRadioButton"    # Landroid/widget/RadioButton;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 319
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

    if-eq p1, v0, :cond_e

    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

    if-eq p1, v0, :cond_e

    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    if-ne p1, v0, :cond_1d

    .line 322
    :cond_e
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 323
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 324
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 327
    :cond_1d
    invoke-virtual {p1, v2}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 329
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    if-eqz v0, :cond_3a

    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->checkRadioButtonState()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 330
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    if-eqz v0, :cond_3a

    .line 331
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 332
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 335
    :cond_3a
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x1

    .line 283
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_36

    .line 308
    :cond_8
    :goto_8
    return-void

    .line 285
    :sswitch_9
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

    if-eqz v0, :cond_8

    .line 286
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/SetAsActivity;->updateRadioButon(Landroid/widget/RadioButton;)V

    .line 287
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->sendAccessibilityEvent(I)V

    goto :goto_8

    .line 292
    :sswitch_18
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

    if-eqz v0, :cond_8

    .line 293
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/SetAsActivity;->updateRadioButon(Landroid/widget/RadioButton;)V

    .line 294
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->sendAccessibilityEvent(I)V

    goto :goto_8

    .line 299
    :sswitch_27
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    if-eqz v0, :cond_8

    .line 300
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/SetAsActivity;->updateRadioButon(Landroid/widget/RadioButton;)V

    .line 301
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->sendAccessibilityEvent(I)V

    goto :goto_8

    .line 283
    :sswitch_data_36
    .sparse-switch
        0x7f0a00f6 -> :sswitch_9
        0x7f0a00fb -> :sswitch_18
        0x7f0a0100 -> :sswitch_27
    .end sparse-switch
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 2
    .param p1, "mp"    # Landroid/media/MediaPlayer;

    .prologue
    .line 494
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->stopMediaPlayer()V

    .line 495
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 251
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 252
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 12
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/16 v9, 0x8

    .line 99
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 100
    sget-object v7, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    const-string v8, "onCreate()"

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    const v7, 0x7f040054

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->setContentView(I)V

    .line 103
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->setCustomCancelDone()V

    .line 105
    const-string v7, "audio"

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/media/AudioManager;

    iput-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAudioManager:Landroid/media/AudioManager;

    .line 107
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 108
    .local v3, "data":Landroid/os/Bundle;
    if-eqz v3, :cond_3f

    .line 109
    const-string v7, "extra_uri"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/Uri;

    invoke-static {v7}, Lcom/sori/shim/S;->SetAs_publicUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v7

    iput-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    .line 110
    iget-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    if-nez v7, :cond_3f

    .line 111
    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v8, "Did you miss MusicIntent.EXTRA_URI as extra value?"

    invoke-direct {v7, v8}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v7

    .line 115
    :cond_3f
    iget-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;

    invoke-direct {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->getSongInfo(Landroid/net/Uri;)Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;

    move-result-object v4

    .line 116
    .local v4, "info":Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;
    iget-object v7, v4, Lcom/samsung/musicplus/player/SetAsActivity$SongInfo;->filePath:Ljava/lang/String;

    iput-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mFilePath:Ljava/lang/String;

    .line 118
    const v7, 0x7f0a00f6

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 119
    .local v5, "phoneRingtone":Landroid/view/View;
    const v7, 0x7f0a00fb

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 120
    .local v1, "callerRingtone":Landroid/view/View;
    const v7, 0x7f0a0100

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 121
    .local v0, "alarmTone":Landroid/view/View;
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->setAppIconImage()V

    .line 123
    invoke-virtual {v5, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 133
    .local v2, "context":Landroid/content/Context;
    invoke-static {v2, v5}, Lcom/samsung/musicplus/util/UiUtils;->setReferenceListBackgroundWithHover(Landroid/content/Context;Landroid/view/View;)V

    .line 134
    invoke-static {v2, v1}, Lcom/samsung/musicplus/util/UiUtils;->setReferenceListBackgroundWithHover(Landroid/content/Context;Landroid/view/View;)V

    .line 135
    invoke-static {v2, v0}, Lcom/samsung/musicplus/util/UiUtils;->setReferenceListBackgroundWithHover(Landroid/content/Context;Landroid/view/View;)V

    .line 137
    const v7, 0x7f0a00f7

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioButton;

    iput-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mPhoneRingtoneRadioButton:Landroid/widget/RadioButton;

    .line 138
    const v7, 0x7f0a00fc

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioButton;

    iput-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCallerRingtoneRadioButton:Landroid/widget/RadioButton;

    .line 139
    const v7, 0x7f0a0101

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioButton;

    iput-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    .line 141
    const-string v7, "phone"

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/player/SetAsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/telephony/TelephonyManager;

    .line 142
    .local v6, "telephony":Landroid/telephony/TelephonyManager;
    invoke-static {v6}, Lcom/samsung/library/music/telephony/TelephonyManagerCompat;->isVoiceCapable(Landroid/telephony/TelephonyManager;)Z

    move-result v7

    if-nez v7, :cond_b2

    .line 143
    invoke-virtual {v5, v9}, Landroid/view/View;->setVisibility(I)V

    .line 144
    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 145
    iget-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAlarmtoneRadioButton:Landroid/widget/RadioButton;

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 148
    :cond_b2
    if-eqz p1, :cond_bd

    .line 149
    const-string v7, "offset"

    const/4 v8, 0x0

    invoke-virtual {p1, v7, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mOffset:I

    .line 151
    :cond_bd
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .prologue
    .line 221
    sget-object v0, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    const-string v1, "onDestroy()"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAudioFocusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 223
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->stopMediaPlayer()V

    .line 224
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 225
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 5
    .param p1, "v"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 527
    const/4 v0, 0x0

    return v0
.end method

.method protected onPause()V
    .registers 3

    .prologue
    .line 213
    sget-object v0, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    const-string v1, "onPause()"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mAudioFocusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 215
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->stopMediaPlayer()V

    .line 216
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 217
    return-void
.end method

.method protected onResume()V
    .registers 4

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 200
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 202
    invoke-direct {p0}, Lcom/samsung/musicplus/player/SetAsActivity;->checkRadioButtonState()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 203
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 204
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 209
    :goto_16
    return-void

    .line 206
    :cond_17
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 207
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mCustomDone:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_16
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 5
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 312
    sget-object v0, Lcom/samsung/musicplus/player/SetAsActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSaveInstanceState : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    const-string v0, "offset"

    iget v1, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mOffset:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 314
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 315
    return-void
.end method
