.class public Lcom/samsung/musicplus/util/UiUtils;
.super Ljava/lang/Object;
.source "UiUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/util/UiUtils$Defs;
    }
.end annotation


# static fields
.field public static final ACTION_GO_TO_MUSIC_STORE:Ljava/lang/String; = "com.sec.everglades.music.launch"

.field public static final BLACK_THEME:I = 0x1

.field public static final DISABLE_EMOTICON_FLAG:Ljava/lang/String; = "disableEmoticonInput=true"

.field public static final DISABLE_PREDICTION_FLAG:Ljava/lang/String; = "inputType=PredictionOff"

.field public static final DISABLE_SYMBLE_FLAG:Ljava/lang/String; = "inputType=filename"

.field private static final EXTRA_FORWARD_LOCK:Ljava/lang/String; = "FORWARD_LOCK"

.field public static final EXTRA_URI:Ljava/lang/String; = "extra_uri"

.field private static final FAVORITE_LIST_NAME:Ljava/lang/String; = "FavoriteList#328795!432@1341"

.field private static final GOOGLE_TALK_BACK_PACKAGE:Ljava/lang/String; = "com.google.android.marvin.talkback"

.field public static final LOW_BATTERY_THRESHOLD:I = 0x1

.field public static final MAX_PROGRESS_VALUE:I = 0x3e8

.field private static final MEDIA_STORE_PATH:Ljava/lang/String;

.field public static final MINI_PLAYER_TAG:Ljava/lang/String; = "mini_player_tag"

.field public static final PACKAGE_NAME:Ljava/lang/String; = "com.sori.music"

.field public static final PREF_MUSIC_PLAYER_SETTING:Ljava/lang/String; = "music_player_setting"

.field private static final TAG:Ljava/lang/String; = "MusicUiUtils"

.field private static final UHQA_BIT_DEPTH:I = 0x18

.field private static final UHQA_SAMPLING_RATE:I = 0xac44

.field public static final UNDEFINED:I = -0x1

.field public static final WHITE_THEME:I

.field private static sFavoriteListId:J

.field private static sFavoriteListToken:Ljava/lang/Object;

.field private static sFormatBuilder:Ljava/lang/StringBuilder;

.field private static sFormatter:Ljava/util/Formatter;

.field private static sIsWhiteTheme:Z

.field private static sScreenDensity:I

.field private static final sStringColonSplitter:Landroid/text/TextUtils$SimpleStringSplitter;

