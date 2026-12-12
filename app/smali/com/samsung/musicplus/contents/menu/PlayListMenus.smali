.class public Lcom/samsung/musicplus/contents/menu/PlayListMenus;
.super Lcom/samsung/musicplus/contents/menu/CommonListMenus;
.source "PlayListMenus.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "PlayListMenu"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 26
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;-><init>()V

    return-void
.end method


# virtual methods
.method public onContextItemSelected(Lcom/samsung/musicplus/common/menu/MusicMenuHandler;Landroid/view/MenuItem;J)Z
    .registers 20
    .param p1, "handler"    # Lcom/samsung/musicplus/common/menu/MusicMenuHandler;
    .param p2, "item"    # Landroid/view/MenuItem;
    .param p3, "selectedId"    # J

    .prologue
    .line 103
    move-object/from16 v0, p1

    instance-of v2, v0, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    if-nez v2, :cond_f

    .line 104
    const-string v2, "PlayListMenu"

    const-string v6, "onContextItemSelected : handler is not instance of CommonListMenuHandler"

    invoke-static {v2, v6}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    const/4 v2, 0x0

    .line 133
    :goto_e
    return v2

    :cond_f
    move-object/from16 v11, p1

    .line 109
    check-cast v11, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    .line 111
    .local v11, "commonHandler":Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    invoke-interface/range {p2 .. p2}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v13

    check-cast v13, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 112
    .local v13, "mi":Landroid/widget/AdapterView$AdapterContextMenuInfo;
    invoke-interface {v11}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getFragment()Landroid/app/Fragment;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    .line 113
    .local v3, "a":Landroid/app/Activity;
    iget v14, v13, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    .line 114
    .local v14, "position":I
    invoke-interface {v11, v14}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getKeyWord(I)Ljava/lang/String;

    move-result-object v12

    .line 115
    .local v12, "key":Ljava/lang/String;
    invoke-interface/range {p2 .. p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v2

    packed-switch v2, :pswitch_data_84

    .line 133
    invoke-super/range {p0 .. p4}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->onContextItemSelected(Lcom/samsung/musicplus/common/menu/MusicMenuHandler;Landroid/view/MenuItem;J)Z

    move-result v2

    goto :goto_e

    .line 117
    :pswitch_33
    new-instance v2, Lcom/samsung/musicplus/util/FileOperationTask$DeletePlaylistTask;

    const/4 v6, 0x0

    move-wide/from16 v0, p3

    invoke-direct {v2, v3, v0, v1, v6}, Lcom/samsung/musicplus/util/FileOperationTask$DeletePlaylistTask;-><init>(Landroid/app/Activity;JZ)V

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Void;

    invoke-virtual {v2, v6}, Lcom/samsung/musicplus/util/FileOperationTask$DeletePlaylistTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 118
    const/4 v2, 0x1

    goto :goto_e

    .line 120
    :pswitch_43
    const-wide/16 v4, -0x1

    .line 121
    .local v4, "plid":J
    if-eqz v11, :cond_59

    invoke-interface {v11}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getKey()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_59

    .line 122
    invoke-interface {v11}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 124
    :cond_59
    new-instance v2, Lcom/samsung/musicplus/util/FileOperationTask$RemoveTask;

    iget-wide v6, v13, Landroid/widget/AdapterView$AdapterContextMenuInfo;->id:J

    int-to-long v8, v14

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v10}, Lcom/samsung/musicplus/util/FileOperationTask$RemoveTask;-><init>(Landroid/app/Activity;JJJZ)V

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Void;

    invoke-virtual {v2, v6}, Lcom/samsung/musicplus/util/FileOperationTask$RemoveTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 126
    const/4 v2, 0x1

    goto :goto_e

    .line 128
    .end local v4    # "plid":J
    :pswitch_6a
    new-instance v2, Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-interface {v11}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getList()I

    move-result v6

    const/16 v7, 0x9

    invoke-direct {v2, v6, v7, v12}, Lcom/samsung/musicplus/dialog/EditTitleDialog;-><init>(IILjava/lang/String;)V

    invoke-interface {v11}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getFragment()Landroid/app/Fragment;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v6

    const-string v7, "edit_title"

    invoke-virtual {v2, v6, v7}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 130
    const/4 v2, 0x1

    goto :goto_e

    .line 115
    :pswitch_data_84
    .packed-switch 0x7f0a0116
        :pswitch_6a
        :pswitch_43
        :pswitch_33
    .end packed-switch
.end method

