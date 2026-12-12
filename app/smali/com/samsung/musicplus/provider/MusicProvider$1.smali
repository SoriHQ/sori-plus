.class Lcom/samsung/musicplus/provider/MusicProvider$1;
.super Landroid/database/ContentObserver;
.source "MusicProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/provider/MusicProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/provider/MusicProvider;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/provider/MusicProvider;Landroid/os/Handler;)V
    .registers 3
    .param p2, "x0"    # Landroid/os/Handler;

    .prologue
    .line 894
    iput-object p1, p0, Lcom/samsung/musicplus/provider/MusicProvider$1;->this$0:Lcom/samsung/musicplus/provider/MusicProvider;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method private getMedaDBCount()I
    .registers 9

    .prologue
    .line 922
    const/4 v6, 0x0

    .line 925
    .local v6, "c":Landroid/database/Cursor;
    :try_start_1
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider$1;->this$0:Lcom/samsung/musicplus/provider/MusicProvider;

    invoke-virtual {v0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "count(*)"

    aput-object v4, v2, v3

    const-string v3, "is_music=1"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 930
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    .line 931
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_2c

    move-result v7

    .line 933
    .local v7, "count":I
    if-eqz v6, :cond_2b

    .line 934
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 935
    const/4 v6, 0x0

    .line 938
    :cond_2b
    return v7

    .line 933
    .end local v7    # "count":I
    :catchall_2c
    move-exception v0

    if-eqz v6, :cond_33

    .line 934
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 935
    const/4 v6, 0x0

    :cond_33
    throw v0
.end method

.method private getMusicDBCount()I
    .registers 11

    .prologue
    .line 945
    const/4 v8, 0x0

    .line 948
    .local v8, "c":Landroid/database/Cursor;
    :try_start_1
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider$1;->this$0:Lcom/samsung/musicplus/provider/MusicProvider;

    invoke-static {v0}, Lcom/samsung/musicplus/provider/MusicProvider;->access$100(Lcom/samsung/musicplus/provider/MusicProvider;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "audio_meta"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "count(*)"

    aput-object v4, v2, v3

    const-string v3, "is_music=1"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 952
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    .line 953
    const/4 v0, 0x0

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_2a

    move-result v9

    .line 955
    .local v9, "count":I
    if-eqz v8, :cond_29

    .line 956
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 957
    const/4 v8, 0x0

    .line 960
    :cond_29
    return v9

    .line 955
    .end local v9    # "count":I
    :catchall_2a
    move-exception v0

    if-eqz v8, :cond_31

    .line 956
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 957
    const/4 v8, 0x0

    :cond_31
    throw v0
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 9
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .prologue
    .line 897
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 898
    const/4 v1, 0x0

    .line 901
    .local v1, "isStartService":Z
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "/external/audio/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_39

    .line 902
    const/4 v1, 0x1

    .line 910
    :cond_11
    :goto_11
    if-eqz v1, :cond_38

    .line 911
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 912
    .local v0, "args":Landroid/os/Bundle;
    const-string v2, "scan_type"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 913
    iget-object v2, p0, Lcom/samsung/musicplus/provider/MusicProvider$1;->this$0:Lcom/samsung/musicplus/provider/MusicProvider;

    invoke-virtual {v2}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicProvider$1;->this$0:Lcom/samsung/musicplus/provider/MusicProvider;

    invoke-virtual {v4}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    const-class v5, Lcom/samsung/musicplus/provider/MusicSyncService;

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 916
    .end local v0    # "args":Landroid/os/Bundle;
    :cond_38
    return-void

    .line 906
    :cond_39
    invoke-direct {p0}, Lcom/samsung/musicplus/provider/MusicProvider$1;->getMusicDBCount()I

    move-result v2

    invoke-direct {p0}, Lcom/samsung/musicplus/provider/MusicProvider$1;->getMedaDBCount()I

    move-result v3

    if-eq v2, v3, :cond_11

    .line 907
    const/4 v1, 0x1

    goto :goto_11
.end method
