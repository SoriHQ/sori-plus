.class public Lcom/samsung/musicplus/dialog/DeleteDialogFragment;
.super Landroid/app/DialogFragment;
.source "DeleteDialogFragment.java"


# static fields
.field public static final EXTRA_FINISH:Ljava/lang/String; = "need_finish"

.field public static final EXTRA_LIST_TYPE:Ljava/lang/String; = "list_type"

.field public static final EXTRA_SELECTED:Ljava/lang/String; = "selected_id"

.field public static final EXTRA_TOTAL_COUNT:Ljava/lang/String; = "total_count"


# instance fields
.field private mCount:I

.field private mFinish:Z

.field private mList:[J

.field private mListType:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    .line 42
    return-void
.end method

.method public constructor <init>([JIIZ)V
    .registers 5
    .param p1, "list"    # [J
    .param p2, "count"    # I
    .param p3, "listType"    # I
    .param p4, "finish"    # Z

    .prologue
    .line 34
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mList:[J

    .line 36
    iput p2, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mCount:I

    .line 37
    iput p3, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mListType:I

    .line 38
    iput-boolean p4, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mFinish:Z

    .line 39
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/dialog/DeleteDialogFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/DeleteDialogFragment;

    .prologue
    .line 16
    iget v0, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mListType:I

    return v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/dialog/DeleteDialogFragment;)[J
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/DeleteDialogFragment;

    .prologue
    .line 16
    iget-object v0, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mList:[J

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/dialog/DeleteDialogFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/DeleteDialogFragment;

    .prologue
    .line 16
    iget v0, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mCount:I

    return v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/dialog/DeleteDialogFragment;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/dialog/DeleteDialogFragment;

    .prologue
    .line 16
    iget-boolean v0, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mFinish:Z

    return v0
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .registers 11
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 55
    if-eqz p1, :cond_22

    .line 56
    const-string v4, "selected_id"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mList:[J

    .line 57
    const-string v4, "total_count"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mCount:I

    .line 58
    const-string v4, "list_type"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mListType:I

    .line 59
    const-string v4, "need_finish"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mFinish:Z

    .line 62
    :cond_22
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 63
    .local v0, "a":Landroid/app/Activity;
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 64
    .local v1, "builder":Landroid/app/AlertDialog$Builder;
    const v4, 0x7f0e000f

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 66
    const v3, 0x7f0f0001

    .line 67
    .local v3, "messageId":I
    iget v4, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mListType:I

    invoke-static {v4}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v2

    .line 69
    .local v2, "isTrack":Z
    if-eqz v2, :cond_73

    .line 70
    const v3, 0x7f0f0001

    .line 94
    :goto_3f
    invoke-virtual {v0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget v5, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mCount:I

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    iget v8, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mCount:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 96
    const v4, 0x7f0e00b9

    new-instance v5, Lcom/samsung/musicplus/dialog/DeleteDialogFragment$1;

    invoke-direct {v5, p0, v0, v2}, Lcom/samsung/musicplus/dialog/DeleteDialogFragment$1;-><init>(Lcom/samsung/musicplus/dialog/DeleteDialogFragment;Landroid/app/Activity;Z)V

    invoke-virtual {v1, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 107
    const v4, 0x7f0e00ba

    new-instance v5, Lcom/samsung/musicplus/dialog/DeleteDialogFragment$2;

    invoke-direct {v5, p0}, Lcom/samsung/musicplus/dialog/DeleteDialogFragment$2;-><init>(Lcom/samsung/musicplus/dialog/DeleteDialogFragment;)V

    invoke-virtual {v1, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 114
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    return-object v4

    .line 71
    :cond_73
    iget v4, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mListType:I

    invoke-static {v4}, Lcom/samsung/musicplus/util/ListUtils;->isPlaylistTabContent(I)Z

    move-result v4

    if-eqz v4, :cond_7f

    .line 72
    const v3, 0x7f0f0002

    goto :goto_3f

    .line 74
    :cond_7f
    iget v4, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mListType:I

    invoke-static {v4}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result v4

    packed-switch v4, :pswitch_data_9e

    :pswitch_88
    goto :goto_3f

    .line 76
    :pswitch_89
    const v3, 0x7f0f0003

    .line 77
    goto :goto_3f

    .line 79
    :pswitch_8d
    const v3, 0x7f0f0004

    .line 80
    goto :goto_3f

    .line 82
    :pswitch_91
    const v3, 0x7f0f0005

    .line 83
    goto :goto_3f

    .line 85
    :pswitch_95
    const v3, 0x7f0f0006

    .line 86
    goto :goto_3f

    .line 88
    :pswitch_99
    const v3, 0x7f0f0007

    .line 89
    goto :goto_3f

    .line 74
    nop

    :pswitch_data_9e
    .packed-switch 0x10002
        :pswitch_89
        :pswitch_8d
        :pswitch_88
        :pswitch_88
        :pswitch_95
        :pswitch_91
        :pswitch_99
    .end packed-switch
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 46
    const-string v0, "selected_id"

    iget-object v1, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mList:[J

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putLongArray(Ljava/lang/String;[J)V

    .line 47
    const-string v0, "total_count"

    iget v1, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mCount:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 48
    const-string v0, "list_type"

    iget v1, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mListType:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 49
    const-string v0, "need_finish"

    iget-boolean v1, p0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->mFinish:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 50
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 51
    return-void
.end method
