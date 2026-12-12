.class public Lcom/samsung/musicplus/dialog/DrmPopupFragment;
.super Landroid/app/DialogFragment;
.source "DrmPopupFragment.java"


# instance fields
.field private final mBuyListener:Landroid/content/DialogInterface$OnClickListener;

.field private final mCancelListener:Landroid/content/DialogInterface$OnClickListener;

.field private final mDeleteListener:Landroid/content/DialogInterface$OnClickListener;

.field private final mPlayListener:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 43
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    .line 171
    new-instance v0, Lcom/samsung/musicplus/dialog/DrmPopupFragment$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment$1;-><init>(Lcom/samsung/musicplus/dialog/DrmPopupFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mBuyListener:Landroid/content/DialogInterface$OnClickListener;

    .line 204
    new-instance v0, Lcom/samsung/musicplus/dialog/DrmPopupFragment$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment$2;-><init>(Lcom/samsung/musicplus/dialog/DrmPopupFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mDeleteListener:Landroid/content/DialogInterface$OnClickListener;

    .line 248
    new-instance v0, Lcom/samsung/musicplus/dialog/DrmPopupFragment$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment$3;-><init>(Lcom/samsung/musicplus/dialog/DrmPopupFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mPlayListener:Landroid/content/DialogInterface$OnClickListener;

    .line 256
    new-instance v0, Lcom/samsung/musicplus/dialog/DrmPopupFragment$4;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment$4;-><init>(Lcom/samsung/musicplus/dialog/DrmPopupFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mCancelListener:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/dialog/DrmPopupFragment;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/DrmPopupFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 43
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->startBrowser(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/dialog/DrmPopupFragment;Ljava/lang/String;)J
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/DrmPopupFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 43
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getAudioId(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method private getAudioId(Ljava/lang/String;)J
    .registers 9
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 228
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 229
    .local v0, "cr":Landroid/content/ContentResolver;
    const/4 v6, 0x0

    .line 231
    .local v6, "c":Landroid/database/Cursor;
    :try_start_9
    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "_data=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 236
    if-eqz v6, :cond_33

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 237
    const/4 v1, 0x0

    invoke-interface {v6, v1}, Landroid/database/Cursor;->getLong(I)J
    :try_end_2c
    .catchall {:try_start_9 .. :try_end_2c} :catchall_3b

    move-result-wide v1

    .line 241
    if-eqz v6, :cond_32

    .line 242
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 245
    :cond_32
    :goto_32
    return-wide v1

    .line 241
    :cond_33
    if-eqz v6, :cond_38

    .line 242
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 245
    :cond_38
    const-wide/16 v1, -0x1

    goto :goto_32

    .line 241
    :catchall_3b
    move-exception v1

    if-eqz v6, :cond_41

    .line 242
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_41
    throw v1
.end method

.method private getDrmDialogFactory()Landroid/app/AlertDialog;
    .registers 9

    .prologue
    const v7, 0x1040013

    const v6, 0x1040009

    const v5, 0x1010355

    .line 68
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 69
    .local v0, "data":Landroid/os/Bundle;
    const-string v3, "path"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 71
    .local v2, "name":Ljava/lang/String;
    const-string v3, "type"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    packed-switch v3, :pswitch_data_102

    .line 113
    :pswitch_20
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "text1"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getMessage(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const v4, 0x104000a

    iget-object v5, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mCancelListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 120
    .local v1, "dialog":Landroid/app/AlertDialog;
    :goto_4c
    return-object v1

    .line 73
    .end local v1    # "dialog":Landroid/app/AlertDialog;
    :pswitch_4d
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "text1"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "count"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct {p0, v4, v2, v5}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getMessage(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mPlayListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v3, v7, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mCancelListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v3, v6, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 81
    .restart local v1    # "dialog":Landroid/app/AlertDialog;
    goto :goto_4c

    .line 83
    .end local v1    # "dialog":Landroid/app/AlertDialog;
    :pswitch_83
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "text1"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct {p0, v5}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getMessage(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "text2"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct {p0, v5}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getMessage(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mDeleteListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v3, v7, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mCancelListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v3, v6, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 91
    .restart local v1    # "dialog":Landroid/app/AlertDialog;
    goto/16 :goto_4c

    .line 93
    .end local v1    # "dialog":Landroid/app/AlertDialog;
    :pswitch_d5
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "text1"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getMessage(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mBuyListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v3, v7, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->mCancelListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v3, v6, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 98
    .restart local v1    # "dialog":Landroid/app/AlertDialog;
    goto/16 :goto_4c

    .line 71
    :pswitch_data_102
    .packed-switch 0xb
        :pswitch_4d
        :pswitch_83
        :pswitch_20
        :pswitch_d5
    .end packed-switch
.end method

.method private getFileName(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 57
    const/16 v2, 0x2f

    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 59
    .local v0, "index":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_15

    .line 60
    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 64
    .local v1, "name":Ljava/lang/String;
    :goto_14
    return-object v1

    .line 62
    .end local v1    # "name":Ljava/lang/String;
    :cond_15
    const v2, 0x7f0e00c7

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .restart local v1    # "name":Ljava/lang/String;
    goto :goto_14
.end method

.method private getMessage(I)Ljava/lang/String;
    .registers 4
    .param p1, "stringType"    # I

    .prologue
    .line 124
    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getMessage(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getMessage(ILjava/lang/String;I)Ljava/lang/String;
    .registers 12
    .param p1, "stringType"    # I
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "count"    # I

    .prologue
    .line 128
    const/4 v0, 0x0

    .line 129
    .local v0, "message":Ljava/lang/String;
    packed-switch p1, :pswitch_data_a2

    .line 168
    :goto_4
    return-object v0

    .line 131
    :pswitch_5
    const v1, 0x7f0e0077

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 132
    goto :goto_4

    .line 134
    :pswitch_d
    const v1, 0x7f0e0078

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 135
    goto :goto_4

    .line 137
    :pswitch_15
    const v1, 0x7f0e0079

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 138
    goto :goto_4

    .line 140
    :pswitch_1d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/high16 v3, 0x7f0f0000

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, p3, v4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const v2, 0x7f0e007a

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 143
    goto :goto_4

    .line 145
    :pswitch_66
    const v1, 0x7f0e007b

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 146
    goto :goto_4

    .line 148
    :pswitch_6e
    const v1, 0x7f0e007c

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 149
    goto :goto_4

    .line 151
    :pswitch_76
    const v1, 0x7f0e007d

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 152
    goto :goto_4

    .line 154
    :pswitch_7e
    const v1, 0x7f0e007e

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 155
    goto/16 :goto_4

    .line 157
    :pswitch_87
    const v1, 0x7f0e007f

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 158
    goto/16 :goto_4

    .line 160
    :pswitch_90
    const v1, 0x7f0e0080

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 161
    goto/16 :goto_4

    .line 163
    :pswitch_99
    const v1, 0x7f0e00d0

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 164
    goto/16 :goto_4

    .line 129
    :pswitch_data_a2
    .packed-switch 0x1
        :pswitch_5
        :pswitch_d
        :pswitch_15
        :pswitch_1d
        :pswitch_66
        :pswitch_6e
        :pswitch_76
        :pswitch_7e
        :pswitch_87
        :pswitch_90
        :pswitch_99
    .end packed-switch
.end method

.method public static newInstance(Landroid/os/Bundle;)Lcom/samsung/musicplus/dialog/DrmPopupFragment;
    .registers 2
    .param p0, "data"    # Landroid/os/Bundle;

    .prologue
    .line 46
    new-instance v0, Lcom/samsung/musicplus/dialog/DrmPopupFragment;

    invoke-direct {v0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;-><init>()V

    .line 47
    .local v0, "f":Lcom/samsung/musicplus/dialog/DrmPopupFragment;
    invoke-virtual {v0, p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->setArguments(Landroid/os/Bundle;)V

    .line 48
    return-object v0
.end method

.method private startBrowser(Ljava/lang/String;)V
    .registers 7
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 179
    if-nez p1, :cond_16

    .line 182
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0e007b

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 202
    :cond_15
    :goto_15
    return-void

    .line 187
    :cond_16
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 188
    .local v1, "i":Landroid/content/Intent;
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 189
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 191
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/high16 v3, 0x10000

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    if-eqz v2, :cond_15

    .line 195
    :try_start_39
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_3c
    .catch Landroid/content/ActivityNotFoundException; {:try_start_39 .. :try_end_3c} :catch_3d

    goto :goto_15

    .line 196
    :catch_3d
    move-exception v0

    .line 197
    .local v0, "ex":Landroid/content/ActivityNotFoundException;
    const-string v2, "DrmPopupFragment"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DrmPopupFragment() - could not find a suitable activity for launching license url: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 53
    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->getDrmDialogFactory()Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0
.end method
