.class public Lcom/samsung/musicplus/dialog/EditTitleDialog;
.super Landroid/app/DialogFragment;
.source "EditTitleDialog.java"

# interfaces
.implements Lcom/samsung/musicplus/util/UiUtils$Defs;


# static fields
.field private static final CLASSNAME:Ljava/lang/String;

.field private static final MAX_LENGTH_OF_PLAYLIST_NAME:I = 0x32


# instance fields
.field public filterSpecialChar:Landroid/text/InputFilter;

.field private mActivity:Landroid/app/Activity;

.field private mDialog:Landroid/app/AlertDialog;

.field private mEditText:Landroid/widget/EditText;

.field private mIsKeyboardVisible:Z

.field private mIsMaxName:Z

.field private mKeyWord:Ljava/lang/String;

.field private mKeyboardIntentFilter:Landroid/content/IntentFilter;

.field private mKeyboardReceiver:Landroid/content/BroadcastReceiver;

.field private mListMode:I

.field private mListType:I

.field private final mLoadingHandler:Landroid/os/Handler;

.field private mLoadingProgress:Landroid/app/ProgressDialog;

.field private mPlayListAlbumArt:Landroid/graphics/Bitmap;

.field protected mPlayListView:Landroid/widget/ListView;

.field protected mPlaylistListViewLayout:Landroid/widget/LinearLayout;

.field private mReceiveTime:J

