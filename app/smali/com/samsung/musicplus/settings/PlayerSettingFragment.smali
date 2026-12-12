.class public Lcom/samsung/musicplus/settings/PlayerSettingFragment;
.super Landroid/preference/PreferenceFragment;
.source "PlayerSettingFragment.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/preference/Preference$OnPreferenceChangeListener;
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/settings/PlayerSettingFragment$CustomTimePickerDialog;
    }
.end annotation


# static fields
.field private static final AUTO_OFF_CUSTOM:Ljava/lang/String; = "-999"

.field private static final AUTO_OFF_DEFAULT:Ljava/lang/String; = "0"

.field private static final DIVIDER:Ljava/lang/String; = ", "

.field private static final TAG:Ljava/lang/String; = "MusicSetting"

.field private static final UPDATE_AUTO_OFF:I = 0x1


# instance fields
.field private final SAFX_GENRE_INFO:Ljava/lang/String;

.field private final SAFX_REQUEST_GENRE:Ljava/lang/String;

.field private mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

.field private final mAudioPathChangedReceiver:Landroid/content/BroadcastReceiver;

.field private final mAutoOffReceiver:Landroid/content/BroadcastReceiver;

.field private mContext:Landroid/content/Context;

.field private mCuAutoOffHour:I

.field private mCuAutoOffMin:I

.field private mMusicAutoOff:Landroid/preference/ListPreference;

.field private mPause:Z

.field private mPlayListsMenuSetting:Landroid/preference/Preference;

.field private mPrefScreen:Landroid/preference/PreferenceScreen;

.field private mSAEffectInfoReceiver:Landroid/content/BroadcastReceiver;

.field private mSoundAlive:Landroid/preference/Preference;

.field private final mSummaryUpdateHandler:Landroid/os/Handler;

.field private mTabMenuSetting:Landroid/preference/Preference;

.field mTimeSetListener:Landroid/app/TimePickerDialog$OnTimeSetListener;

