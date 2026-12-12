.class Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter;
.source "PlayListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/normal/PlayListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PlayListTabAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/contents/normal/PlayListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 6
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I
    .param p4, "c"    # Landroid/database/Cursor;
    .param p5, "flags"    # I

    .prologue
    .line 560
    iput-object p1, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .line 561
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 562
    return-void
.end method

.method private bindPlaylistItemView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 14
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    const/16 v4, 0x8

    const/4 v9, 0x0

    .line 654
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;

    .line 655
    .local v8, "vh":Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text1:Landroid/widget/TextView;

    iget v1, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->mText1Index:I

    invoke-interface {p3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 656
    const v0, 0x7f0a0089

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->customDivider:Landroid/widget/RelativeLayout;

    .line 657
    const-wide/16 v0, -0x10

    invoke-interface {p3, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_74

    .line 658
    iget-object v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->access$400(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I

    move-result v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 659
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->thumbnail:Landroid/widget/ImageView;

    const v1, 0x7f020022

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 663
    :goto_3d
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 664
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text3:Landroid/widget/TextView;

    if-eqz v0, :cond_4b

    .line 665
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text3:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 667
    :cond_4b
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->duration:Landroid/widget/TextView;

    if-eqz v0, :cond_54

    .line 668
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->duration:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 690
    :cond_54
    :goto_54
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->customDivider:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_6a

    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->access$500(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)[I

    move-result-object v1

    array-length v1, v1

    if-eq v0, v1, :cond_6a

    .line 691
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->customDivider:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v9}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 693
    :cond_6a
    return-void

    .line 661
    :cond_6b
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->thumbnail:Landroid/widget/ImageView;

    const v1, 0x7f020021

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_3d

    .line 671
    :cond_74
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 672
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text3:Landroid/widget/TextView;

    if-eqz v0, :cond_82

    .line 673
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text3:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 675
    :cond_82
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->duration:Landroid/widget/TextView;

    if-eqz v0, :cond_8b

    .line 676
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->duration:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 679
    :cond_8b
    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->getArtKey(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 680
    .local v5, "plid":J
    iget-object v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-virtual {v0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->getViewType()I

    move-result v7

    .line 681
    .local v7, "viewType":I
    iget-object v0, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text3:Landroid/widget/TextView;

    if-eqz v0, :cond_ae

    .line 682
    invoke-static {}, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;->getPlaylistItemProgress()Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;

    move-result-object v0

    iget-object v2, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->thumbnail:Landroid/widget/ImageView;

    iget-object v3, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text3:Landroid/widget/TextView;

    iget-object v4, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->duration:Landroid/widget/TextView;

    move-object v1, p2

    invoke-virtual/range {v0 .. v7}, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;->updateListView(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;JI)V

    goto :goto_54

    .line 686
    :cond_ae
    invoke-static {}, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;->getPlaylistItemProgress()Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;

    move-result-object v1

    iget-object v3, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->thumbnail:Landroid/widget/ImageView;

    iget-object v4, v8, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->text2:Landroid/widget/TextView;

    move-object v2, p2

    invoke-virtual/range {v1 .. v7}, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;->updateListView(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;JI)V

    goto :goto_54
.end method

.method private isAddToPlayListPosition(I)Z
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 586
    iget-object v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->access$100(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private isTitle(I)Z
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 582
    if-eqz p1, :cond_c

    iget-object v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->access$000(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private setItemAlpha(JLandroid/view/View;)V
    .registers 6
    .param p1, "id"    # J
    .param p3, "v"    # Landroid/view/View;

    .prologue
    .line 703
    iget-boolean v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->mIsActionMode:Z

    if-eqz v0, :cond_11

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_11

    .line 704
    const v0, 0x3e99999a    # 0.3f

    invoke-virtual {p3, v0}, Landroid/view/View;->setAlpha(F)V

    .line 708
    :goto_10
    return-void

    .line 706
    :cond_11
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p3, v0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_10
.end method


# virtual methods
.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 12
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    const/4 v7, 0x0

    .line 633
    invoke-interface {p3, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    .line 634
    .local v1, "id":J
    const-wide/16 v5, -0xf

    cmp-long v5, v5, v1

    if-nez v5, :cond_4c

    .line 635
    const v5, 0x7f0a0057

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 637
    .local v3, "text":Landroid/widget/TextView;
    const/4 v5, 0x1

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 638
    const v5, 0x7f0a0058

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 639
    .local v4, "text2":Landroid/widget/TextView;
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-static {v5}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->access$300(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I

    move-result v5

    invoke-static {v5}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v5

    if-nez v5, :cond_37

    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v5

    if-nez v5, :cond_3d

    .line 640
    :cond_37
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 651
    .end local v3    # "text":Landroid/widget/TextView;
    .end local v4    # "text2":Landroid/widget/TextView;
    :goto_3c
    return-void

    .line 642
    .restart local v3    # "text":Landroid/widget/TextView;
    .restart local v4    # "text2":Landroid/widget/TextView;
    :cond_3d
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 643
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-virtual {v5}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->getNumberOfItmes()I

    move-result v0

    .line 644
    .local v0, "count":I
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-virtual {v5, v4, p2, v0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->setNumberOfTextView(Landroid/widget/TextView;Landroid/content/Context;I)V

    goto :goto_3c

    .line 648
    .end local v0    # "count":I
    .end local v3    # "text":Landroid/widget/TextView;
    .end local v4    # "text2":Landroid/widget/TextView;
    :cond_4c
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->bindPlaylistItemView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 649
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 650
    invoke-direct {p0, v1, v2, p1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->setItemAlpha(JLandroid/view/View;)V

    goto :goto_3c
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 5
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 605
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->isTitle(I)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->isAddToPlayListPosition(I)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 606
    :cond_c
    const/4 p2, 0x0

    .line 608
    :cond_d
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    .registers 2

    .prologue
    .line 697
    new-instance v0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;-><init>(Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;)V

    return-object v0
.end method

.method public isEnabled(I)Z
    .registers 5
    .param p1, "position"    # I

    .prologue
    const/4 v0, 0x0

    .line 591
    iget-object v1, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->access$200(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I

    move-result v1

    const/high16 v2, 0x40000

    if-eq v1, v2, :cond_12

    .line 592
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->isTitle(I)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 600
    :cond_11
    :goto_11
    return v0

    .line 596
    :cond_12
    iget-boolean v1, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->mIsActionMode:Z

    if-eqz v1, :cond_24

    .line 597
    iget-object v1, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->access$000(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I

    move-result v1

    if-lt p1, v1, :cond_11

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->isAddToPlayListPosition(I)Z

    move-result v1

    if-nez v1, :cond_11

    .line 600
    :cond_24
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->isEnabled(I)Z

    move-result v0

    goto :goto_11
.end method

.method protected newTextView(Landroid/view/View;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 626
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;

    .line 627
    .local v0, "vh":Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;
    const v1, 0x7f0a0090

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter$PlaylistTabHolder;->duration:Landroid/widget/TextView;

    .line 628
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->newTextView(Landroid/view/View;)V

    .line 629
    return-void
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "c"    # Landroid/database/Cursor;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v6, 0x0

    .line 613
    const-string v3, "MusicUiList"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " newView"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->v(Ljava/lang/String;Ljava/lang/String;)V

    .line 614
    invoke-interface {p2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 615
    .local v0, "id":J
    const-wide/16 v3, -0xf

    cmp-long v3, v3, v0

    if-nez v3, :cond_35

    .line 617
    const-string v3, "layout_inflater"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/LayoutInflater;

    .line 619
    .local v2, "li":Landroid/view/LayoutInflater;
    const v3, 0x7f04000a

    invoke-virtual {v2, v3, p3, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 622
    .end local v2    # "li":Landroid/view/LayoutInflater;
    :goto_34
    return-object v3

    :cond_35
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    goto :goto_34
.end method
