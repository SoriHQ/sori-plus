.class public Lcom/samsung/musicplus/util/AgingLogWriter;
.super Ljava/lang/Object;
.source "AgingLogWriter.java"


# static fields
.field private static final AGING_LOG_PATH:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "AgingTest"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/log"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/AgingLogWriter;->AGING_LOG_PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static writeLogFile()V
    .registers 16

    .prologue
    .line 31
    new-instance v7, Ljava/io/File;

    sget-object v12, Lcom/samsung/musicplus/util/AgingLogWriter;->AGING_LOG_PATH:Ljava/lang/String;

    invoke-direct {v7, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 33
    .local v7, "file":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v12

    if-eqz v12, :cond_13

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v12

    if-nez v12, :cond_21

    .line 34
    :cond_13
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    move-result v12

    if-nez v12, :cond_21

    .line 35
    const-string v12, "AgingTest"

    const-string v13, "Fail to make directory"

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    :cond_20
    :goto_20
    return-void

    .line 39
    :cond_21
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 40
    .local v1, "calendar":Ljava/util/Calendar;
    const-string v12, "%d-%d-%d-%d-%d-%d"

    const/4 v13, 0x6

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-virtual {v1, v15}, Ljava/util/Calendar;->get(I)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x1

    const/4 v15, 0x2

    invoke-virtual {v1, v15}, Ljava/util/Calendar;->get(I)I

    move-result v15

    add-int/lit8 v15, v15, 0x1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x2

    const/4 v15, 0x5

    invoke-virtual {v1, v15}, Ljava/util/Calendar;->get(I)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x3

    const/16 v15, 0xb

    invoke-virtual {v1, v15}, Ljava/util/Calendar;->get(I)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x4

    const/16 v15, 0xc

    invoke-virtual {v1, v15}, Ljava/util/Calendar;->get(I)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x5

    const/16 v15, 0xd

    invoke-virtual {v1, v15}, Ljava/util/Calendar;->get(I)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    invoke-static {v12, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 45
    .local v3, "dateTime":Ljava/lang/String;
    const/4 v12, 0x1

    new-array v2, v12, [Ljava/lang/String;

    const/4 v12, 0x0

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "logcat -d > "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    sget-object v14, Lcom/samsung/musicplus/util/AgingLogWriter;->AGING_LOG_PATH:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "log"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ".txt"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v2, v12

    .line 49
    .local v2, "commands":[Ljava/lang/String;
    const/4 v10, 0x0

    .line 51
    .local v10, "p":Ljava/lang/Process;
    :try_start_ad
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v12

    const-string v13, "/system/bin/sh -"

    invoke-virtual {v12, v13}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    :try_end_b6
    .catch Ljava/io/IOException; {:try_start_ad .. :try_end_b6} :catch_e1

    move-result-object v10

    .line 57
    const/4 v4, 0x0

    .line 59
    .local v4, "dos":Ljava/io/DataOutputStream;
    :try_start_b8
    new-instance v5, Ljava/io/DataOutputStream;

    invoke-virtual {v10}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12

    invoke-direct {v5, v12}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_c1
    .catch Ljava/io/IOException; {:try_start_b8 .. :try_end_c1} :catch_128
    .catchall {:try_start_b8 .. :try_end_c1} :catchall_16b

    .line 60
    .end local v4    # "dos":Ljava/io/DataOutputStream;
    .local v5, "dos":Ljava/io/DataOutputStream;
    move-object v0, v2

    .local v0, "arr$":[Ljava/lang/String;
    :try_start_c2
    array-length v9, v0

    .local v9, "len$":I
    const/4 v8, 0x0

    .local v8, "i$":I
    :goto_c4
    if-ge v8, v9, :cond_100

    aget-object v11, v0, v8

    .line 61
    .local v11, "tmpCmd":Ljava/lang/String;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "\n"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V
    :try_end_de
    .catch Ljava/io/IOException; {:try_start_c2 .. :try_end_de} :catch_193
    .catchall {:try_start_c2 .. :try_end_de} :catchall_190

    .line 60
    add-int/lit8 v8, v8, 0x1

    goto :goto_c4

    .line 52
    .end local v0    # "arr$":[Ljava/lang/String;
    .end local v5    # "dos":Ljava/io/DataOutputStream;
    .end local v8    # "i$":I
    .end local v9    # "len$":I
    .end local v11    # "tmpCmd":Ljava/lang/String;
    :catch_e1
    move-exception v6

    .line 53
    .local v6, "e":Ljava/io/IOException;
    const-string v12, "AgingTest"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Fail to execute process"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_20

    .line 67
    .end local v6    # "e":Ljava/io/IOException;
    .restart local v0    # "arr$":[Ljava/lang/String;
    .restart local v5    # "dos":Ljava/io/DataOutputStream;
    .restart local v8    # "i$":I
    .restart local v9    # "len$":I
    :cond_100
    if-eqz v5, :cond_105

    .line 68
    :try_start_102
    invoke-virtual {v5}, Ljava/io/FilterOutputStream;->close()V
    :try_end_105
    .catch Ljava/io/IOException; {:try_start_102 .. :try_end_105} :catch_108

    :cond_105
    move-object v4, v5

    .line 72
    .end local v5    # "dos":Ljava/io/DataOutputStream;
    .restart local v4    # "dos":Ljava/io/DataOutputStream;
    goto/16 :goto_20

    .line 70
    .end local v4    # "dos":Ljava/io/DataOutputStream;
    .restart local v5    # "dos":Ljava/io/DataOutputStream;
    :catch_108
    move-exception v6

    .line 71
    .restart local v6    # "e":Ljava/io/IOException;
    const-string v12, "AgingTest"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Fail to close dos"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v4, v5

    .line 73
    .end local v5    # "dos":Ljava/io/DataOutputStream;
    .restart local v4    # "dos":Ljava/io/DataOutputStream;
    goto/16 :goto_20

    .line 63
    .end local v0    # "arr$":[Ljava/lang/String;
    .end local v6    # "e":Ljava/io/IOException;
    .end local v8    # "i$":I
    .end local v9    # "len$":I
    :catch_128
    move-exception v6

    .line 64
    .restart local v6    # "e":Ljava/io/IOException;
    :goto_129
    :try_start_129
    const-string v12, "AgingTest"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Fail to create dos"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_145
    .catchall {:try_start_129 .. :try_end_145} :catchall_16b

    .line 67
    if-eqz v4, :cond_20

    .line 68
    :try_start_147
    invoke-virtual {v4}, Ljava/io/FilterOutputStream;->close()V
    :try_end_14a
    .catch Ljava/io/IOException; {:try_start_147 .. :try_end_14a} :catch_14c

    goto/16 :goto_20

    .line 70
    :catch_14c
    move-exception v6

    .line 71
    const-string v12, "AgingTest"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Fail to close dos"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_20

    .line 66
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_16b
    move-exception v12

    .line 67
    :goto_16c
    if-eqz v4, :cond_171

    .line 68
    :try_start_16e
    invoke-virtual {v4}, Ljava/io/FilterOutputStream;->close()V
    :try_end_171
    .catch Ljava/io/IOException; {:try_start_16e .. :try_end_171} :catch_172

    .line 72
    :cond_171
    :goto_171
    throw v12

    .line 70
    :catch_172
    move-exception v6

    .line 71
    .restart local v6    # "e":Ljava/io/IOException;
    const-string v13, "AgingTest"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Fail to close dos"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_171

    .line 66
    .end local v4    # "dos":Ljava/io/DataOutputStream;
    .end local v6    # "e":Ljava/io/IOException;
    .restart local v0    # "arr$":[Ljava/lang/String;
    .restart local v5    # "dos":Ljava/io/DataOutputStream;
    :catchall_190
    move-exception v12

    move-object v4, v5

    .end local v5    # "dos":Ljava/io/DataOutputStream;
    .restart local v4    # "dos":Ljava/io/DataOutputStream;
    goto :goto_16c

    .line 63
    .end local v4    # "dos":Ljava/io/DataOutputStream;
    .restart local v5    # "dos":Ljava/io/DataOutputStream;
    :catch_193
    move-exception v6

    move-object v4, v5

    .end local v5    # "dos":Ljava/io/DataOutputStream;
    .restart local v4    # "dos":Ljava/io/DataOutputStream;
    goto :goto_129
.end method