.method public onCreateOptionsMenu(Landroid/view/MenuInflater;Landroid/view/Menu;)V
    .registers 4
    .param p1, "inflater"    # Landroid/view/MenuInflater;
    .param p2, "menu"    # Landroid/view/Menu;

    .prologue
    .line 32
    const v0, 0x7f120009

    invoke-virtual {p1, v0, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 33
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->onCreateOptionsMenu(Landroid/view/MenuInflater;Landroid/view/Menu;)V

    .line 34
    return-void
.end method

.method protected onInflateContextMenu(Landroid/view/MenuInflater;Landroid/view/ContextMenu;)V
    .registers 4
    .param p1, "inflater"    # Landroid/view/MenuInflater;
    .param p2, "menu"    # Landroid/view/ContextMenu;

    .prologue
    .line 97
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->onInflateContextMenu(Landroid/view/MenuInflater;Landroid/view/ContextMenu;)V

    .line 98
    const v0, 0x7f120005

    invoke-virtual {p1, v0, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 99
    return-void
.end method

.method public onOptionsItemSelected(Lcom/samsung/musicplus/common/menu/MusicMenuHandler;Landroid/view/MenuItem;)Z
    .registers 20
    .param p1, "handler"    # Lcom/samsung/musicplus/common/menu/MusicMenuHandler;
    .param p2, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 39
    move-object/from16 v0, p1

    instance-of v1, v0, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    if-nez v1, :cond_f

    .line 40
    const-string v1, "PlayListMenu"

    const-string v3, "onOptionsItemSelected : handler is not instance of common list menu"

    invoke-static {v1, v3}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    const/4 v1, 0x0

    .line 92
    :goto_e
    return v1

    :cond_f
    move-object/from16 v10, p1

    .line 44
    check-cast v10, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    .line 45
    .local v10, "commonMenuHanlder":Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    invoke-interface {v10}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getContext()Landroid/content/Context;

    move-result-object v11

    .line 46
    .local v11, "context":Landroid/content/Context;
    invoke-interface {v10}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getList()I

    move-result v14

    .line 47
    .local v14, "list":I
    invoke-interface {v10}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getKey()Ljava/lang/String;

    move-result-object v7

    .line 48
    .local v7, "key":Ljava/lang/String;
    invoke-interface {v10}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getFragment()Landroid/app/Fragment;

    move-result-object v13

    .line 50
    .local v13, "fragment":Landroid/app/Fragment;
    invoke-interface/range {p2 .. p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    sparse-switch v1, :sswitch_data_b6

    .line 92
    invoke-super/range {p0 .. p2}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->onOptionsItemSelected(Lcom/samsung/musicplus/common/menu/MusicMenuHandler;Landroid/view/MenuItem;)Z

    move-result v1

    goto :goto_e

    .line 53
    :sswitch_2f
    invoke-interface/range {p1 .. p1}, Lcom/samsung/musicplus/common/menu/MusicMenuHandler;->getFragment()Landroid/app/Fragment;

    move-result-object v12

    .line 54
    .local v12, "f":Landroid/app/Fragment;
    instance-of v1, v12, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;

    if-eqz v1, :cond_3c

    .line 55
    check-cast v12, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;

    .end local v12    # "f":Landroid/app/Fragment;
    invoke-virtual {v12}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->startActionMode()V

    .line 57
    :cond_3c
    const/4 v1, 0x1

    goto :goto_e

    .line 59
    :sswitch_3e
    invoke-virtual {v13}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    invoke-static {v11, v14, v1}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->makePlaylist(Landroid/content/Context;ILandroid/app/FragmentManager;)V

    .line 60
    const/4 v1, 0x1

    goto :goto_e

    .line 62
    :sswitch_47
    invoke-interface {v10}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getQueryArgs()Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    move-result-object v15

    .line 64
    .local v15, "queryArgs":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    const/4 v9, 0x0

    .line 66
    .local v9, "c":Landroid/database/Cursor;
    :try_start_4c
    invoke-virtual {v13}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, v15, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    iget-object v3, v15, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->projection:[Ljava/lang/String;

    iget-object v4, v15, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    iget-object v5, v15, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    iget-object v6, v15, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 71
    invoke-static {v9}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J
    :try_end_65
    .catchall {:try_start_4c .. :try_end_65} :catchall_7e

    move-result-object v16

    .line 73
    .local v16, "songList":[J
    if-eqz v9, :cond_6b

    .line 74
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 77
    :cond_6b
    new-instance v1, Lcom/samsung/musicplus/dialog/EditTitleDialog;

    const/4 v3, 0x7

    move-object/from16 v0, v16

    invoke-direct {v1, v14, v3, v0}, Lcom/samsung/musicplus/dialog/EditTitleDialog;-><init>(II[J)V

    invoke-virtual {v13}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v3

    const-string v6, "edit_title"

    invoke-virtual {v1, v3, v6}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 79
    const/4 v1, 0x1

    goto :goto_e

    .line 73
    .end local v16    # "songList":[J
    :catchall_7e
    move-exception v1

    if-eqz v9, :cond_84

    .line 74
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    :cond_84
    throw v1

    .line 81
    .end local v9    # "c":Landroid/database/Cursor;
    .end local v15    # "queryArgs":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    :sswitch_85
    new-instance v1, Lcom/samsung/musicplus/dialog/EditTitleDialog;

    const/16 v3, 0x8

    invoke-direct {v1, v14, v3, v7}, Lcom/samsung/musicplus/dialog/EditTitleDialog;-><init>(IILjava/lang/String;)V

    invoke-virtual {v13}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v3

    const-string v6, "edit_title"

    invoke-virtual {v1, v3, v6}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 83
    const/4 v1, 0x1

    goto/16 :goto_e

    .line 85
    :sswitch_98
    invoke-virtual {v13}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    .line 86
    .local v2, "a":Landroid/app/Activity;
    invoke-static {v7}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 87
    .local v4, "plid":J
    new-instance v1, Lcom/samsung/musicplus/util/FileOperationTask$ReorderTask;

    const/4 v3, 0x0

    const/4 v8, 0x1

    move v6, v14

    invoke-direct/range {v1 .. v8}, Lcom/samsung/musicplus/util/FileOperationTask$ReorderTask;-><init>(Landroid/app/Activity;ZJILjava/lang/String;Z)V

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Void;

    invoke-virtual {v1, v3}, Lcom/samsung/musicplus/util/FileOperationTask$ReorderTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 88
    const/4 v1, 0x1

    goto/16 :goto_e

    .line 50
    nop

    :sswitch_data_b6
    .sparse-switch
        0x7f0a0116 -> :sswitch_85
        0x7f0a0117 -> :sswitch_2f
        0x7f0a0118 -> :sswitch_2f
        0x7f0a012e -> :sswitch_3e
        0x7f0a0130 -> :sswitch_47
        0x7f0a0131 -> :sswitch_98
    .end sparse-switch
.end method
