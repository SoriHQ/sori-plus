.class Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter;
.source "QueryBrowserFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueryBrowserAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 6
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I
    .param p4, "c"    # Landroid/database/Cursor;
    .param p5, "flags"    # I

    .prologue
    .line 413
    iput-object p1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    .line 414
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 415
    return-void
.end method


# virtual methods
.method protected bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 14
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    const/4 v9, 0x0

    const/16 v8, 0x8

    .line 483
    iget-object v5, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    invoke-static {v5, p3}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$300(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v2

    .line 486
    .local v2, "mimetype":Ljava/lang/String;
    invoke-static {}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$900()Landroid/util/SparseIntArray;

    move-result-object v5

    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/util/SparseIntArray;->get(I)I

    move-result v3

    .line 487
    .local v3, "savedMimeTypeNum":I
    invoke-static {}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$900()Landroid/util/SparseIntArray;

    move-result-object v5

    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    .line 489
    .local v0, "lastItem":I
    iget-object v5, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    invoke-static {v5, v2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$1000(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Ljava/lang/String;)I

    move-result v1

    .line 491
    .local v1, "mimeTypeNum":I
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;

    .line 492
    .local v4, "vh":Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;
    if-ne v3, v1, :cond_74

    .line 493
    iget-object v5, v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleLayout:Landroid/view/View;

    invoke-virtual {v5, v9}, Landroid/view/View;->setVisibility(I)V

    .line 494
    packed-switch v1, :pswitch_data_80

    .line 514
    :goto_39
    :pswitch_39
    if-eqz v0, :cond_7a

    .line 515
    iget-object v5, v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->customDivider:Landroid/widget/RelativeLayout;

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    .line 519
    :goto_40
    return-void

    .line 496
    :pswitch_41
    iget-object v5, v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleText:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    const v7, 0x7f0e0025

    invoke-virtual {v6, v7}, Landroid/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_39

    .line 499
    :pswitch_50
    iget-object v5, v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleText:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    const v7, 0x7f0e0024

    invoke-virtual {v6, v7}, Landroid/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_39

    .line 502
    :pswitch_5f
    iget-object v5, v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleText:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    const v7, 0x7f0e0022

    invoke-virtual {v6, v7}, Landroid/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_39

    .line 505
    :pswitch_6e
    iget-object v5, v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleLayout:Landroid/view/View;

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_39

    .line 511
    :cond_74
    iget-object v5, v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleLayout:Landroid/view/View;

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_39

    .line 517
    :cond_7a
    iget-object v5, v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->customDivider:Landroid/widget/RelativeLayout;

    invoke-virtual {v5, v9}, Landroid/view/View;->setVisibility(I)V

    goto :goto_40

    .line 494
    :pswitch_data_80
    .packed-switch -0x1
        :pswitch_6e
        :pswitch_39
        :pswitch_41
        :pswitch_50
        :pswitch_5f
    .end packed-switch
.end method

.method protected bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 19
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 440
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    invoke-virtual {v12}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getQueryText()Ljava/lang/String;

    move-result-object v7

    .line 441
    .local v7, "queryText":Ljava/lang/String;
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    move-object/from16 v0, p3

    invoke-static {v12, v0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$300(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v3

    .line 443
    .local v3, "mimetype":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;

    .line 444
    .local v11, "vh":Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;
    iget-object v9, v11, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    check-cast v9, Lcom/samsung/musicplus/widget/MatchedTextView;

    .line 445
    .local v9, "tv1":Lcom/samsung/musicplus/widget/MatchedTextView;
    iget-object v10, v11, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    check-cast v10, Lcom/samsung/musicplus/widget/MatchedTextView;

    .line 447
    .local v10, "tv2":Lcom/samsung/musicplus/widget/MatchedTextView;
    const-string v12, "artist"

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_61

    .line 448
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-static {v12, v0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$400(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v2

    .line 449
    .local v2, "displayname":Ljava/lang/String;
    invoke-virtual {v9}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    invoke-static {v9, v12, v2, v7}, Lcom/samsung/musicplus/util/UiUtils;->setTextItem(Lcom/samsung/musicplus/widget/MatchedTextView;Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    const-string v12, "data1"

    move-object/from16 v0, p3

    invoke-interface {v0, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    move-object/from16 v0, p3

    invoke-interface {v0, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 452
    .local v5, "numalbums":I
    const-string v12, "data2"

    move-object/from16 v0, p3

    invoke-interface {v0, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    move-object/from16 v0, p3

    invoke-interface {v0, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 453
    .local v6, "numsongs":I
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    invoke-static {v12}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$500(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;)Z

    move-result v12

    move-object/from16 v0, p2

    invoke-static {v0, v5, v6, v12}, Lcom/samsung/musicplus/util/UiUtils;->makeAlbumsSongsLabel(Landroid/content/Context;IIZ)Ljava/lang/String;

    move-result-object v8

    .line 455
    .local v8, "songs_albums":Ljava/lang/String;
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 472
    .end local v2    # "displayname":Ljava/lang/String;
    .end local v5    # "numalbums":I
    .end local v6    # "numsongs":I
    .end local v8    # "songs_albums":Ljava/lang/String;
    :cond_60
    :goto_60
    return-void

    .line 457
    :cond_61
    const-string v12, "album"

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8c

    .line 458
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-static {v12, v0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$600(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v2

    .line 459
    .restart local v2    # "displayname":Ljava/lang/String;
    invoke-virtual {v9}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    invoke-static {v9, v12, v2, v7}, Lcom/samsung/musicplus/util/UiUtils;->setTextItem(Lcom/samsung/musicplus/widget/MatchedTextView;Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-static {v12, v0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$400(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v2

    .line 462
    invoke-virtual {v10}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    invoke-static {v10, v12, v2, v7}, Lcom/samsung/musicplus/util/UiUtils;->setTextItem(Lcom/samsung/musicplus/widget/MatchedTextView;Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_60

    .line 464
    .end local v2    # "displayname":Ljava/lang/String;
    :cond_8c
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    invoke-static {v12, v3}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$700(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_60

    .line 465
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-static {v12, v0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$800(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v4

    .line 466
    .local v4, "name":Ljava/lang/String;
    invoke-virtual {v9}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    invoke-static {v9, v12, v4, v7}, Lcom/samsung/musicplus/util/UiUtils;->setTextItem(Lcom/samsung/musicplus/widget/MatchedTextView;Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-static {v12, v0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$400(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v2

    .line 469
    .restart local v2    # "displayname":Ljava/lang/String;
    iget-object v12, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->this$0:Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-static {v12, v0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->access$600(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v4

    .line 470
    invoke-virtual {v10}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " - "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v12, v13, v7}, Lcom/samsung/musicplus/util/UiUtils;->setTextItem(Lcom/samsung/musicplus/widget/MatchedTextView;Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_60
.end method

.method protected bindThumbnailView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 8
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 476
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;

    .line 477
    .local v1, "vh":Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;
    iget-object v0, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 478
    .local v0, "iv":Landroid/widget/ImageView;
    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;->getArtKey(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f02002a

    invoke-virtual {p0, p2, v0, v2, v3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->setArtWorkView(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)Z

    .line 479
    return-void
.end method

.method protected getArtKey(Landroid/database/Cursor;)Ljava/lang/Object;
    .registers 6
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 523
    const-string v3, "mime_type"

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 525
    .local v2, "mimetype":Ljava/lang/String;
    const-wide/16 v0, -0x1

    .line 526
    .local v0, "artKey":J
    const-string v3, "album"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 527
    const-string v3, "_id"

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 531
    :goto_1e
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    return-object v3

    .line 529
    :cond_23
    const-string v3, "album_id"

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    goto :goto_1e
.end method

.method protected getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    .registers 3

    .prologue
    .line 435
    new-instance v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;-><init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$1;)V

    return-object v0
.end method

.method protected newOtherView(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 419
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;

    .line 420
    .local v0, "vh":Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;
    const v1, 0x7f0a0056

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleLayout:Landroid/view/View;

    .line 421
    iget-object v1, v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleLayout:Landroid/view/View;

    new-instance v2, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$1;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$1;-><init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 428
    iget-object v1, v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleLayout:Landroid/view/View;

    const v2, 0x7f0a0057

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->titleText:Landroid/widget/TextView;

    .line 429
    const v1, 0x7f0a0091

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter$QueryBrowserViewHolder;->customDivider:Landroid/widget/RelativeLayout;

    .line 430
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 431
    return-void
.end method
