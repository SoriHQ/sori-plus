.class public Lcom/samsung/musicplus/contents/menu/CommonListMenus;
.super Lcom/samsung/musicplus/common/menu/AbstractMusicMenus;
.source "CommonListMenus.java"

# interfaces
.implements Lcom/samsung/musicplus/util/UiUtils$Defs;


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "CommonListMenu"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/samsung/musicplus/common/menu/AbstractMusicMenus;-><init>()V

    return-void
.end method

.method private prepareFavoriteMenu(Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;Landroid/view/Menu;J)V
    .registers 9
    .param p1, "handler"    # Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    .param p2, "menu"    # Landroid/view/Menu;
    .param p3, "selectedId"    # J

    .prologue
    .line 105
    const v3, 0x7f0a011b

    invoke-interface {p2, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 106
    .local v0, "addToFavorite":Landroid/view/MenuItem;
    const v3, 0x7f0a011c

    invoke-interface {p2, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    .line 108
    .local v2, "removeFromFavorite":Landroid/view/MenuItem;
    invoke-interface {p1}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, p3, p4}, Lcom/samsung/musicplus/util/UiUtils;->isFavorite(Landroid/content/Context;J)Z

    move-result v1

    .line 111
    .local v1, "isFavorite":Z
    if-eqz v1, :cond_28

    .line 112
    if-eqz v0, :cond_28

    if-eqz v2, :cond_28

    .line 113
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 114
    const/4 v3, 0x1

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 117
    :cond_28
    return-void
.end method

.method private toggleFavorites(Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;IJ)V
    .registers 11
    .param p1, "handler"    # Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    .param p2, "itemId"    # I
    .param p3, "selectedId"    # J

    .prologue
    const/4 v5, 0x1

    .line 252
    invoke-interface {p1}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 254
    .local v0, "context":Landroid/content/Context;
    invoke-static {v0, p3, p4}, Lcom/samsung/musicplus/util/ListUtils;->getLocalFilePath(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    .line 255
    .local v1, "filePath":Ljava/lang/String;
    const v2, 0x7f0a011b

    if-eq p2, v2, :cond_18

    move v4, v5

    :goto_13
    move-wide v2, p3

    invoke-static/range {v0 .. v5}, Lcom/samsung/musicplus/util/FileOperationTask;->toggleFavorites(Landroid/content/Context;Ljava/lang/String;JZZ)Z

    .line 257
    return-void

    .line 255
    :cond_18
    const/4 v4, 0x0

    goto :goto_13
.end method


# virtual methods
.method public onContextItemSelected(Lcom/samsung/musicplus/common/menu/MusicMenuHandler;Landroid/view/MenuItem;J)Z
    .registers 24
    .param p1, "handler"    # Lcom/samsung/musicplus/common/menu/MusicMenuHandler;
    .param p2, "item"    # Landroid/view/MenuItem;
    .param p3, "selectedId"    # J

    .prologue
    .line 122
    move-object/from16 v0, p1

    instance-of v13, v0, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    if-nez v13, :cond_f

    .line 123
    const-string v13, "CommonListMenu"

    const-string v14, "onContextItemSelected : handler is not instance of CommonListMenuHandler"

    invoke-static {v13, v14}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    const/4 v13, 0x0

    .line 200
    :goto_e
    return v13

    :cond_f
    move-object/from16 v3, p1

    .line 128
    check-cast v3, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    .line 130
    .local v3, "commonHandler":Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    invoke-interface/range {p2 .. p2}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v11

    check-cast v11, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 133
    .local v11, "mi":Landroid/widget/AdapterView$AdapterContextMenuInfo;
    invoke-interface {v3}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getList()I

    move-result v9

    .line 134
    .local v9, "list":I
    invoke-interface {v3}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getFragment()Landroid/app/Fragment;

    move-result-object v5

    .line 135
    .local v5, "fragment":Landroid/app/Fragment;
    invoke-interface {v3}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 139
    .local v4, "context":Landroid/content/Context;
    invoke-static {v9}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v8

    .line 140
    .local v8, "isTrack":Z
    invoke-interface/range {p2 .. p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v13

    packed-switch v13, :pswitch_data_13a

    .line 200
    :goto_30
    :pswitch_30
    const/4 v13, 0x0

    goto :goto_e

    .line 142
    :pswitch_32
    if-eqz v8, :cond_4c

    .line 143
    const/4 v13, 0x1

    new-array v7, v13, [J

    const/4 v13, 0x0

    aput-wide p3, v7, v13

    .line 149
    .local v7, "id":[J
    :goto_3a
    new-instance v13, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;

    array-length v14, v7

    const/4 v15, 0x0

    invoke-direct {v13, v7, v14, v9, v15}, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;-><init>([JIIZ)V

    invoke-virtual {v5}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v14

    const-string v15, "deleteDialog"

    invoke-virtual {v13, v14, v15}, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 151
    const/4 v13, 0x1

    goto :goto_e

    .line 147
    .end local v7    # "id":[J
    :cond_4c
    iget v13, v11, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {v3, v9, v13}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getSongList(II)[J

    move-result-object v7

    .restart local v7    # "id":[J
    goto :goto_3a

    .line 153
    .end local v7    # "id":[J
    :pswitch_53
    new-instance v6, Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    const-class v14, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    invoke-direct {v6, v13, v14}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 154
    .local v6, "i":Landroid/content/Intent;
    iget v13, v11, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {v3, v13}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getAudioId(I)J

    move-result-wide v13

    iget v15, v11, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v13, v14, v15}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->getUriFromPosition(JI)Landroid/net/Uri;

    move-result-object v12

    .line 155
    .local v12, "uri":Landroid/net/Uri;
    if-eqz v12, :cond_7a

    const-string v13, ""

    invoke-virtual {v12}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_99

    .line 156
    :cond_7a
    const-string v13, "CommonListMenu"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "onContextItemSelected-MENU_Details : uri is "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30

    .line 159
    :cond_99
    const-string v13, "uri"

    invoke-virtual {v12}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v13, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 160
    const-string v13, "audio_id"

    iget v14, v11, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {v3, v14}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getAudioId(I)J

    move-result-wide v14

    invoke-virtual {v6, v13, v14, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 161
    invoke-virtual {v4, v6}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 162
    const/4 v13, 0x1

    goto/16 :goto_e

    .line 164
    .end local v6    # "i":Landroid/content/Intent;
    .end local v12    # "uri":Landroid/net/Uri;
    :pswitch_b3
    sget-boolean v13, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_1:Z

    if-eqz v13, :cond_d1

    .line 165
    new-instance v6, Landroid/content/Intent;

    const-class v13, Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-direct {v6, v4, v13}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 169
    .restart local v6    # "i":Landroid/content/Intent;
    :goto_be
    sget-object v13, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    move-wide/from16 v0, p3

    invoke-static {v13, v0, v1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v12

    .line 173
    .restart local v12    # "uri":Landroid/net/Uri;
    const-string v13, "extra_uri"

    invoke-virtual {v6, v13, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 174
    invoke-virtual {v4, v6}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 175
    const/4 v13, 0x1

    goto/16 :goto_e

    .line 167
    .end local v6    # "i":Landroid/content/Intent;
    .end local v12    # "uri":Landroid/net/Uri;
    :cond_d1
    new-instance v6, Landroid/content/Intent;

    const-string v13, "com.sec.android.music.intent.action.LAUNCH_SET_AS"

    invoke-direct {v6, v13}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .restart local v6    # "i":Landroid/content/Intent;
    goto :goto_be

    .line 177
    .end local v6    # "i":Landroid/content/Intent;
    :pswitch_d9
    if-eqz v8, :cond_eb

    .line 178
    const/4 v13, 0x1

    new-array v7, v13, [J

    const/4 v13, 0x0

    aput-wide p3, v7, v13

    .line 184
    .restart local v7    # "id":[J
    :goto_e1
    const/4 v13, 0x2

    const/4 v14, 0x2

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v13, v14, v7}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->launchSelector(Landroid/content/Context;II[J)V

    .line 186
    const/4 v13, 0x1

    goto/16 :goto_e

    .line 182
    .end local v7    # "id":[J
    :cond_eb
    iget v13, v11, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {v3, v9, v13}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getSongList(II)[J

    move-result-object v7

    .restart local v7    # "id":[J
    goto :goto_e1

    .line 188
    .end local v7    # "id":[J
    :pswitch_f2
    const v13, 0x7f0a011b

    move-object/from16 v0, p0

    move-wide/from16 v1, p3

    invoke-direct {v0, v3, v13, v1, v2}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->toggleFavorites(Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;IJ)V

    .line 189
    const/4 v13, 0x1

    goto/16 :goto_e

    .line 191
    :pswitch_ff
    const v13, 0x7f0a011c

    move-object/from16 v0, p0

    move-wide/from16 v1, p3

    invoke-direct {v0, v3, v13, v1, v2}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->toggleFavorites(Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;IJ)V

    .line 192
    const/4 v13, 0x1

    goto/16 :goto_e

    .line 194
    :pswitch_10c
    iget-wide v13, v11, Landroid/widget/AdapterView$AdapterContextMenuInfo;->id:J

    invoke-static {v13, v14}, Lcom/samsung/musicplus/util/ServiceUtils;->removeTrack(J)I

    .line 195
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const v14, 0x7f0f0013

    const/4 v15, 0x1

    const/16 v16, 0x1

    move/from16 v0, v16

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    const/16 v18, 0x1

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    aput-object v18, v16, v17

    invoke-virtual/range {v13 .. v16}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 197
    .local v10, "message":Ljava/lang/String;
    const/4 v13, 0x0

    invoke-static {v4, v10, v13}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v13

    invoke-virtual {v13}, Landroid/widget/Toast;->show()V

    goto/16 :goto_30

    .line 140
    nop

    :pswitch_data_13a
    .packed-switch 0x7f0a0115
        :pswitch_d9
        :pswitch_30
        :pswitch_10c
        :pswitch_32
        :pswitch_30
        :pswitch_b3
        :pswitch_f2
        :pswitch_ff
        :pswitch_53
    .end packed-switch
.end method

.method public onCreateContextMenu(Lcom/samsung/musicplus/common/menu/MusicMenuHandler;Landroid/view/MenuInflater;Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;J)V
    .registers 15
    .param p1, "handler"    # Lcom/samsung/musicplus/common/menu/MusicMenuHandler;
    .param p2, "inflater"    # Landroid/view/MenuInflater;
    .param p3, "menu"    # Landroid/view/ContextMenu;
    .param p4, "v"    # Landroid/view/View;
    .param p5, "menuInfo"    # Landroid/view/ContextMenu$ContextMenuInfo;
    .param p6, "selectedId"    # J

    .prologue
    .line 49
    invoke-interface {p1}, Lcom/samsung/musicplus/common/menu/MusicMenuHandler;->getFragment()Landroid/app/Fragment;

    move-result-object v6

    .line 50
    .local v6, "f":Landroid/app/Fragment;
    instance-of v0, v6, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;

    if-eqz v0, :cond_16

    invoke-virtual {p0, p6, p7}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->checkValidContextItem(J)Z

    move-result v0

    if-nez v0, :cond_16

    .line 51
    const-string v0, "CommonListMenu"

    const-string v2, "onCreateContextMenu : selected id is negative."

    invoke-static {v0, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    .end local p5    # "menuInfo":Landroid/view/ContextMenu$ContextMenuInfo;
    :goto_15
    return-void

    .line 55
    .restart local p5    # "menuInfo":Landroid/view/ContextMenu$ContextMenuInfo;
    :cond_16
    move-wide v3, p6

    .line 57
    .local v3, "selectedItemId":J
    instance-of v0, p1, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    if-nez v0, :cond_23

    .line 58
    const-string v0, "CommonListMenu"

    const-string v2, "onCreateContextMenu : handler is not instanceof CommListMenu"

    invoke-static {v0, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    :cond_23
    move-object v1, p1

    .line 62
    check-cast v1, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    .line 64
    .local v1, "commonMenuHanlder":Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    invoke-virtual {p0, p2, p3}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->onInflateContextMenu(Landroid/view/MenuInflater;Landroid/view/ContextMenu;)V

    .line 66
    check-cast p5, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .end local p5    # "menuInfo":Landroid/view/ContextMenu$ContextMenuInfo;
    iget v5, p5, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    .line 67
    .local v5, "position":I
    invoke-interface {v1, v5}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getTitleString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0}, Landroid/view/ContextMenu;->setHeaderTitle(Ljava/lang/CharSequence;)Landroid/view/ContextMenu;

    move-object v0, p0

    move-object v2, p3

    .line 68
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->prepareContextMenu(Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;Landroid/view/Menu;JI)V

    goto :goto_15
.end method

.method public onCreateOptionsMenu(Landroid/view/MenuInflater;Landroid/view/Menu;)V
    .registers 4
    .param p1, "inflater"    # Landroid/view/MenuInflater;
    .param p2, "menu"    # Landroid/view/Menu;

    .prologue
    .line 205
    const v0, 0x7f120004

    invoke-virtual {p1, v0, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 206
    return-void
.end method

.method protected onInflateContextMenu(Landroid/view/MenuInflater;Landroid/view/ContextMenu;)V
    .registers 4
    .param p1, "inflater"    # Landroid/view/MenuInflater;
    .param p2, "menu"    # Landroid/view/ContextMenu;

    .prologue
    .line 79
    const v0, 0x7f120003

    invoke-virtual {p1, v0, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 80
    return-void
.end method

.method public onOptionsItemSelected(Lcom/samsung/musicplus/common/menu/MusicMenuHandler;Landroid/view/MenuItem;)Z
    .registers 11
    .param p1, "handler"    # Lcom/samsung/musicplus/common/menu/MusicMenuHandler;
    .param p2, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v5, 0x0

    .line 230
    instance-of v6, p1, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    if-nez v6, :cond_d

    .line 231
    const-string v6, "CommonListMenu"

    const-string v7, "onOptionsItemSelected : handler is not instanceof CommListMenu"

    invoke-static {v6, v7}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    :goto_c
    return v5

    :cond_d
    move-object v0, p1

    .line 235
    check-cast v0, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    .line 236
    .local v0, "commonMenuHanlder":Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    invoke-interface {v0}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 237
    .local v1, "context":Landroid/content/Context;
    invoke-interface {v0}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getList()I

    move-result v4

    .line 238
    .local v4, "list":I
    invoke-interface {v0}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getKey()Ljava/lang/String;

    move-result-object v3

    .line 240
    .local v3, "key":Ljava/lang/String;
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v6

    packed-switch v6, :pswitch_data_34

    goto :goto_c

    .line 242
    :pswitch_24
    invoke-interface {p1}, Lcom/samsung/musicplus/common/menu/MusicMenuHandler;->getFragment()Landroid/app/Fragment;

    move-result-object v2

    .line 243
    .local v2, "f":Landroid/app/Fragment;
    instance-of v5, v2, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;

    if-eqz v5, :cond_31

    .line 244
    check-cast v2, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;

    .end local v2    # "f":Landroid/app/Fragment;
    invoke-virtual {v2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->startActionMode()V

    .line 246
    :cond_31
    const/4 v5, 0x1

    goto :goto_c

    .line 240
    nop

    :pswitch_data_34
    .packed-switch 0x7f0a0118
        :pswitch_24
    .end packed-switch
.end method

.method public onPrepareOptionsMenu(Lcom/samsung/musicplus/common/menu/MusicMenuHandler;Landroid/view/Menu;)V
    .registers 8
    .param p1, "handler"    # Lcom/samsung/musicplus/common/menu/MusicMenuHandler;
    .param p2, "menu"    # Landroid/view/Menu;

    .prologue
    .line 210
    instance-of v4, p1, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    if-eqz v4, :cond_25

    move-object v3, p1

    .line 211
    check-cast v3, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;

    .line 212
    .local v3, "listOptionHandler":Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    invoke-interface {v3}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 213
    .local v0, "context":Landroid/content/Context;
    invoke-interface {v3}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getList()I

    move-result v2

    .line 215
    .local v2, "list":I
    const v4, 0x7f0a0118

    invoke-interface {p2, v4}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 216
    .local v1, "delete":Landroid/view/MenuItem;
    if-eqz v1, :cond_22

    .line 217
    invoke-interface {v3}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getListItemCount()I

    move-result v4

    if-lez v4, :cond_26

    .line 218
    const/4 v4, 0x1

    invoke-interface {v1, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 223
    :cond_22
    :goto_22
    invoke-interface {v3, p2}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->handlePrepareOptionMenu(Landroid/view/Menu;)V

    .line 225
    .end local v0    # "context":Landroid/content/Context;
    .end local v1    # "delete":Landroid/view/MenuItem;
    .end local v2    # "list":I
    .end local v3    # "listOptionHandler":Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    :cond_25
    return-void

    .line 220
    .restart local v0    # "context":Landroid/content/Context;
    .restart local v1    # "delete":Landroid/view/MenuItem;
    .restart local v2    # "list":I
    .restart local v3    # "listOptionHandler":Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    :cond_26
    const/4 v4, 0x0

    invoke-interface {v1, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_22
.end method

.method protected prepareContextMenu(Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;Landroid/view/Menu;JI)V
    .registers 11
    .param p1, "handler"    # Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;
    .param p2, "menu"    # Landroid/view/Menu;
    .param p3, "itemId"    # J
    .param p5, "position"    # I

    .prologue
    const/4 v4, 0x0

    .line 84
    const v3, 0x7f0a011d

    invoke-interface {p2, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 85
    .local v1, "detail":Landroid/view/MenuItem;
    const v3, 0x7f0a011a

    invoke-interface {p2, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    .line 86
    .local v2, "setAs":Landroid/view/MenuItem;
    const v3, 0x7f0a011b

    invoke-interface {p2, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 88
    .local v0, "addToFavorite":Landroid/view/MenuItem;
    invoke-interface {p1}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->getList()I

    move-result v3

    invoke-static {v3}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 89
    if-eqz v1, :cond_25

    .line 90
    invoke-interface {v1, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 92
    :cond_25
    if-eqz v2, :cond_2a

    .line 93
    invoke-interface {v2, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 95
    :cond_2a
    if-eqz v0, :cond_2f

    .line 96
    invoke-interface {v0, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 101
    :cond_2f
    :goto_2f
    invoke-interface {p1, p2, p3, p4, p5}, Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;->handlePrepareContextMenu(Landroid/view/Menu;JI)V

    .line 102
    return-void

    .line 99
    :cond_33
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;->prepareFavoriteMenu(Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;Landroid/view/Menu;J)V

    goto :goto_2f
.end method