.field private mSelectedListId:[J

.field private mToast:Landroid/widget/Toast;

.field private mView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 57
    const-class v0, Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 119
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsMaxName:Z

    .line 83
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mReceiveTime:J

    .line 85
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    .line 89
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlaylistListViewLayout:Landroid/widget/LinearLayout;

    .line 91
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlayListView:Landroid/widget/ListView;

    .line 93
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 95
    new-instance v0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->filterSpecialChar:Landroid/text/InputFilter;

    .line 647
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mActivity:Landroid/app/Activity;

    .line 669
    new-instance v0, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingHandler:Landroid/os/Handler;

    .line 123
    return-void
.end method

.method public constructor <init>(II)V
    .registers 6
    .param p1, "listType"    # I
    .param p2, "listMode"    # I

    .prologue
    const/4 v2, 0x0

    .line 125
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsMaxName:Z

    .line 83
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mReceiveTime:J

    .line 85
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    .line 89
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlaylistListViewLayout:Landroid/widget/LinearLayout;

    .line 91
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlayListView:Landroid/widget/ListView;

    .line 93
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 95
    new-instance v0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->filterSpecialChar:Landroid/text/InputFilter;

    .line 647
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mActivity:Landroid/app/Activity;

    .line 669
    new-instance v0, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingHandler:Landroid/os/Handler;

    .line 126
    iput p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListType:I

    .line 127
    iput p2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    .line 128
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    .line 129
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .registers 7
    .param p1, "listType"    # I
    .param p2, "listMode"    # I
    .param p3, "keyWord"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 131
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsMaxName:Z

    .line 83
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mReceiveTime:J

    .line 85
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    .line 89
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlaylistListViewLayout:Landroid/widget/LinearLayout;

    .line 91
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlayListView:Landroid/widget/ListView;

    .line 93
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 95
    new-instance v0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->filterSpecialChar:Landroid/text/InputFilter;

    .line 647
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mActivity:Landroid/app/Activity;

    .line 669
    new-instance v0, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingHandler:Landroid/os/Handler;

    .line 132
    iput p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListType:I

    .line 133
    iput p2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    .line 134
    iput-object p3, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    .line 135
    return-void
.end method

.method public constructor <init>(II[J)V
    .registers 7
    .param p1, "listType"    # I
    .param p2, "listMode"    # I
    .param p3, "selectedListId"    # [J

    .prologue
    const/4 v2, 0x0

    .line 137
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsMaxName:Z

    .line 83
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mReceiveTime:J

    .line 85
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    .line 89
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlaylistListViewLayout:Landroid/widget/LinearLayout;

    .line 91
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlayListView:Landroid/widget/ListView;

    .line 93
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 95
    new-instance v0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->filterSpecialChar:Landroid/text/InputFilter;

    .line 647
    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mActivity:Landroid/app/Activity;

    .line 669
    new-instance v0, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$10;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingHandler:Landroid/os/Handler;

    .line 138
    iput p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListType:I

    .line 139
    iput p2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    .line 140
    iput-object p3, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mSelectedListId:[J

    .line 141
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/Toast;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mToast:Landroid/widget/Toast;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/app/AlertDialog;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mDialog:Landroid/app/AlertDialog;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->showProgressDialog()V

    return-void
.end method

.method static synthetic access$1102(Lcom/samsung/musicplus/dialog/EditTitleDialog;J)J
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;
    .param p1, "x1"    # J

    .prologue
    .line 55
    iput-wide p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mReceiveTime:J

    return-wide p1
.end method

.method static synthetic access$1202(Lcom/samsung/musicplus/dialog/EditTitleDialog;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;
    .param p1, "x1"    # Z

    .prologue
    .line 55
    iput-boolean p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->hideProgressDialog()V

    return-void
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    iget-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsMaxName:Z

    return v0
.end method

.method static synthetic access$202(Lcom/samsung/musicplus/dialog/EditTitleDialog;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;
    .param p1, "x1"    # Z

    .prologue
    .line 55
    iput-boolean p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsMaxName:Z

    return p1
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/EditText;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/view/View;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/dialog/EditTitleDialog;Ljava/lang/String;)I
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 55
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->idForplaylist(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic access$600()Ljava/lang/String;
    .registers 1

    .prologue
    .line 55
    sget-object v0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/dialog/EditTitleDialog;Landroid/content/Context;Ljava/lang/String;)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;
    .param p1, "x1"    # Landroid/content/Context;
    .param p2, "x2"    # Ljava/lang/String;

    .prologue
    .line 55
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->handleCreatePlaylist(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/dialog/EditTitleDialog;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    iget v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    return v0
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/dialog/EditTitleDialog;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/EditTitleDialog;

    .prologue
    .line 55
    iget v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListType:I

    return v0
.end method

.method private fillUpPlaylistName()V
    .registers 10

    .prologue
    const/4 v3, 0x0

    .line 399
    iget v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    const/4 v2, 0x6

    if-eq v0, v2, :cond_17

    iget v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    const/4 v2, 0x7

    if-eq v0, v2, :cond_17

    iget v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    const/16 v2, 0xa

    if-eq v0, v2, :cond_17

    iget v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    const/16 v2, 0x10

    if-ne v0, v2, :cond_21

    .line 404
    :cond_17
    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->makePlaylistName()Ljava/lang/String;

    move-result-object v8

    .line 405
    .local v8, "suggestName":Ljava/lang/String;
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 424
    .end local v8    # "suggestName":Ljava/lang/String;
    :cond_20
    :goto_20
    return-void

    .line 407
    :cond_21
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_20

    .line 411
    :cond_31
    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getPlaylistUri()Landroid/net/Uri;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 412
    .local v1, "uri":Landroid/net/Uri;
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "name"

    aput-object v5, v2, v4

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 415
    .local v6, "c":Landroid/database/Cursor;
    const-string v7, ""

    .line 416
    .local v7, "playListName":Ljava/lang/String;
    if-eqz v6, :cond_65

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_65

    .line 417
    const-string v0, "name"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 419
    :cond_65
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 420
    if-eqz v6, :cond_20

    .line 421
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_20
.end method

.method private getDialogTitleResource(I)I
    .registers 3
    .param p1, "listMode"    # I

    .prologue
    .line 496
    const/4 v0, -0x1

    .line 497
    .local v0, "dialogTitle":I
    packed-switch p1, :pswitch_data_12

    .line 513
    :goto_4
    :pswitch_4
    return v0

    .line 501
    :pswitch_5
    const v0, 0x7f0e0010

    .line 502
    goto :goto_4

    .line 505
    :pswitch_9
    const v0, 0x7f0e000e

    .line 506
    goto :goto_4

    .line 508
    :pswitch_d
    const v0, 0x7f0e00b2

    .line 509
    goto :goto_4

    .line 497
    nop

    :pswitch_data_12
    .packed-switch 0x6
        :pswitch_5
        :pswitch_5
        :pswitch_9
        :pswitch_9
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_d
    .end packed-switch
.end method

.method private getPlaylistUri()Landroid/net/Uri;
    .registers 2

    .prologue
    .line 341
    sget-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    return-object v0
.end method

.method private handleCreatePlaylist(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 523
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gez v1, :cond_11

    .line 530
    :goto_10
    return-void

    .line 527
    :cond_11
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    invoke-direct {p0, p1, p2, v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->savePlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->idForplaylist(Ljava/lang/String;)I

    move-result v0

    .line 529
    .local v0, "id":I
    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->onHandleCreatePlaylist(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_10
.end method

.method private hideProgressDialog()V
    .registers 2

    .prologue
    .line 661
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 662
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 663
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 665
    :cond_1d
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 667
    :cond_20
    return-void
.end method

.method private idForplaylist(Ljava/lang/String;)I
    .registers 10
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 568
    const/4 v6, 0x0

    .line 569
    .local v6, "c":Landroid/database/Cursor;
    const/4 v7, -0x1

    .line 571
    .local v7, "id":I
    :try_start_2
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getPlaylistUri()Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "name=? COLLATE NOCASE"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const-string v5, "name"

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 576
    if-eqz v6, :cond_78

    .line 577
    sget-object v0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "count = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->v(Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    .line 579
    invoke-interface {v6}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v0

    if-nez v0, :cond_50

    .line 580
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_4f
    .catchall {:try_start_2 .. :try_end_4f} :catchall_80

    move-result v7

    .line 586
    :cond_50
    :goto_50
    if-eqz v6, :cond_55

    .line 587
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 590
    :cond_55
    sget-object v0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "idForPlaylist !!!! name = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 591
    return v7

    .line 583
    :cond_78
    :try_start_78
    sget-object v0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    const-string v1, "idForPlaylist Couldn\'t get cursor"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7f
    .catchall {:try_start_78 .. :try_end_7f} :catchall_80

    goto :goto_50

    .line 586
    :catchall_80
    move-exception v0

    if-eqz v6, :cond_86

    .line 587
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_86
    throw v0
.end method

.method private makePlaylistName()Ljava/lang/String;
    .registers 15

    .prologue
    .line 595
    const v1, 0x7f0e00c3

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 596
    .local v7, "defaultName":Ljava/lang/String;
    const/4 v9, 0x1

    .line 598
    .local v9, "num":I
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v4, "name"

    aput-object v4, v2, v1

    .line 601
    .local v2, "cols":[Ljava/lang/String;
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 602
    .local v0, "resolver":Landroid/content/ContentResolver;
    const-string v3, "name != \'\'"

    .line 603
    .local v3, "whereclause":Ljava/lang/String;
    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getPlaylistUri()Landroid/net/Uri;

    move-result-object v1

    const/4 v4, 0x0

    const-string v5, "name"

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 606
    .local v6, "c":Landroid/database/Cursor;
    if-nez v6, :cond_29

    .line 607
    const/4 v12, 0x0

    .line 632
    :goto_28
    return-object v12

    .line 610
    :cond_29
    const-string v1, "%s %03d"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v7, v4, v5

    const/4 v5, 0x1

    add-int/lit8 v10, v9, 0x1

    .end local v9    # "num":I
    .local v10, "num":I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v5

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 618
    .local v12, "suggestedname":Ljava/lang/String;
    const/4 v8, 0x0

    .local v8, "done":Z
    move v9, v10

    .line 619
    .end local v10    # "num":I
    .restart local v9    # "num":I
    :cond_40
    if-nez v8, :cond_72

    .line 620
    const/4 v8, 0x1

    .line 621
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    .line 622
    :goto_46
    invoke-interface {v6}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v1

    if-nez v1, :cond_40

    .line 623
    const/4 v1, 0x0

    invoke-interface {v6, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 624
    .local v11, "playlistname":Ljava/lang/String;
    invoke-virtual {v11, v12}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_6e

    .line 625
    const-string v1, "%s %03d"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v7, v4, v5

    const/4 v5, 0x1

    add-int/lit8 v10, v9, 0x1

    .end local v9    # "num":I
    .restart local v10    # "num":I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v5

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 626
    const/4 v8, 0x0

    move v9, v10

    .line 628
    .end local v10    # "num":I
    .restart local v9    # "num":I
    :cond_6e
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_46

    .line 631
    .end local v11    # "playlistname":Ljava/lang/String;
    :cond_72
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_28
.end method

.method private onHandleCreatePlaylist(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 14
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "id"    # I

    .prologue
    const/4 v5, 0x1

    const/4 v9, 0x0

    .line 352
    sget-object v0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onHandleCreatePlaylist Type = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Mode = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " PlaylistName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " PlaylistId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/samsung/library/music/iLog;->v(Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    iget v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListType:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    if-nez v0, :cond_49

    iget v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    const/4 v2, 0x6

    if-ne v0, v2, :cond_6b

    .line 355
    :cond_49
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v1

    .line 356
    .local v1, "a":Landroid/app/Activity;
    iget v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_56

    .line 357
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    .line 359
    :cond_56
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mSelectedListId:[J

    if-eqz v0, :cond_7c

    .line 360
    instance-of v0, v1, Lcom/samsung/musicplus/player/PlayerActivity;

    if-eqz v0, :cond_6c

    .line 361
    new-instance v0, Lcom/samsung/musicplus/util/FileOperationTask$AddToThisPlaylistTask;

    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mSelectedListId:[J

    int-to-long v3, p3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/samsung/musicplus/util/FileOperationTask$AddToThisPlaylistTask;-><init>(Landroid/app/Activity;[JJ)V

    new-array v2, v9, [Ljava/lang/Void;

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/util/FileOperationTask$AddToThisPlaylistTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 374
    .end local v1    # "a":Landroid/app/Activity;
    :cond_6b
    :goto_6b
    return-void

    .line 363
    .restart local v1    # "a":Landroid/app/Activity;
    :cond_6c
    new-instance v0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;

    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mSelectedListId:[J

    int-to-long v3, p3

    move v6, v5

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;-><init>(Landroid/app/Activity;[JJZZLjava/lang/String;)V

    new-array v2, v9, [Ljava/lang/Void;

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_6b

    .line 366
    :cond_7c
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v8

    .line 367
    .local v8, "i":Landroid/content/Intent;
    new-instance v8, Landroid/content/Intent;

    .end local v8    # "i":Landroid/content/Intent;
    const-class v0, Lcom/samsung/musicplus/contents/TrackActivity;

    invoke-direct {v8, v1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 368
    .restart local v8    # "i":Landroid/content/Intent;
    const-string v0, "list_type"

    const v2, 0x20004

    invoke-virtual {v8, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 369
    const-string v0, "keyword"

    int-to-long v2, p3

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 370
    const-string v0, "track_title"

    invoke-virtual {v8, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 371
    invoke-virtual {p0, v8}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->startActivity(Landroid/content/Intent;)V

    goto :goto_6b
.end method

.method private savePlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "playlistId"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x1

    .line 540
    sget-object v4, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "savePlayList name = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " playlistId = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->v(Ljava/lang/String;Ljava/lang/String;)V

    .line 541
    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getPlaylistUri()Landroid/net/Uri;

    move-result-object v2

    .line 542
    .local v2, "uri":Landroid/net/Uri;
    if-nez p3, :cond_58

    .line 543
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3, v7}, Landroid/content/ContentValues;-><init>(I)V

    .line 544
    .local v3, "values":Landroid/content/ContentValues;
    const-string v4, "name"

    invoke-virtual {v3, v4, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    :try_start_33
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v2, v3}, Lcom/sori/shim/S;->ContentResolver_insert(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_3a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_33 .. :try_end_3a} :catch_3b

    .line 565
    :goto_3a
    return-void

    .line 547
    :catch_3b
    move-exception v0

    .line 548
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    sget-object v4, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "savePlayList() IllegalArgumentException-- uri = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_3a

    .line 552
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    .end local v3    # "values":Landroid/content/ContentValues;
    :cond_58
    new-instance v3, Landroid/content/ContentValues;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Landroid/content/ContentValues;-><init>(I)V

    .line 553
    .restart local v3    # "values":Landroid/content/ContentValues;
    const-string v4, "name"

    invoke-virtual {v3, v4, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 554
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/Playlists/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 556
    .local v1, "path":Ljava/lang/String;
    const-string v4, "_data"

    invoke-virtual {v3, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "_id=?"

    new-array v6, v7, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object p3, v6, v7

    invoke-static {v4, v2, v3, v5, v6}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_3a
.end method

.method private setKeyboardBroadcastReceiver()V
    .registers 5

    .prologue
    .line 476
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyboardIntentFilter:Landroid/content/IntentFilter;

    if-nez v2, :cond_12

    .line 477
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyboardIntentFilter:Landroid/content/IntentFilter;

    .line 478
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyboardIntentFilter:Landroid/content/IntentFilter;

    const-string v3, "ResponseAxT9Info"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 481
    :cond_12
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyboardReceiver:Landroid/content/BroadcastReceiver;

    if-nez v2, :cond_1d

    .line 482
    new-instance v2, Lcom/samsung/musicplus/dialog/EditTitleDialog$9;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$9;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyboardReceiver:Landroid/content/BroadcastReceiver;

    .line 490
    :cond_1d
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 491
    .local v0, "a":Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 492
    .local v1, "context":Landroid/content/Context;
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyboardReceiver:Landroid/content/BroadcastReceiver;

    iget-object v3, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyboardIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 493
    return-void
.end method

.method private showProgressDialog()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 650
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingHandler:Landroid/os/Handler;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 651
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 652
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mActivity:Landroid/app/Activity;

    .line 653
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 654
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 655
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    const v1, 0x7f0e0076

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 656
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 657
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mLoadingHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 658
    return-void
.end method


# virtual methods
.method protected getSelectedIds()[J
    .registers 2

    .prologue
    .line 644
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mSelectedListId:[J

    return-object v0
.end method

.method protected initializeView(Landroid/os/Bundle;Landroid/view/View;)V
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;
    .param p2, "parent"    # Landroid/view/View;

    .prologue
    .line 393
    return-void
.end method

.method protected onCancelled()V
    .registers 1

    .prologue
    .line 381
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .registers 10
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ShowToast"
        }
    .end annotation

    .prologue
    const v7, 0x7f0e00ba

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 173
    if-eqz p1, :cond_a

    .line 174
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->onLoadSavedInstanceState(Landroid/os/Bundle;)V

    .line 176
    :cond_a
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 177
    .local v0, "a":Landroid/app/Activity;
    const-string v2, "layout_inflater"

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    .line 179
    .local v1, "inflater":Landroid/view/LayoutInflater;
    const v2, 0x7f040014

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mView:Landroid/view/View;

    .line 180
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mView:Landroid/view/View;

    const v3, 0x7f0a006d

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    .line 182
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mView:Landroid/view/View;

    const v3, 0x7f0a006e

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlaylistListViewLayout:Landroid/widget/LinearLayout;

    .line 183
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mView:Landroid/view/View;

    const v3, 0x7f0a006f

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlayListView:Landroid/widget/ListView;

    .line 185
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mView:Landroid/view/View;

    invoke-virtual {p0, p1, v2}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->initializeView(Landroid/os/Bundle;Landroid/view/View;)V

    .line 186
    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->fillUpPlaylistName()V

    .line 188
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v2

    const-string v3, ""

    invoke-static {v2, v3, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mToast:Landroid/widget/Toast;

    .line 190
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 191
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->requestFocus()Z

    .line 198
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    const-string v3, "inputType=PredictionOff;disableEmoticonInput=true;inputType=filename"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setPrivateImeOptions(Ljava/lang/String;)V

    .line 200
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    new-instance v3, Lcom/samsung/musicplus/dialog/EditTitleDialog$2;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$2;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 231
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    const/4 v3, 0x2

    new-array v3, v3, [Landroid/text/InputFilter;

    iget-object v4, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->filterSpecialChar:Landroid/text/InputFilter;

    aput-object v4, v3, v5

    new-instance v4, Lcom/samsung/musicplus/dialog/EditTitleDialog$3;

    const/16 v5, 0x32

    invoke-direct {v4, p0, v5}, Lcom/samsung/musicplus/dialog/EditTitleDialog$3;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;I)V

    aput-object v4, v3, v6

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 251
    iget v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    const/16 v3, 0x10

    if-ne v2, v3, :cond_c7

    .line 252
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mView:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const v3, 0x7f0e00b2

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/samsung/musicplus/dialog/EditTitleDialog$4;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$4;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    invoke-virtual {v2, v7, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mDialog:Landroid/app/AlertDialog;

    .line 317
    :goto_ba
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    new-instance v3, Lcom/samsung/musicplus/dialog/EditTitleDialog$7;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$7;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 332
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mDialog:Landroid/app/AlertDialog;

    return-object v2

    .line 261
    :cond_c7
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mView:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    iget v3, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    invoke-direct {p0, v3}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getDialogTitleResource(I)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const v3, 0x7f0e00b9

    new-instance v4, Lcom/samsung/musicplus/dialog/EditTitleDialog$6;

    invoke-direct {v4, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$6;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/samsung/musicplus/dialog/EditTitleDialog$5;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$5;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    invoke-virtual {v2, v7, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mDialog:Landroid/app/AlertDialog;

    goto :goto_ba
.end method

.method protected onLoadSavedInstanceState(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 161
    const-string v0, "listType"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListType:I

    .line 162
    const-string v0, "listMode"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    .line 163
    const-string v0, "keyWord"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    .line 164
    const-string v0, "image"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlayListAlbumArt:Landroid/graphics/Bitmap;

    .line 165
    const-string v0, "showKeyboard"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    .line 166
    const-string v0, "isMaxName"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsMaxName:Z

    .line 167
    const-string v0, "selectedId"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mSelectedListId:[J

    .line 168
    return-void
.end method

.method public onPause()V
    .registers 7

    .prologue
    .line 462
    sget-object v2, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onPause() isKeyboardVisible = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mReceiveTime:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x96

    cmp-long v2, v2, v4

    if-gez v2, :cond_2a

    .line 464
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    .line 466
    :cond_2a
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyboardReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v2, :cond_3b

    .line 467
    invoke-virtual {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 468
    .local v0, "a":Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 470
    .local v1, "context":Landroid/content/Context;
    iget-object v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyboardReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 472
    .end local v0    # "a":Landroid/app/Activity;
    .end local v1    # "context":Landroid/content/Context;
    :cond_3b
    invoke-super {p0}, Landroid/app/DialogFragment;->onPause()V

    .line 473
    return-void
.end method

.method public onResume()V
    .registers 5

    .prologue
    .line 428
    sget-object v0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResume() isKeyboardVisible = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isCursorVisible()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 431
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 432
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 433
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 434
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setCursorVisible(Z)V

    .line 436
    :cond_3c
    invoke-direct {p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->setKeyboardBroadcastReceiver()V

    .line 437
    iget-boolean v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    if-eqz v0, :cond_4f

    .line 438
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mView:Landroid/view/View;

    new-instance v1, Lcom/samsung/musicplus/dialog/EditTitleDialog$8;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/dialog/EditTitleDialog$8;-><init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V

    const-wide/16 v2, 0x258

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 457
    :cond_4f
    invoke-super {p0}, Landroid/app/DialogFragment;->onResume()V

    .line 458
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 145
    const-string v0, "listType"

    iget v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListType:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 146
    const-string v0, "listMode"

    iget v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mListMode:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 147
    const-string v0, "keyWord"

    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mKeyWord:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    const-string v0, "image"

    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mPlayListAlbumArt:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 149
    const-string v0, "showKeyboard"

    iget-boolean v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsKeyboardVisible:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 150
    const-string v0, "isMaxName"

    iget-boolean v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mIsMaxName:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 151
    const-string v0, "selectedId"

    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mSelectedListId:[J

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putLongArray(Ljava/lang/String;[J)V

    .line 152
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 153
    return-void
.end method

.method protected setVisibleEditBox(Z)V
    .registers 4
    .param p1, "visible"    # Z

    .prologue
    .line 636
    if-eqz p1, :cond_9

    .line 637
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 641
    :goto_8
    return-void

    .line 639
    :cond_9
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog;->mEditText:Landroid/widget/EditText;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    goto :goto_8
.end method