.field private static final sTimeArgs:[Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 249
    sget-object v0, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/UiUtils;->MEDIA_STORE_PATH:Ljava/lang/String;

    .line 347
    const/4 v0, 0x0

    sput v0, Lcom/samsung/musicplus/util/UiUtils;->sScreenDensity:I

    .line 552
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/util/UiUtils;->sFormatBuilder:Ljava/lang/StringBuilder;

    .line 554
    new-instance v0, Ljava/util/Formatter;

    sget-object v1, Lcom/samsung/musicplus/util/UiUtils;->sFormatBuilder:Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;Ljava/util/Locale;)V

    sput-object v0, Lcom/samsung/musicplus/util/UiUtils;->sFormatter:Ljava/util/Formatter;

    .line 556
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Lcom/samsung/musicplus/util/UiUtils;->sTimeArgs:[Ljava/lang/Object;

    .line 613
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/samsung/musicplus/util/UiUtils;->sFavoriteListId:J

    .line 615
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/util/UiUtils;->sFavoriteListToken:Ljava/lang/Object;

    .line 1266
    new-instance v0, Landroid/text/TextUtils$SimpleStringSplitter;

    const/16 v1, 0x3a

    invoke-direct {v0, v1}, Landroid/text/TextUtils$SimpleStringSplitter;-><init>(C)V

    sput-object v0, Lcom/samsung/musicplus/util/UiUtils;->sStringColonSplitter:Landroid/text/TextUtils$SimpleStringSplitter;

    .line 1343
    const-string v0, "ro.build.scafe.cream"

    invoke-static {v0}, Lcom/sori/shim/S;->SystemProperties_get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "white"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/musicplus/util/UiUtils;->sIsWhiteTheme:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    return-void
.end method

.method public static checkFavorites(Landroid/content/Context;[J)[J
    .registers 16
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "itemIds"    # [J

    .prologue
    .line 820
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 821
    .local v9, "ids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    array-length v10, p1

    .line 822
    .local v10, "length":I
    const/4 v7, 0x0

    .line 826
    .local v7, "favoriteSelectionIds":[J
    new-instance v12, Landroid/content/ContentValues;

    const/4 v0, 0x1

    invoke-direct {v12, v0}, Landroid/content/ContentValues;-><init>(I)V

    .line 827
    .local v12, "value":Landroid/content/ContentValues;
    const-string v0, "is_favorite"

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v12, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 828
    const-string v13, "_id in (select audio_id from audio_playlists_map where playlist_id = ?)"

    .line 830
    .local v13, "where":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI_WITHOUT_NOTIFY:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavorietListId(Landroid/content/Context;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v12, v13, v2}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 836
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_31
    if-ge v8, v10, :cond_40

    .line 837
    aget-wide v0, p1, v8

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 836
    add-int/lit8 v8, v8, 0x1

    goto :goto_31

    .line 840
    :cond_40
    const-string v0, "_id"

    invoke-static {v9, v0}, Lcom/samsung/musicplus/util/UiUtils;->formatSelectionForIds(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 841
    .local v11, "selection":Ljava/lang/String;
    const/4 v6, 0x0

    .line 843
    .local v6, "c":Landroid/database/Cursor;
    :try_start_47
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "is_favorite = 0 AND "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 846
    if-eqz v6, :cond_90

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_90

    .line 847
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v0

    new-array v7, v0, [J

    .line 848
    const/4 v8, 0x0

    :goto_7d
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-ge v8, v0, :cond_90

    .line 849
    invoke-interface {v6, v8}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 850
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    aput-wide v0, v7, v8
    :try_end_8d
    .catchall {:try_start_47 .. :try_end_8d} :catchall_ac

    .line 848
    add-int/lit8 v8, v8, 0x1

    goto :goto_7d

    .line 854
    :cond_90
    if-eqz v6, :cond_95

    .line 855
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 860
    :cond_95
    const-string v0, "is_favorite"

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v12, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 862
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI_WITHOUT_NOTIFY:Landroid/net/Uri;

    const-string v2, "is_favorite = 1"

    const/4 v3, 0x0

    invoke-static {v0, v1, v12, v2, v3}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 866
    return-object v7

    .line 854
    :catchall_ac
    move-exception v0

    if-eqz v6, :cond_b2

    .line 855
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_b2
    throw v0
.end method

.method public static convertAudioIdsToSelection(Ljava/lang/String;[J)Ljava/lang/String;
    .registers 9
    .param p0, "column"    # Ljava/lang/String;
    .param p1, "ids"    # [J

    .prologue
    .line 1094
    if-nez p1, :cond_4

    .line 1095
    const/4 v3, 0x0

    .line 1109
    :goto_3
    return-object v3

    .line 1098
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " IN ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1099
    .local v0, "audioIds":Ljava/lang/StringBuilder;
    array-length v2, p1

    .line 1101
    .local v2, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1e
    if-ge v1, v2, :cond_53

    .line 1102
    if-eqz v1, :cond_27

    .line 1103
    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1105
    :cond_27
    aget-wide v3, p1, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1106
    const-string v3, "Music QueryKeyWord"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "audio_id ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-wide v5, p1, v1

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1101
    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    .line 1108
    :cond_53
    const/16 v3, 0x29

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1109
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3
.end method

.method public static convertToStoragePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Ljava/lang/String;

    .prologue
    .line 909
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    .line 910
    .local v1, "mnt":Ljava/lang/String;
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 911
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 918
    :goto_16
    const-string v3, "TAG"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getFilePathFromUri() uri path : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 919
    return-object p1

    .line 913
    :cond_2f
    const-string v3, "storage"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    .line 915
    .local v0, "manager":Landroid/os/storage/StorageManager;
    invoke-static {v0}, Lcom/samsung/library/music/storage/StorageManagerCompat;->getVolumePaths(Landroid/os/storage/StorageManager;)[Ljava/lang/String;

    move-result-object v2

    .line 916
    .local v2, "volumes":[Ljava/lang/String;
    const/4 v3, 0x1

    aget-object v3, v2, v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_16
.end method

.method public static formatSelectionForIds(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p1, "condition"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 765
    .local p0, "ids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-eqz p0, :cond_46

    .line 766
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " in ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 767
    .local v0, "builder":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .line 768
    .local v3, "index":I
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 769
    .local v2, "id":I
    if-eqz v3, :cond_36

    .line 770
    const-string v4, " ,"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 772
    :cond_36
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 773
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    .line 775
    .end local v2    # "id":I
    :cond_3c
    const-string v4, ")"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 776
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 778
    .end local v0    # "builder":Ljava/lang/StringBuilder;
    .end local v1    # "i$":Ljava/util/Iterator;
    .end local v3    # "index":I
    :goto_45
    return-object v4

    :cond_46
    const/4 v4, 0x0

    goto :goto_45
.end method

.method public static getAudioFilePath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    const/4 v8, 0x1

    .line 930
    const/4 v7, 0x0

    .line 931
    .local v7, "path":Ljava/lang/String;
    const/4 v6, 0x0

    .line 933
    .local v6, "c":Landroid/database/Cursor;
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v3, "_data"

    aput-object v3, v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 936
    if-eqz v6, :cond_2c

    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-ne v0, v8, :cond_2c

    .line 937
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    .line 938
    const-string v0, "_data"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_32

    move-result-object v7

    .line 941
    :cond_2c
    if-eqz v6, :cond_31

    .line 942
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 945
    :cond_31
    return-object v7

    .line 941
    :catchall_32
    move-exception v0

    if-eqz v6, :cond_38

    .line 942
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_38
    throw v0
.end method

.method public static getBitDepth(Landroid/content/Context;I)Ljava/lang/String;
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "bitDepth"    # I

    .prologue
    .line 1042
    if-lez p1, :cond_18

    .line 1043
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00dd

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1045
    :goto_17
    return-object v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method public static getDurationTalkback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "time"    # Ljava/lang/String;

    .prologue
    const v8, 0x7f0e0099

    const v7, 0x7f0e0098

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 1234
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1235
    .local v1, "sb":Ljava/lang/StringBuilder;
    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1236
    .local v0, "list":[Ljava/lang/String;
    array-length v2, v0

    packed-switch v2, :pswitch_data_9c

    .line 1257
    :goto_17
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1238
    :pswitch_1c
    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    aget-object v4, v0, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1240
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1241
    invoke-virtual {p0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    aget-object v4, v0, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_17

    .line 1245
    :pswitch_4c
    const v2, 0x7f0e0097

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    aget-object v4, v0, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1247
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1248
    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    aget-object v4, v0, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1250
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1251
    invoke-virtual {p0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    const/4 v4, 0x2

    aget-object v4, v0, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_17

    .line 1236
    nop

    :pswitch_data_9c
    .packed-switch 0x2
        :pswitch_1c
        :pswitch_4c
    .end packed-switch
.end method

.method public static getEqString(Landroid/content/Context;)Ljava/lang/String;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 334
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 335
    const-string v0, "Equalizer"

    .line 337
    :goto_e
    return-object v0

    :cond_f
    const v0, 0x7f0e004f

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_e
.end method

.method public static getFavorietListId(Landroid/content/Context;)J
    .registers 7
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const-wide/16 v4, 0x0

    .line 638
    sget-wide v0, Lcom/samsung/musicplus/util/UiUtils;->sFavoriteListId:J

    cmp-long v0, v0, v4

    if-gez v0, :cond_1b

    .line 639
    sget-object v1, Lcom/samsung/musicplus/util/UiUtils;->sFavoriteListToken:Ljava/lang/Object;

    monitor-enter v1

    .line 640
    :try_start_b
    sget-wide v2, Lcom/samsung/musicplus/util/UiUtils;->sFavoriteListId:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_1a

    .line 641
    if-nez p0, :cond_1e

    .line 642
    const-string v0, "MusicUiUtils"

    const-string v2, "try to getFavorietListId but id is minus value and context is null. Please check your logic"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    :cond_1a
    :goto_1a
    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_25

    .line 650
    :cond_1b
    sget-wide v0, Lcom/samsung/musicplus/util/UiUtils;->sFavoriteListId:J

    return-wide v0

    .line 645
    :cond_1e
    :try_start_1e
    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavoriteListIdInternal(Landroid/content/Context;)J

    move-result-wide v2

    sput-wide v2, Lcom/samsung/musicplus/util/UiUtils;->sFavoriteListId:J

    goto :goto_1a

    .line 648
    :catchall_25
    move-exception v0

    monitor-exit v1
    :try_end_27
    .catchall {:try_start_1e .. :try_end_27} :catchall_25

    throw v0
.end method

.method private static getFavoriteListIdByData(Landroid/content/Context;)J
    .registers 8
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 717
    const/4 v6, 0x0

    .line 721
    .local v6, "c":Landroid/database/Cursor;
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 722
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_INCLUDING_NESTED_LIST:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "_data LIKE '%FavoriteList#328795!432@1341'"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 727
    if-eqz v6, :cond_2a

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 728
    const/4 v1, 0x0

    invoke-interface {v6, v1}, Landroid/database/Cursor;->getLong(I)J
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_32

    move-result-wide v1

    .line 731
    if-eqz v6, :cond_29

    .line 732
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 735
    :cond_29
    :goto_29
    return-wide v1

    .line 731
    :cond_2a
    if-eqz v6, :cond_2f

    .line 732
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 735
    :cond_2f
    const-wide/16 v1, -0x1

    goto :goto_29

    .line 731
    .end local v0    # "cr":Landroid/content/ContentResolver;
    :catchall_32
    move-exception v1

    if-eqz v6, :cond_38

    .line 732
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_38
    throw v1
.end method

.method private static getFavoriteListIdByName(Landroid/content/Context;)J
    .registers 9
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 676
    const/4 v6, 0x0

    .line 678
    .local v6, "c":Landroid/database/Cursor;
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 679
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_INCLUDING_NESTED_LIST:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "name= ?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v7, "FavoriteList#328795!432@1341"

    aput-object v7, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 685
    if-eqz v6, :cond_31

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 686
    const/4 v1, 0x0

    invoke-interface {v6, v1}, Landroid/database/Cursor;->getLong(I)J
    :try_end_2a
    .catchall {:try_start_1 .. :try_end_2a} :catchall_39

    move-result-wide v1

    .line 689
    if-eqz v6, :cond_30

    .line 690
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 693
    :cond_30
    :goto_30
    return-wide v1

    .line 689
    :cond_31
    if-eqz v6, :cond_36

    .line 690
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 693
    :cond_36
    const-wide/16 v1, -0x1

    goto :goto_30

    .line 689
    .end local v0    # "cr":Landroid/content/ContentResolver;
    :catchall_39
    move-exception v1

    if-eqz v6, :cond_3f

    .line 690
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_3f
    throw v1
.end method

.method private static getFavoriteListIdInternal(Landroid/content/Context;)J
    .registers 8
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const-wide/16 v5, -0x1

    .line 654
    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavoriteListIdByName(Landroid/content/Context;)J

    move-result-wide v0

    .line 656
    .local v0, "id":J
    cmp-long v2, v0, v5

    if-nez v2, :cond_2d

    .line 657
    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavoriteListIdByData(Landroid/content/Context;)J

    move-result-wide v0

    .line 658
    const-string v2, "MusicUiUtils"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getFavorietListIdByData : Fail to search by favorite name so research it by data : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    cmp-long v2, v0, v5

    if-eqz v2, :cond_2d

    .line 663
    invoke-static {p0, v0, v1}, Lcom/samsung/musicplus/util/UiUtils;->updateFavoriteName(Landroid/content/Context;J)V

    .line 666
    :cond_2d
    cmp-long v2, v0, v5

    if-nez v2, :cond_3c

    .line 667
    const-string v2, "MusicUiUtils"

    const-string v3, "getFavoriteListIdInternal : but there are no FavoriteList. So make it."

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->makeFavoriteList(Landroid/content/Context;)J

    move-result-wide v0

    .line 671
    :cond_3c
    const-string v2, "MusicUiUtils"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getFavoriteListId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 672
    return-wide v0
.end method

.method private static getFileSize(Ljava/lang/String;)J
    .registers 5
    .param p0, "filePath"    # Ljava/lang/String;

    .prologue
    .line 312
    const-wide/16 v1, 0x0

    .line 313
    .local v1, "size":J
    if-eqz p0, :cond_13

    .line 314
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 315
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_13

    .line 316
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 319
    .end local v0    # "file":Ljava/io/File;
    :cond_13
    return-wide v1
.end method

.method public static getGoToMusicStoreIntent()Landroid/content/Intent;
    .registers 3

    .prologue
    const/16 v2, 0xa

    .line 1011
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.everglades.music.launch"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1012
    .local v0, "i":Landroid/content/Intent;
    const/high16 v1, 0x14010000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1014
    const-string v1, "launch_page"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1015
    const-string v1, "lauch_from_detail_page"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1016
    return-object v0
.end method

.method public static getMediaProviderUri(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    const/4 v8, 0x0

    .line 225
    if-eqz p1, :cond_f

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "content://com.sori.music.library/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    :cond_f
    move-object v0, v8

    .line 246
    :cond_10
    :goto_10
    return-object v0

    .line 230
    :cond_11
    const/4 v7, 0x0

    .line 231
    .local v7, "srcId":Ljava/lang/String;
    const/4 v6, 0x0

    .line 233
    .local v6, "c":Landroid/database/Cursor;
    :try_start_13
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v3, "source_id"

    aput-object v3, v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 236
    if-eqz v6, :cond_48

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 237
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 238
    sget-object v0, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {v7}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;
    :try_end_41
    .catchall {:try_start_13 .. :try_end_41} :catchall_4f

    move-result-object v0

    .line 242
    if-eqz v6, :cond_10

    .line 243
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_10

    .line 242
    :cond_48
    if-eqz v6, :cond_4d

    .line 243
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_4d
    move-object v0, v8

    .line 246
    goto :goto_10

    .line 242
    :catchall_4f
    move-exception v0

    if-eqz v6, :cond_55

    .line 243
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_55
    throw v0
.end method

.method public static getMoodValue(Landroid/content/Context;J)I
    .registers 13
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "audioId"    # J

    .prologue
    const/4 v9, -0x1

    .line 1208
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_9

    move v0, v9

    .line 1230
    :cond_8
    :goto_8
    return v0

    .line 1212
    :cond_9
    const-string v8, "source_id"

    .line 1214
    .local v8, "idColumn":Ljava/lang/String;
    const/4 v7, 0x0

    .line 1216
    .local v7, "c":Landroid/database/Cursor;
    :try_start_c
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "mood_cell"

    aput-object v4, v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "=?"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v7

    .line 1222
    if-eqz v7, :cond_50

    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_50

    .line 1223
    const/4 v0, 0x0

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_49
    .catchall {:try_start_c .. :try_end_49} :catchall_57

    move-result v0

    .line 1226
    if-eqz v7, :cond_8

    .line 1227
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    goto :goto_8

    .line 1226
    :cond_50
    if-eqz v7, :cond_55

    .line 1227
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    :cond_55
    move v0, v9

    .line 1230
    goto :goto_8

    .line 1226
    :catchall_57
    move-exception v0

    if-eqz v7, :cond_5d

    .line 1227
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    :cond_5d
    throw v0
.end method

.method public static getMusicProviderAudioId(Landroid/content/Context;Landroid/net/Uri;)J
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 266
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v7

    .line 267
    .local v7, "id":Ljava/lang/String;
    const/4 v6, 0x0

    .line 269
    .local v6, "c":Landroid/database/Cursor;
    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "source_id= ?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v7, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 275
    if-eqz v6, :cond_33

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 276
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getLong(I)J
    :try_end_2c
    .catchall {:try_start_5 .. :try_end_2c} :catchall_3b

    move-result-wide v0

    .line 279
    if-eqz v6, :cond_32

    .line 280
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 283
    :cond_32
    :goto_32
    return-wide v0

    .line 279
    :cond_33
    if-eqz v6, :cond_38

    .line 280
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 283
    :cond_38
    const-wide/16 v0, -0x1

    goto :goto_32

    .line 279
    :catchall_3b
    move-exception v0

    if-eqz v6, :cond_41

    .line 280
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_41
    throw v0
.end method

.method public static getMusicProviderAudioIds(Landroid/content/Context;[J)[J
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "mediaIds"    # [J

    .prologue
    .line 294
    const/4 v7, 0x0

    .line 295
    .local v7, "list":[J
    const/4 v6, 0x0

    .line 297
    .local v6, "c":Landroid/database/Cursor;
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "source_id"

    invoke-static {v3, p1}, Lcom/samsung/musicplus/util/UiUtils;->convertAudioIdsToSelection(Ljava/lang/String;[J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 302
    invoke-static {v6}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J
    :try_end_1f
    .catchall {:try_start_2 .. :try_end_1f} :catchall_26

    move-result-object v7

    .line 304
    if-eqz v6, :cond_25

    .line 305
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 308
    :cond_25
    return-object v7

    .line 304
    :catchall_26
    move-exception v0

    if-eqz v6, :cond_2c

    .line 305
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_2c
    throw v0
.end method

.method public static getPlaylistName(Landroid/content/Context;I)Ljava/lang/String;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pid"    # I

    .prologue
    .line 971
    sget-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "name"

    invoke-static {p0, v0, v1}, Lcom/samsung/musicplus/util/UiUtils;->getTitle(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getPrefixForIndian(Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "paint"    # Landroid/text/TextPaint;
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "prefix"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 879
    if-eqz p0, :cond_7

    if-eqz p2, :cond_7

    if-nez p1, :cond_8

    .line 888
    :cond_7
    :goto_7
    return-object v1

    .line 882
    :cond_8
    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-static {p0, p1, v2}, Lcom/samsung/library/music/text/TextUtilsCompat;->getPrefixCharForIndian(Landroid/text/TextPaint;Ljava/lang/String;[C)[C

    move-result-object v0

    .line 885
    .local v0, "prefixForIndian":[C
    if-eqz v0, :cond_7

    .line 888
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    goto :goto_7
.end method

.method public static getSameMoodSongIds(Landroid/content/Context;I)[J
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "mood"    # I

    .prologue
    .line 1119
    const/4 v6, 0x0

    .line 1121
    .local v6, "c":Landroid/database/Cursor;
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "source_id AS _id"

    aput-object v4, v2, v3

    const-string v3, "mood_cell=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 1128
    invoke-static {v6}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_2a

    move-result-object v0

    .line 1130
    if-eqz v6, :cond_29

    .line 1131
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_29
    return-object v0

    .line 1130
    :catchall_2a
    move-exception v0

    if-eqz v6, :cond_30

    .line 1131
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_30
    throw v0
.end method

.method public static getSamplingRate(Landroid/content/Context;I)Ljava/lang/String;
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "samplingRate"    # I

    .prologue
    .line 1035
    if-lez p1, :cond_1a

    .line 1036
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00de

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    div-int/lit16 v4, p1, 0x3e8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1038
    :goto_19
    return-object v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method public static getScreenDensity(Landroid/content/Context;)I
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 350
    sget v2, Lcom/samsung/musicplus/util/UiUtils;->sScreenDensity:I

    if-lez v2, :cond_7

    .line 353
    sget v2, Lcom/samsung/musicplus/util/UiUtils;->sScreenDensity:I

    .line 359
    :goto_6
    return v2

    .line 355
    :cond_7
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 356
    .local v0, "metrics":Landroid/util/DisplayMetrics;
    const-string v2, "window"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 357
    .local v1, "wm":Landroid/view/WindowManager;
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 358
    iget v2, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    sput v2, Lcom/samsung/musicplus/util/UiUtils;->sScreenDensity:I

    .line 359
    sget v2, Lcom/samsung/musicplus/util/UiUtils;->sScreenDensity:I

    goto :goto_6
.end method

.method public static getTheme()I
    .registers 1

    .prologue
    .line 1350
    invoke-static {}, Lcom/samsung/musicplus/util/UiUtils;->isWhiteTheme()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x1

    goto :goto_7
.end method

.method private static getTitle(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .registers 13
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "column"    # Ljava/lang/String;

    .prologue
    const/4 v9, 0x1

    .line 977
    if-nez p1, :cond_6

    .line 978
    const-string v8, ""

    .line 1000
    :cond_5
    :goto_5
    return-object v8

    .line 981
    :cond_6
    const-string v8, ""

    .line 982
    .local v8, "title":Ljava/lang/String;
    const/4 v6, 0x0

    .line 983
    .local v6, "c":Landroid/database/Cursor;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 985
    .local v0, "resolver":Landroid/content/ContentResolver;
    const/4 v1, 0x1

    :try_start_e
    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p2, v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 988
    if-eqz v6, :cond_2b

    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-ne v1, v9, :cond_2b

    .line 989
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    .line 990
    const/4 v1, 0x0

    invoke-interface {v6, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_2a
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_e .. :try_end_2a} :catch_31
    .catchall {:try_start_e .. :try_end_2a} :catchall_3b

    move-result-object v8

    .line 995
    :cond_2b
    if-eqz v6, :cond_5

    .line 996
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_5

    .line 992
    :catch_31
    move-exception v7

    .line 993
    .local v7, "e":Ljava/lang/UnsupportedOperationException;
    :try_start_32
    invoke-virtual {v7}, Ljava/lang/UnsupportedOperationException;->printStackTrace()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_3b

    .line 995
    if-eqz v6, :cond_5

    .line 996
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_5

    .line 995
    .end local v7    # "e":Ljava/lang/UnsupportedOperationException;
    :catchall_3b
    move-exception v1

    if-eqz v6, :cond_41

    .line 996
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_41
    throw v1
.end method

.method public static getTitle(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uriString"    # Ljava/lang/String;

    .prologue
    .line 956
    if-nez p1, :cond_4

    .line 957
    const/4 v1, 0x0

    .line 960
    :goto_3
    return-object v1

    .line 959
    :cond_4
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 960
    .local v0, "uri":Landroid/net/Uri;
    const-string v1, "title"

    invoke-static {p0, v0, v1}, Lcom/samsung/musicplus/util/UiUtils;->getTitle(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3
.end method

.method public static isAllSoundOff(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 341
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "all_sound_off"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_f

    .line 344
    :goto_e
    return v0

    :cond_f
    move v0, v1

    goto :goto_e
.end method

.method public static isBluetoothDeviceConnected(Landroid/bluetooth/BluetoothA2dp;)Z
    .registers 3
    .param p0, "btA2dp"    # Landroid/bluetooth/BluetoothA2dp;

    .prologue
    .line 373
    if-eqz p0, :cond_10

    .line 374
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothA2dp;->getConnectedDevices()Ljava/util/List;

    move-result-object v0

    .line 375
    .local v0, "deviceList":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    if-eqz v0, :cond_10

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_10

    .line 376
    const/4 v1, 0x1

    .line 379
    .end local v0    # "deviceList":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    :goto_f
    return v1

    :cond_10
    const/4 v1, 0x0

    goto :goto_f
.end method

.method public static isEasyMode(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 465
    sget-boolean v2, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_1:Z

    if-eqz v2, :cond_21

    .line 468
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "easy_mode_switch"

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_1f

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "easy_mode_music"

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_1f

    .line 471
    :goto_1e
    return v0

    :cond_1f
    move v0, v1

    .line 468
    goto :goto_1e

    :cond_21
    move v0, v1

    .line 471
    goto :goto_1e
.end method

.method public static isFavorite(Landroid/content/Context;J)Z
    .registers 14
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "audioId"    # J

    .prologue
    const/4 v8, 0x1

    const/4 v9, 0x0

    .line 782
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_12

    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavorietListId(Landroid/content/Context;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_14

    :cond_12
    move v7, v9

    .line 804
    :cond_13
    :goto_13
    return v7

    .line 786
    :cond_14
    const/4 v6, 0x0

    .line 787
    .local v6, "c":Landroid/database/Cursor;
    const/4 v7, 0x0

    .line 789
    .local v7, "isFavorite":Z
    :try_start_16
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavorietListId(Landroid/content/Context;)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "audio_id=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 796
    if-eqz v6, :cond_44

    .line 797
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I
    :try_end_40
    .catchall {:try_start_16 .. :try_end_40} :catchall_4c

    move-result v0

    if-ne v0, v8, :cond_4a

    move v7, v8

    .line 800
    :cond_44
    :goto_44
    if-eqz v6, :cond_13

    .line 801
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_13

    :cond_4a
    move v7, v9

    .line 797
    goto :goto_44

    .line 800
    :catchall_4c
    move-exception v0

    if-eqz v6, :cond_52

    .line 801
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_52
    throw v0
.end method

.method public static isFavoritePlaylist(Ljava/lang/String;)Z
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 620
    const-string v0, "FavoriteList#328795!432@1341"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 621
    const/4 v0, 0x1

    .line 623
    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public static isKnoxModeOn()Z
    .registers 2

    .prologue
    .line 480
    invoke-static {}, Lcom/sori/shim/S;->UserHandle_myUserId()I

    move-result v0

    const/16 v1, 0x64

    if-lt v0, v1, :cond_a

    .line 481
    const/4 v0, 0x1

    .line 483
    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public static isLocalContents(Ljava/lang/String;)Z
    .registers 7
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 412
    if-eqz p0, :cond_1d

    .line 413
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 415
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 417
    .local v2, "storage":Ljava/lang/String;
    const-string v5, "/"

    invoke-virtual {v2, v5, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 418
    .local v1, "prefix":Ljava/lang/String;
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1d

    .line 422
    .end local v0    # "file":Ljava/io/File;
    .end local v1    # "prefix":Ljava/lang/String;
    .end local v2    # "storage":Ljava/lang/String;
    :goto_1c
    return v3

    :cond_1d
    move v3, v4

    goto :goto_1c
.end method

.method public static isLockScreenOn(Landroid/content/Context;)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 383
    const-string v1, "keyguard"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 384
    .local v0, "km":Landroid/app/KeyguardManager;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 385
    const/4 v1, 0x1

    .line 387
    :goto_11
    return v1

    :cond_12
    const/4 v1, 0x0

    goto :goto_11
.end method

.method public static isMusicUiTop(Landroid/content/Context;)Z
    .registers 10
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 519
    const/4 v3, 0x0

    .line 521
    .local v3, "isTop":Z
    const-string v8, "keyguard"

    invoke-virtual {p0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/KeyguardManager;

    .line 522
    .local v4, "km":Landroid/app/KeyguardManager;
    invoke-virtual {v4}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result v8

    if-eqz v8, :cond_11

    .line 523
    const/4 v3, 0x0

    .line 543
    :cond_10
    :goto_10
    return v3

    .line 525
    :cond_11
    const-string v8, "activity"

    invoke-virtual {p0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 527
    .local v1, "am":Landroid/app/ActivityManager;
    const/4 v8, 0x1

    invoke-virtual {v1, v8}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v6

    .line 528
    .local v6, "rt":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;"
    const/4 v7, 0x0

    .line 530
    .local v7, "topTask":Landroid/app/ActivityManager$RunningTaskInfo;
    if-eqz v6, :cond_2a

    .line 531
    const/4 v8, 0x0

    :try_start_22
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v0, v8

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    move-object v7, v0
    :try_end_2a
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_22 .. :try_end_2a} :catch_42

    .line 536
    :cond_2a
    :goto_2a
    if-eqz v7, :cond_10

    iget-object v8, v7, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz v8, :cond_10

    .line 537
    iget-object v8, v7, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v8}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 538
    .local v5, "packageName":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_10

    .line 539
    const/4 v3, 0x1

    goto :goto_10

    .line 533
    .end local v5    # "packageName":Ljava/lang/String;
    :catch_42
    move-exception v2

    .line 534
    .local v2, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v2}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    goto :goto_2a
.end method

.method public static isPossibleSetAsRingtone(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "filePath"    # Ljava/lang/String;

    .prologue
    .line 207
    const/4 v2, 0x1

    .line 208
    .local v2, "possible":Z
    sget v3, Lcom/samsung/library/music/MusicFeatures;->MUSIC_RINGTONE_SIZE_LIMIT:I

    if-lez v3, :cond_17

    .line 209
    invoke-static {p1}, Lcom/samsung/musicplus/util/UiUtils;->getFileSize(Ljava/lang/String;)J

    move-result-wide v0

    .line 210
    .local v0, "fileSize":J
    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-lez v3, :cond_16

    sget v3, Lcom/samsung/library/music/MusicFeatures;->MUSIC_RINGTONE_SIZE_LIMIT:I

    int-to-long v3, v3

    cmp-long v3, v0, v3

    if-lez v3, :cond_17

    .line 211
    :cond_16
    const/4 v2, 0x0

    .line 214
    .end local v0    # "fileSize":J
    :cond_17
    return v2
.end method

.method public static isScreenOn(Landroid/content/Context;)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 451
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 452
    .local v0, "pm":Landroid/os/PowerManager;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 453
    const/4 v1, 0x1

    .line 455
    :goto_11
    return v1

    :cond_12
    const/4 v1, 0x0

    goto :goto_11
.end method

.method public static isSingleArtistAlbum(Landroid/database/Cursor;)Z
    .registers 7
    .param p0, "c"    # Landroid/database/Cursor;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    const/4 v5, 0x2

    const/4 v3, 0x0

    .line 1065
    const/4 v1, 0x0

    .line 1066
    .local v1, "count":I
    if-eqz p0, :cond_b

    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_c

    .line 1084
    :cond_b
    :goto_b
    return v3

    .line 1070
    :cond_c
    const/4 v2, 0x0

    .line 1071
    .local v2, "tempArtist":Ljava/lang/String;
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_30

    .line 1073
    :cond_13
    const-string v4, "artist"

    invoke-interface {p0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1074
    .local v0, "artist":Ljava/lang/String;
    if-eqz v0, :cond_28

    .line 1075
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_28

    .line 1076
    move-object v2, v0

    .line 1077
    add-int/lit8 v1, v1, 0x1

    .line 1081
    :cond_28
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_30

    if-lt v1, v5, :cond_13

    .line 1083
    .end local v0    # "artist":Ljava/lang/String;
    :cond_30
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1084
    if-ge v1, v5, :cond_b

    const/4 v3, 0x1

    goto :goto_b
.end method

.method public static isSupportInitialMotionDialog(Landroid/content/Context;)Z
    .registers 9
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v7, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 496
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const-string v5, "com.samsung.helphub"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 497
    .local v1, "info":Landroid/content/pm/PackageInfo;
    iget v4, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    if-ge v4, v7, :cond_13

    .line 505
    .end local v1    # "info":Landroid/content/pm/PackageInfo;
    :cond_12
    :goto_12
    return v2

    .line 499
    .restart local v1    # "info":Landroid/content/pm/PackageInfo;
    :cond_13
    iget v4, v1, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_15
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_15} :catch_19

    if-ne v4, v7, :cond_12

    move v2, v3

    .line 500
    goto :goto_12

    .line 502
    .end local v1    # "info":Landroid/content/pm/PackageInfo;
    :catch_19
    move-exception v0

    .line 503
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    goto :goto_12
.end method

.method public static isSupportUhqa()Z
    .registers 1

    .prologue
    .line 1055
    sget-boolean v0, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_1:Z

    if-eqz v0, :cond_7

    .line 1056
    sget-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_SUPPORT_UHQA:Z

    .line 1058
    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x1

    goto :goto_6
.end method

.method public static isTalkBackEnabled(Landroid/content/Context;)Z
    .registers 9
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v5, 0x0

    .line 1275
    if-nez p0, :cond_4

    .line 1293
    :cond_3
    :goto_3
    return v5

    .line 1278
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string v7, "enabled_accessibility_services"

    invoke-static {v6, v7}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1280
    .local v3, "talkBack":Ljava/lang/String;
    if-eqz v3, :cond_3

    .line 1283
    sget-object v4, Lcom/samsung/musicplus/util/UiUtils;->sStringColonSplitter:Landroid/text/TextUtils$SimpleStringSplitter;

    .line 1284
    .local v4, "token":Landroid/text/TextUtils$SimpleStringSplitter;
    invoke-virtual {v4, v3}, Landroid/text/TextUtils$SimpleStringSplitter;->setString(Ljava/lang/String;)V

    .line 1285
    invoke-virtual {v4}, Landroid/text/TextUtils$SimpleStringSplitter;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1286
    .local v2, "name":Ljava/lang/String;
    invoke-static {v2}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 1287
    .local v0, "accessService":Landroid/content/ComponentName;
    if-eqz v0, :cond_19

    .line 1288
    const-string v6, "com.google.android.marvin.talkback"

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_19

    .line 1289
    const/4 v5, 0x1

    goto :goto_3
.end method

.method public static isUhqa(II)Z
    .registers 3
    .param p0, "samplingRate"    # I
    .param p1, "bitDepth"    # I

    .prologue
    .line 1028
    const v0, 0xac44

    if-lt p0, v0, :cond_b

    const/16 v0, 0x18

    if-lt p1, v0, :cond_b

    .line 1029
    const/4 v0, 0x1

    .line 1031
    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method public static isWhiteTheme()Z
    .registers 1

    .prologue
    .line 1346
    sget-boolean v0, Lcom/samsung/musicplus/util/UiUtils;->sIsWhiteTheme:Z

    return v0
.end method

.method public static isWifiConnected(Landroid/content/Context;)Z
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 397
    const-string v2, "connectivity"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 399
    .local v0, "cm":Landroid/net/ConnectivityManager;
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v1

    .line 400
    .local v1, "wifi":Landroid/net/NetworkInfo;
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    return v2
.end method

.method public static launchPlayerActivity(Landroid/app/Activity;)V
    .registers 4
    .param p0, "a"    # Landroid/app/Activity;

    .prologue
    .line 1142
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1147
    .local v0, "i":Landroid/content/Intent;
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1148
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 1149
    const v1, 0x7f05000f

    const v2, 0x7f050010

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 1150
    return-void
.end method

.method public static makeAlbumsSongsLabel(Landroid/content/Context;IIZ)Ljava/lang/String;
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "numalbums"    # I
    .param p2, "numsongs"    # I
    .param p3, "isUnknown"    # Z

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 591
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 592
    .local v2, "songs_albums":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 593
    .local v1, "r":Landroid/content/res/Resources;
    if-nez p3, :cond_34

    .line 594
    const v3, 0x7f0f000a

    invoke-virtual {v1, v3, p1}, Landroid/content/res/Resources;->getQuantityText(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 595
    .local v0, "f":Ljava/lang/String;
    sget-object v3, Lcom/samsung/musicplus/util/UiUtils;->sFormatBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 596
    sget-object v3, Lcom/samsung/musicplus/util/UiUtils;->sFormatter:Ljava/util/Formatter;

    new-array v4, v7, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-virtual {v3, v0, v4}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    .line 597
    sget-object v3, Lcom/samsung/musicplus/util/UiUtils;->sFormatBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 598
    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 600
    .end local v0    # "f":Ljava/lang/String;
    :cond_34
    const v3, 0x7f0f0008

    invoke-virtual {v1, v3, p2}, Landroid/content/res/Resources;->getQuantityText(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 601
    .restart local v0    # "f":Ljava/lang/String;
    sget-object v3, Lcom/samsung/musicplus/util/UiUtils;->sFormatBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 602
    sget-object v3, Lcom/samsung/musicplus/util/UiUtils;->sFormatter:Ljava/util/Formatter;

    new-array v4, v7, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-virtual {v3, v0, v4}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    .line 603
    sget-object v3, Lcom/samsung/musicplus/util/UiUtils;->sFormatBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 605
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private static makeFavoriteList(Landroid/content/Context;)J
    .registers 7
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 745
    new-instance v2, Landroid/content/ContentValues;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/content/ContentValues;-><init>(I)V

    .line 746
    .local v2, "value":Landroid/content/ContentValues;
    const-string v3, "name"

    const-string v4, "FavoriteList#328795!432@1341"

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 748
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 749
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v3, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_WITH_OUT_NOTI:Landroid/net/Uri;

    invoke-static {v0, v3, v2}, Lcom/sori/shim/S;->ContentResolver_insert(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 750
    .local v1, "uri":Landroid/net/Uri;
    if-eqz v1, :cond_33

    invoke-virtual {v1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_33

    .line 751
    invoke-virtual {v1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x3

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 755
    :goto_32
    return-wide v3

    .line 754
    :cond_33
    const-string v3, "MusicUiUtils"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "makeFavoriteList but fail to get a play list id, returned uri is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 755
    const-wide/16 v3, -0x1

    goto :goto_32
.end method

.method public static makeTimeString(Landroid/content/Context;J)Ljava/lang/String;
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "secs"    # J

    .prologue
    const-wide/16 v7, 0xe10

    const/4 v4, 0x0

    const-wide/16 v5, 0x3c

    .line 559
    cmp-long v2, p1, v7

    if-gez v2, :cond_4d

    const v2, 0x7f0e00d9

    :goto_c
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 566
    .local v0, "durationformat":Ljava/lang/String;
    sget-object v2, Lcom/samsung/musicplus/util/UiUtils;->sFormatBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 568
    sget-object v1, Lcom/samsung/musicplus/util/UiUtils;->sTimeArgs:[Ljava/lang/Object;

    .line 569
    .local v1, "timeArgs":[Ljava/lang/Object;
    div-long v2, p1, v7

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v4

    .line 570
    const/4 v2, 0x1

    div-long v3, p1, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    .line 571
    const/4 v2, 0x2

    div-long v3, p1, v5

    rem-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    .line 572
    const/4 v2, 0x3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    .line 573
    const/4 v2, 0x4

    rem-long v3, p1, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    .line 575
    sget-object v2, Lcom/samsung/musicplus/util/UiUtils;->sFormatter:Ljava/util/Formatter;

    invoke-virtual {v2, v0, v1}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 559
    .end local v0    # "durationformat":Ljava/lang/String;
    .end local v1    # "timeArgs":[Ljava/lang/Object;
    :cond_4d
    const v2, 0x7f0e00da

    goto :goto_c
.end method

.method public static screenWakeUp(Landroid/content/Context;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 436
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 437
    .local v0, "pm":Landroid/os/PowerManager;
    if-eqz v0, :cond_12

    .line 438
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/sori/shim/S;->PowerManager_userActivity(Landroid/os/PowerManager;JZ)V

    .line 440
    :cond_12
    return-void
.end method

.method public static setReferenceListBackgroundWithHover(Landroid/content/Context;Landroid/view/View;)V
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 1306
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 1307
    .local v1, "value":Landroid/util/TypedValue;
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x10102f0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 1310
    new-instance v0, Lcom/samsung/musicplus/util/UiUtils$1;

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/util/UiUtils$1;-><init>(Landroid/util/TypedValue;)V

    .line 1333
    .local v0, "hoverListener":Landroid/view/View$OnHoverListener;
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    .line 1334
    return-void
.end method

.method public static setTabTextEffect(Landroid/content/Context;Landroid/view/View;Z)V
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "tab"    # Landroid/view/View;
    .param p2, "isSelected"    # Z

    .prologue
    const/4 v5, 0x0

    .line 1166
    const v3, 0x7f0a0105

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1167
    .local v1, "text":Landroid/widget/TextView;
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0b004c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 1168
    .local v0, "color":I
    const-string v3, "sec-roboto-light"

    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 1169
    .local v2, "tf":Landroid/graphics/Typeface;
    if-eqz p2, :cond_2e

    .line 1170
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0b004d

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 1171
    const-string v3, "sec-roboto-regular"

    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 1173
    :cond_2e
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1174
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1175
    return-void
.end method

.method public static setTabTts(Landroid/content/Context;Landroid/view/View;Ljava/lang/CharSequence;Z)V
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "tab"    # Landroid/view/View;
    .param p2, "tabName"    # Ljava/lang/CharSequence;
    .param p3, "isSelected"    # Z

    .prologue
    .line 1185
    if-nez p2, :cond_f

    .line 1186
    const v2, 0x7f0a0105

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    .line 1190
    :cond_f
    const v2, 0x7f0e0023

    invoke-virtual {p0, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {p2, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 1191
    const v2, 0x7f0e0021

    invoke-virtual {p0, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    .line 1194
    :cond_23
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    .line 1195
    .local v1, "tabTag":Ljava/lang/Object;
    if-eqz v1, :cond_64

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " , "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1196
    .local v0, "tabPosition":Ljava/lang/String;
    :goto_40
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_67

    const v2, 0x7f0e0095

    :goto_4a
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p2, v4, v5

    invoke-virtual {p0, v2, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1199
    return-void

    .line 1195
    .end local v0    # "tabPosition":Ljava/lang/String;
    :cond_64
    const-string v0, ""

    goto :goto_40

    .line 1196
    .restart local v0    # "tabPosition":Ljava/lang/String;
    :cond_67
    const v2, 0x7f0e0094

    goto :goto_4a
.end method

.method public static setTextItem(Lcom/samsung/musicplus/widget/MatchedTextView;Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p0, "tv"    # Lcom/samsung/musicplus/widget/MatchedTextView;
    .param p1, "tp"    # Landroid/text/TextPaint;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "queryText"    # Ljava/lang/String;

    .prologue
    .line 870
    invoke-static {p1, p2, p3}, Lcom/samsung/musicplus/util/UiUtils;->getPrefixForIndian(Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 871
    .local v0, "prefixForIndian":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 872
    invoke-virtual {p0, p2, p3}, Lcom/samsung/musicplus/widget/MatchedTextView;->setText(Ljava/lang/CharSequence;Ljava/lang/String;)V

    .line 876
    :goto_9
    return-void

    .line 874
    :cond_a
    invoke-virtual {p0, p2, v0}, Lcom/samsung/musicplus/widget/MatchedTextView;->setText(Ljava/lang/CharSequence;Ljava/lang/String;)V

    goto :goto_9
.end method

.method public static startBluetoothDevicePicker(Landroid/app/Activity;)V
    .registers 5
    .param p0, "a"    # Landroid/app/Activity;

    .prologue
    const/4 v3, 0x1

    .line 892
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.devicepicker.action.LAUNCH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 893
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "android.bluetooth.devicepicker.extra.NEED_AUTH"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 894
    const-string v1, "android.bluetooth.devicepicker.extra.FILTER_TYPE"

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 895
    const-string v1, "android.bluetooth.FromHeadsetActivity"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 899
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 900
    return-void
.end method

.method public static transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 1337
    if-eqz p1, :cond_a

    const-string v0, "<unknown>"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 1338
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e00c7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1340
    :cond_2e
    return-object p1
.end method

.method private static updateFavoriteName(Landroid/content/Context;J)V
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "id"    # J

    .prologue
    .line 697
    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_WITH_OUT_NOTI:Landroid/net/Uri;

    invoke-static {v2}, Lcom/samsung/musicplus/provider/MusicContents;->getNotifyDisabledUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    .line 700
    .local v0, "uri":Landroid/net/Uri;
    new-instance v1, Landroid/content/ContentValues;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/content/ContentValues;-><init>(I)V

    .line 701
    .local v1, "value":Landroid/content/ContentValues;
    const-string v2, "name"

    const-string v3, "FavoriteList#328795!432@1341"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v0, v1, v3, v4}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 705
    return-void
.end method
