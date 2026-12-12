.class public Lcom/samsung/musicplus/contents/ContentsFragmentFactory;
.super Ljava/lang/Object;
.source "ContentsFragmentFactory.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getContentsFragment(I)Landroid/app/Fragment;
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 56
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->isEasyMode(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 58
    invoke-static {p0}, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;->getEasyModeFragment(I)Landroid/app/Fragment;

    move-result-object v0

    .line 60
    :goto_a
    return-object v0

    :cond_b
    invoke-static {p0}, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;->getNormalContentsFragment(I)Landroid/app/Fragment;

    move-result-object v0

    goto :goto_a
.end method

.method private static getEasyModeFragment(I)Landroid/app/Fragment;
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 71
    const/4 v0, 0x0

    .line 72
    .local v0, "fg":Landroid/app/Fragment;
    sparse-switch p0, :sswitch_data_1e

    .line 91
    :goto_4
    return-object v0

    .line 74
    :sswitch_5
    new-instance v0, Lcom/samsung/musicplus/contents/normal/AllListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/AllListFragment;-><init>()V

    .line 75
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 78
    :sswitch_b
    new-instance v0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;-><init>()V

    .line 79
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 82
    :sswitch_11
    new-instance v0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;-><init>()V

    .line 83
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 86
    :sswitch_17
    new-instance v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;-><init>()V

    .line 87
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 72
    nop

    :sswitch_data_1e
    .sparse-switch
        0x10002 -> :sswitch_11
        0x10003 -> :sswitch_17
        0x10004 -> :sswitch_b
        0x20001 -> :sswitch_5
        0x20002 -> :sswitch_11
        0x20003 -> :sswitch_17
        0x20004 -> :sswitch_b
    .end sparse-switch
.end method

.method public static getNewInstance(ILjava/lang/String;)Landroid/app/Fragment;
    .registers 4
    .param p0, "list"    # I
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 43
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 44
    .local v0, "data":Landroid/os/Bundle;
    invoke-static {v0, p0, p1}, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;->setFragmentData(Landroid/os/Bundle;ILjava/lang/String;)Landroid/app/Fragment;

    move-result-object v1

    return-object v1
.end method

.method private static getNormalContentsFragment(I)Landroid/app/Fragment;
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 101
    const/4 v0, 0x0

    .line 102
    .local v0, "fg":Landroid/app/Fragment;
    sparse-switch p0, :sswitch_data_36

    .line 136
    :goto_4
    return-object v0

    .line 104
    :sswitch_5
    new-instance v0, Lcom/samsung/musicplus/contents/normal/AllListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/AllListFragment;-><init>()V

    .line 105
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 108
    :sswitch_b
    new-instance v0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;-><init>()V

    .line 109
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 112
    :sswitch_11
    new-instance v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;-><init>()V

    .line 113
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 116
    :sswitch_17
    new-instance v0, Lcom/samsung/musicplus/contents/normal/FolderListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/FolderListFragment;-><init>()V

    .line 117
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 120
    :sswitch_1d
    new-instance v0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;-><init>()V

    .line 121
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 124
    :sswitch_23
    new-instance v0, Lcom/samsung/musicplus/contents/normal/GenreListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/GenreListFragment;-><init>()V

    .line 125
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 128
    :sswitch_29
    new-instance v0, Lcom/samsung/musicplus/contents/normal/ComposerListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/normal/ComposerListFragment;-><init>()V

    .line 129
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 131
    :sswitch_2f
    new-instance v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-direct {v0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;-><init>()V

    .line 132
    .restart local v0    # "fg":Landroid/app/Fragment;
    goto :goto_4

    .line 102
    nop

    :sswitch_data_36
    .sparse-switch
        0x10002 -> :sswitch_b
        0x10003 -> :sswitch_11
        0x10004 -> :sswitch_1d
        0x10006 -> :sswitch_23
        0x10007 -> :sswitch_17
        0x10008 -> :sswitch_29
        0x20001 -> :sswitch_5
        0x20002 -> :sswitch_b
        0x20003 -> :sswitch_11
        0x20004 -> :sswitch_1d
        0x20006 -> :sswitch_23
        0x20007 -> :sswitch_17
        0x20008 -> :sswitch_29
        0x20024 -> :sswitch_2f
    .end sparse-switch
.end method

.method private static setFragmentData(Landroid/os/Bundle;ILjava/lang/String;)Landroid/app/Fragment;
    .registers 5
    .param p0, "data"    # Landroid/os/Bundle;
    .param p1, "list"    # I
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    .line 48
    const-string v1, "list"

    invoke-virtual {p0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 49
    const-string v1, "key"

    invoke-virtual {p0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    invoke-static {p1}, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;->getContentsFragment(I)Landroid/app/Fragment;

    move-result-object v0

    .line 51
    .local v0, "fg":Landroid/app/Fragment;
    invoke-virtual {v0, p0}, Landroid/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 52
    return-object v0
.end method
