.class public Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;
.super Lcom/samsung/musicplus/widget/list/TrackListAdapter;
.source "SelectionListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/extra/SelectionListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "SelectionListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 6
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I
    .param p4, "c"    # Landroid/database/Cursor;
    .param p5, "flags"    # I

    .prologue
    .line 589
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .line 590
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 591
    return-void
.end method


# virtual methods
.method protected bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 711
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$200(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 712
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 714
    :cond_f
    return-void
.end method

.method protected bindPlaylistItemView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 12
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 664
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;

    .line 665
    .local v7, "vh":Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;
    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getArtKey(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 666
    .local v4, "plid":J
    const-wide/16 v0, -0x11

    cmp-long v0, v4, v0

    if-nez v0, :cond_26

    .line 667
    iget-object v0, v7, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->thumbnail:Landroid/widget/ImageView;

    const v1, 0x7f020024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 668
    iget-object v0, v7, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 673
    :goto_25
    return-void

    .line 670
    :cond_26
    invoke-static {}, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;->getPlaylistItemProgress()Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;

    move-result-object v0

    iget-object v2, v7, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->thumbnail:Landroid/widget/ImageView;

    iget-object v3, v7, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getViewType()I

    move-result v6

    move-object v1, p2

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/musicplus/widget/content/PlaylistItemProgress;->updateListView(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/TextView;JI)V

    goto :goto_25
.end method

.method protected bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 13
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    const/4 v8, -0x1

    .line 677
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;

    .line 678
    .local v5, "vh":Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;
    iget-object v6, v5, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    iget v7, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText1Index:I

    invoke-interface {p3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {p2, v7}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 680
    iget-object v6, v5, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    if-eqz v6, :cond_5d

    .line 681
    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$900(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v6

    if-ltz v6, :cond_5d

    .line 682
    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$1000(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v6

    invoke-interface {p3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p2, v6}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 683
    .local v3, "text2":Ljava/lang/String;
    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$200(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v6

    const v7, 0x10007

    if-ne v6, v7, :cond_58

    .line 684
    const-string v6, ""

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_58

    .line 685
    const-string v6, "/"

    const/4 v7, 0x1

    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 686
    .local v2, "start":I
    const-string v6, "/"

    invoke-virtual {v3, v6}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 687
    .local v1, "end":I
    if-eq v2, v8, :cond_58

    if-eq v1, v8, :cond_58

    .line 688
    invoke-virtual {v3, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 692
    .end local v1    # "end":I
    .end local v2    # "start":I
    :cond_58
    iget-object v6, v5, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 695
    .end local v3    # "text2":Ljava/lang/String;
    :cond_5d
    iget-object v6, v5, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    if-eqz v6, :cond_7c

    .line 696
    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$1100(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v6

    if-ltz v6, :cond_7c

    .line 697
    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$1200(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v6

    invoke-interface {p3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p2, v6}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 698
    .local v4, "text3":Ljava/lang/String;
    iget-object v6, v5, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 701
    .end local v4    # "text3":Ljava/lang/String;
    :cond_7c
    iget-object v6, v5, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    if-eqz v6, :cond_97

    .line 702
    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$1300(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v6

    if-ltz v6, :cond_97

    .line 703
    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$1400(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v6

    invoke-interface {p3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 704
    .local v0, "duration":I
    iget-object v6, v5, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    invoke-virtual {p0, p2, v6, v0}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setDuration(Landroid/content/Context;Landroid/widget/TextView;I)V

    .line 707
    .end local v0    # "duration":I
    :cond_97
    return-void
.end method

.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 6
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 646
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;

    .line 647
    .local v0, "vh":Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;
    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$200(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v1

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isPlaylistTabContent(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 648
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->bindPlaylistItemView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 654
    :cond_15
    :goto_15
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 655
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 656
    return-void

    .line 650
    :cond_1c
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->thumbnail:Landroid/widget/ImageView;

    if-eqz v1, :cond_15

    .line 651
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->bindThumbnailView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    goto :goto_15
.end method

.method protected getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    .registers 2

    .prologue
    .line 718
    new-instance v0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;-><init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;)V

    return-object v0
.end method

.method protected newAnimationView(Landroid/view/View;)V
    .registers 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 661
    return-void
.end method

.method protected newOtherView(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 630
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;

    .line 631
    .local v1, "vh":Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;
    iget-object v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v2}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$800(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 632
    const v2, 0x7f0a0071

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 633
    .local v0, "checkBox":Landroid/view/View;
    instance-of v2, v0, Landroid/view/ViewStub;

    if-eqz v2, :cond_1e

    .line 634
    check-cast v0, Landroid/view/ViewStub;

    .end local v0    # "checkBox":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 636
    :cond_1e
    const v2, 0x7f0a0048

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, v1, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;->checkbox:Landroid/widget/CheckBox;

    .line 638
    :cond_29
    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 639
    iget-object v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v2}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$200(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v2

    invoke-static {v2}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 640
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->newOtherView(Landroid/view/View;)V

    .line 642
    :cond_3b
    return-void
.end method

.method protected newTextView(Landroid/view/View;)V
    .registers 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 599
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;

    .line 600
    .local v0, "vh":Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter$SelectionViewHolder;
    const v1, 0x7f0a006a

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    .line 601
    const v1, 0x7f0a006b

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    .line 602
    const v1, 0x7f0a006c

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    .line 603
    const v1, 0x7f0a0090

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    .line 604
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    if-eqz v1, :cond_52

    .line 605
    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$500(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v1

    if-gez v1, :cond_4d

    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$200(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v1

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isPlaylistTabContent(I)Z

    move-result v1

    if-eqz v1, :cond_78

    .line 606
    :cond_4d
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 611
    :cond_52
    :goto_52
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    if-eqz v1, :cond_63

    .line 612
    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$600(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v1

    if-ltz v1, :cond_7e

    .line 613
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 618
    :cond_63
    :goto_63
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    if-eqz v1, :cond_74

    .line 619
    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$700(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v1

    if-ltz v1, :cond_84

    .line 620
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 625
    :cond_74
    :goto_74
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 626
    return-void

    .line 608
    :cond_78
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_52

    .line 615
    :cond_7e
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_63

    .line 622
    :cond_84
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_74
.end method