.field private mUiPreference:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 40
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    .line 70
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPause:Z

    .line 72
    const-string v0, "com.sec.android.app.safx.ACTION_REQUEST_GENRE"

    iput-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->SAFX_REQUEST_GENRE:Ljava/lang/String;

    .line 74
    const-string v0, "com.sec.android.app.SA_GENRE_INFO"

    iput-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->SAFX_GENRE_INFO:Ljava/lang/String;

    .line 247
    new-instance v0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment$1;-><init>(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mSummaryUpdateHandler:Landroid/os/Handler;

    .line 279
    new-instance v0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;-><init>(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mTimeSetListener:Landroid/app/TimePickerDialog$OnTimeSetListener;

    .line 421
    new-instance v0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment$3;-><init>(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mAutoOffReceiver:Landroid/content/BroadcastReceiver;

    .line 430
    new-instance v0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$4;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment$4;-><init>(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mAudioPathChangedReceiver:Landroid/content/BroadcastReceiver;

    .line 438
    new-instance v0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$5;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment$5;-><init>(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mSAEffectInfoReceiver:Landroid/content/BroadcastReceiver;

    .line 451
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updateAutoOffSummary()V

    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)Landroid/preference/ListPreference;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    .prologue
    .line 40
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    return v0
.end method

.method static synthetic access$202(Lcom/samsung/musicplus/settings/PlayerSettingFragment;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;
    .param p1, "x1"    # I

    .prologue
    .line 40
    iput p1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    return p1
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    .prologue
    .line 40
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    return v0
.end method

.method static synthetic access$302(Lcom/samsung/musicplus/settings/PlayerSettingFragment;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;
    .param p1, "x1"    # I

    .prologue
    .line 40
    iput p1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    return p1
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/settings/PlayerSettingFragment;I)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;
    .param p1, "x1"    # I

    .prologue
    .line 40
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->setAlarm(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)Landroid/content/SharedPreferences;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/settings/PlayerSettingFragment;Landroid/content/SharedPreferences;Ljava/lang/String;I)V
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;
    .param p1, "x1"    # Landroid/content/SharedPreferences;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # I

    .prologue
    .line 40
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->savePreference(Landroid/content/SharedPreferences;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mSummaryUpdateHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updateSoundAlive()V

    return-void
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/settings/PlayerSettingFragment;II)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/PlayerSettingFragment;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 40
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updateSAEffectState(II)V

    return-void
.end method

.method private getCustomSetTime()Ljava/lang/CharSequence;
    .registers 6

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 344
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    if-nez v0, :cond_28

    .line 345
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    if-ne v0, v3, :cond_12

    .line 346
    const v0, 0x7f0e0035

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 367
    :goto_11
    return-object v0

    .line 347
    :cond_12
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    if-le v0, v3, :cond_aa

    .line 348
    const v0, 0x7f0e0036

    new-array v1, v3, [Ljava/lang/Object;

    iget v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 350
    :cond_28
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    if-ne v0, v3, :cond_5a

    .line 351
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    if-nez v0, :cond_38

    .line 352
    const v0, 0x7f0e0037

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 353
    :cond_38
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    if-ne v0, v3, :cond_44

    .line 354
    const v0, 0x7f0e0038

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 355
    :cond_44
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    if-le v0, v3, :cond_aa

    .line 356
    const v0, 0x7f0e0039

    new-array v1, v3, [Ljava/lang/Object;

    iget v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 358
    :cond_5a
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    if-le v0, v3, :cond_aa

    .line 359
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    if-nez v0, :cond_74

    .line 360
    const v0, 0x7f0e003a

    new-array v1, v3, [Ljava/lang/Object;

    iget v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 361
    :cond_74
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    if-ne v0, v3, :cond_8a

    .line 362
    const v0, 0x7f0e003b

    new-array v1, v3, [Ljava/lang/Object;

    iget v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 363
    :cond_8a
    iget v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    if-le v0, v3, :cond_aa

    .line 364
    const v0, 0x7f0e003c

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    iget v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_11

    .line 367
    :cond_aa
    const/4 v0, 0x0

    goto/16 :goto_11
.end method

.method private initializeSettingMenu()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 109
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPrefScreen:Landroid/preference/PreferenceScreen;

    const-string v2, "tab_menu_list"

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mTabMenuSetting:Landroid/preference/Preference;

    .line 112
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPrefScreen:Landroid/preference/PreferenceScreen;

    const-string v2, "playlist_menu_list"

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPlayListsMenuSetting:Landroid/preference/Preference;

    .line 115
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPrefScreen:Landroid/preference/PreferenceScreen;

    const-string v2, "sound_alive"

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mSoundAlive:Landroid/preference/Preference;

    .line 118
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPrefScreen:Landroid/preference/PreferenceScreen;

    const-string v2, "music_auto_off"

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/ListPreference;

    iput-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    .line 119
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    invoke-virtual {v1, p0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 120
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updateAutoOffstatus()V

    .line 123
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPrefScreen:Landroid/preference/PreferenceScreen;

    const-string v2, "lyric"

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/CheckBoxPreference;

    .line 124
    .local v0, "lyric":Landroid/preference/CheckBoxPreference;
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    const-string v2, "lyric"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setDefaultValue(Ljava/lang/Object;)V

    .line 126
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->isLocalOrNoList()Z

    move-result v1

    if-nez v1, :cond_57

    .line 127
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setEnabled(Z)V

    .line 131
    :goto_56
    return-void

    .line 129
    :cond_57
    invoke-virtual {v0, v3}, Landroid/preference/CheckBoxPreference;->setEnabled(Z)V

    goto :goto_56
.end method

.method private isLocalOrNoList()Z
    .registers 3

    .prologue
    .line 415
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentPath()Ljava/lang/String;

    move-result-object v0

    .line 418
    .local v0, "path":Ljava/lang/String;
    if-eqz v0, :cond_c

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isLocalContents(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    :cond_c
    const/4 v1, 0x1

    :goto_d
    return v1

    :cond_e
    const/4 v1, 0x0

    goto :goto_d
.end method

.method private savePreference(Landroid/content/SharedPreferences;Ljava/lang/String;I)V
    .registers 8
    .param p1, "sp"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "value"    # I

    .prologue
    .line 183
    const-string v1, "MusicSetting"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savePreference key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 185
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 186
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 187
    return-void
.end method

.method private savePreference(Landroid/content/SharedPreferences;Ljava/lang/String;Z)V
    .registers 8
    .param p1, "sp"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "value"    # Z

    .prologue
    .line 190
    const-string v1, "MusicSetting"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savePreference key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 192
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 193
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 194
    return-void
.end method

.method private setAlarm(I)V
    .registers 9
    .param p1, "autoOffTime"    # I

    .prologue
    .line 323
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    const-string v3, "alarm"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 324
    .local v0, "am":Landroid/app/AlarmManager;
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    new-instance v4, Landroid/content/Intent;

    const-string v5, "com.samsung.musicplus.intent.action.MUSIC_AUTO_OFF"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v5, 0x8000000

    invoke-static {v2, v3, v4, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 326
    .local v1, "pi":Landroid/app/PendingIntent;
    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 327
    if-eqz p1, :cond_29

    .line 328
    const/4 v2, 0x3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    int-to-long v5, p1

    add-long/2addr v3, v5

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    .line 332
    :cond_29
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mSummaryUpdateHandler:Landroid/os/Handler;

    const/4 v3, 0x1

    const-wide/16 v4, 0x64

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 333
    return-void
.end method

.method private setAutoOff(Ljava/lang/Object;)Z
    .registers 10
    .param p1, "newValue"    # Ljava/lang/Object;

    .prologue
    const/4 v5, 0x1

    const/4 v7, 0x0

    .line 304
    iput v7, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    .line 305
    iput v7, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    move-object v6, p1

    .line 306
    check-cast v6, Ljava/lang/String;

    .line 308
    .local v6, "sr":Ljava/lang/String;
    const-string v1, "-999"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 309
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    const-string v2, "music_auto_off_custom_hour"

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    .line 310
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    const-string v2, "music_auto_off_custom_min"

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    .line 311
    new-instance v0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$CustomTimePickerDialog;

    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mTimeSetListener:Landroid/app/TimePickerDialog$OnTimeSetListener;

    iget v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    iget v4, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/settings/PlayerSettingFragment$CustomTimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    .line 313
    .local v0, "dialog":Lcom/samsung/musicplus/settings/PlayerSettingFragment$CustomTimePickerDialog;
    const v1, 0x7f0e004e

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment$CustomTimePickerDialog;->setTitle(I)V

    .line 314
    invoke-virtual {v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment$CustomTimePickerDialog;->show()V

    move v5, v7

    .line 319
    .end local v0    # "dialog":Lcom/samsung/musicplus/settings/PlayerSettingFragment$CustomTimePickerDialog;
    :goto_3c
    return v5

    .line 318
    :cond_3d
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->setAlarm(I)V

    goto :goto_3c
.end method

.method private updateAutoOffSummary()V
    .registers 3

    .prologue
    .line 336
    const-string v0, "-999"

    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 337
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getCustomSetTime()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 341
    :goto_17
    return-void

    .line 339
    :cond_18
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_17
.end method

.method private updateAutoOffstatus()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 259
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    const-string v3, "music_service_pref"

    const/4 v4, 0x4

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 261
    .local v1, "pref":Landroid/content/SharedPreferences;
    const-string v2, "completed"

    const-string v3, "music_auto_off"

    const-string v4, "0"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 262
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    const-string v3, "0"

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 263
    const-string v2, "music_auto_off"

    const-string v3, "-1"

    invoke-static {v2, v3}, Lcom/samsung/musicplus/util/ServiceUtils;->savePreferencesString(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    :cond_28
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.samsung.musicplus.intent.action.MUSIC_AUTO_OFF"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v4, 0x20000000

    invoke-static {v2, v5, v3, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 268
    .local v0, "pi":Landroid/app/PendingIntent;
    if-nez v0, :cond_40

    .line 269
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    const-string v3, "0"

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 272
    :cond_40
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mMusicAutoOff:Landroid/preference/ListPreference;

    invoke-virtual {v2}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-999"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_62

    .line 273
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    const-string v3, "music_auto_off_custom_hour"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffHour:I

    .line 274
    iget-object v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    const-string v3, "music_auto_off_custom_min"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mCuAutoOffMin:I

    .line 276
    :cond_62
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updateAutoOffSummary()V

    .line 277
    return-void
.end method

.method private updatePlayListsMenuSummary()V
    .registers 9

    .prologue
    .line 389
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 390
    .local v1, "playlistMenuString":Ljava/lang/StringBuilder;
    iget-object v5, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    const-string v6, "playlist_menu_list"

    const-string v7, "-11|-12|-13|-14"

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 392
    .local v0, "playlistMenu":Ljava/lang/String;
    new-instance v3, Ljava/util/StringTokenizer;

    const-string v5, "|"

    invoke-direct {v3, v0, v5}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    .local v3, "strToken":Ljava/util/StringTokenizer;
    :cond_16
    :goto_16
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_40

    .line 396
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextElement()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 397
    .local v4, "token":Ljava/lang/String;
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 399
    .local v2, "plid":I
    int-to-long v5, v2

    invoke-static {v5, v6}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultPlaylistName(J)I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_16

    .line 401
    const-string v5, ", "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_16

    .line 404
    .end local v2    # "plid":I
    .end local v4    # "token":Ljava/lang/String;
    :cond_40
    iget-object v5, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPlayListsMenuSetting:Landroid/preference/Preference;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 405
    return-void
.end method

.method private updateSAEffectState(II)V
    .registers 7
    .param p1, "genre"    # I
    .param p2, "preset"    # I

    .prologue
    .line 231
    const-string v1, "MusicSetting"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSAEffectState genre = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " preset = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mSoundAlive:Landroid/preference/Preference;

    if-nez v1, :cond_27

    .line 243
    :goto_26
    return-void

    .line 235
    :cond_27
    const-string v0, ""

    .line 236
    .local v0, "effectName":Ljava/lang/String;
    invoke-static {p1}, Lcom/samsung/musicplus/util/SoundAliveUtils;->getSquareEffectName(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 242
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mSoundAlive:Landroid/preference/Preference;

    invoke-virtual {v1, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_26
.end method

.method private updateSettingEntry()V
    .registers 1

    .prologue
    .line 220
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updateSoundAlive()V

    .line 221
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updateTabMenuSummary()V

    .line 222
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updatePlayListsMenuSummary()V

    .line 223
    return-void
.end method

.method private updateSoundAlive()V
    .registers 3

    .prologue
    .line 226
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.android.app.safx.ACTION_REQUEST_GENRE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 227
    .local v0, "i":Landroid/content/Intent;
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 228
    return-void
.end method

.method private updateTabMenuSummary()V
    .registers 9

    .prologue
    .line 371
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 372
    .local v3, "tabMenuString":Ljava/lang/StringBuilder;
    iget-object v5, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    const-string v6, "tab_menu_list"

    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTab()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 373
    .local v2, "tabMenu":Ljava/lang/String;
    new-instance v1, Ljava/util/StringTokenizer;

    const-string v5, "|"

    invoke-direct {v1, v2, v5}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    .local v1, "strToken":Ljava/util/StringTokenizer;
    :cond_18
    :goto_18
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_41

    .line 377
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextElement()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 378
    .local v4, "token":Ljava/lang/String;
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 380
    .local v0, "list":I
    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabName(I)I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_18

    .line 382
    const-string v5, ", "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_18

    .line 385
    .end local v0    # "list":I
    .end local v4    # "token":Ljava/lang/String;
    :cond_41
    iget-object v5, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mTabMenuSetting:Landroid/preference/Preference;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 386
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 8
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 78
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 80
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    .line 81
    iget-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/samsung/library/music/audio/SecAudioManager;->getInstance(Landroid/content/Context;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    .line 82
    iget-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    const-string v4, "music_player_pref"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    .line 84
    const v3, 0x7f070001

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->addPreferencesFromResource(I)V

    .line 85
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPrefScreen:Landroid/preference/PreferenceScreen;

    .line 87
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->initializeSettingMenu()V

    .line 89
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 90
    .local v1, "autoOff":Landroid/content/IntentFilter;
    const-string v3, "com.samsung.musicplus.intent.action.MUSIC_AUTO_OFF"

    invoke-virtual {v1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 91
    iget-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mAutoOffReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 93
    new-instance v0, Landroid/content/IntentFilter;

    const-string v3, "com.samsung.musicplus.action.AUDIO_PATH_CHANGED"

    invoke-direct {v0, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 94
    .local v0, "audioPath":Landroid/content/IntentFilter;
    iget-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mAudioPathChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 96
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.sec.android.app.SA_GENRE_INFO"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 97
    .local v2, "saEffectInfo":Landroid/content/IntentFilter;
    iget-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mSAEffectInfoReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 98
    return-void
.end method

.method public onDestroy()V
    .registers 3

    .prologue
    .line 213
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mAutoOffReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 214
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mAudioPathChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 215
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mSAEffectInfoReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 216
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onDestroy()V

    .line 217
    return-void
.end method

.method public onPause()V
    .registers 2

    .prologue
    .line 198
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPause:Z

    .line 199
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onPause()V

    .line 200
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPrefScreen:Landroid/preference/PreferenceScreen;

    invoke-virtual {v0}, Landroid/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 201
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .registers 6
    .param p1, "pref"    # Landroid/preference/Preference;
    .param p2, "newValue"    # Ljava/lang/Object;

    .prologue
    .line 157
    invoke-virtual {p1}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v0

    .line 159
    .local v0, "key":Ljava/lang/String;
    const-string v2, "music_auto_off"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 160
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->setAutoOff(Ljava/lang/Object;)Z

    move-result v1

    .line 161
    .local v1, "savePreValue":Z
    if-nez v1, :cond_14

    .line 162
    const/4 v2, 0x0

    .line 165
    .end local v1    # "savePreValue":Z
    :goto_13
    return v2

    :cond_14
    const/4 v2, 0x1

    goto :goto_13
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .registers 9
    .param p1, "preferenceScreen"    # Landroid/preference/PreferenceScreen;
    .param p2, "preference"    # Landroid/preference/Preference;

    .prologue
    const/4 v2, 0x1

    const/4 v5, 0x0

    .line 135
    invoke-virtual {p2}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v1

    .line 136
    .local v1, "key":Ljava/lang/String;
    new-instance v0, Landroid/content/Intent;

    iget-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    const-class v4, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;

    invoke-direct {v0, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 138
    .local v0, "i":Landroid/content/Intent;
    const-string v3, "tab_menu_list"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 139
    const-string v3, "TabMenuReorder"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 140
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->startActivity(Landroid/content/Intent;)V

    .line 152
    :goto_1f
    return v2

    .line 141
    :cond_20
    const-string v3, "playlist_menu_list"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 142
    const-string v3, "TabMenuReorder"

    invoke-virtual {v0, v3, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 143
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_1f

    .line 144
    :cond_31
    const-string v3, "sound_alive"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    .line 146
    new-instance v0, Landroid/content/Intent;

    .end local v0    # "i":Landroid/content/Intent;
    const-string v3, "android.media.action.DISPLAY_AUDIO_EFFECT_CONTROL_PANEL"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 147
    .restart local v0    # "i":Landroid/content/Intent;
    const-string v3, "android.media.extra.AUDIO_SESSION"

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getAudioSessionId()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 148
    invoke-virtual {p0, v0, v5}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_1f

    .line 150
    :cond_4d
    invoke-super {p0, p1, p2}, Landroid/preference/PreferenceFragment;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z

    move-result v2

    goto :goto_1f
.end method

.method public onResume()V
    .registers 2

    .prologue
    .line 205
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPause:Z

    .line 206
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onResume()V

    .line 207
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mPrefScreen:Landroid/preference/PreferenceScreen;

    invoke-virtual {v0}, Landroid/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 208
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->updateSettingEntry()V

    .line 209
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 6
    .param p1, "sp"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    .line 170
    const-string v1, "lyric"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 171
    const-string v1, "lyric"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 172
    .local v0, "lyric":Z
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mUiPreference:Landroid/content/SharedPreferences;

    const-string v2, "lyric"

    invoke-direct {p0, v1, v2, v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->savePreference(Landroid/content/SharedPreferences;Ljava/lang/String;Z)V

    .line 173
    if-eqz v0, :cond_1f

    .line 177
    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->mContext:Landroid/content/Context;

    const-string v2, "LYRC"

    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/logging/FeatureLogger;->insertLog(Landroid/content/Context;Ljava/lang/String;)V

    .line 180
    .end local v0    # "lyric":Z
    :cond_1f
    return-void
.end method
