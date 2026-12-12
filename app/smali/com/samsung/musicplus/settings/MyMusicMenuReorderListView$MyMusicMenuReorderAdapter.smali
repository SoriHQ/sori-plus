.class Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;
.super Landroid/widget/BaseAdapter;
.source "MyMusicMenuReorderListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyMusicMenuReorderAdapter"
.end annotation


# instance fields
.field private mActiveMenu:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mActiveMenuOrigin:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;",
            ">;"
        }
    .end annotation
.end field

.field private mCloneArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field final synthetic this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;Landroid/content/Context;)V
    .registers 4
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 645
    iput-object p1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 635
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mContext:Landroid/content/Context;

    .line 646
    iput-object p2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mContext:Landroid/content/Context;

    .line 647
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->makePrefMenuArray()V

    .line 648
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;)Ljava/util/ArrayList;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    .prologue
    .line 633
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$002(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;
    .param p1, "x1"    # Ljava/util/ArrayList;

    .prologue
    .line 633
    iput-object p1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;)Ljava/util/HashMap;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    .prologue
    .line 633
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenu:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    .prologue
    .line 633
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->isItemOrderChanged()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    .prologue
    .line 633
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->isActiveItemChanged()Z

    move-result v0

    return v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;IZ)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;
    .param p1, "x1"    # I
    .param p2, "x2"    # Z

    .prologue
    .line 633
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->refreshPrefValue(IZ)V

    return-void
.end method

.method private checkDefaultActiveMenu(I)Z
    .registers 3
    .param p1, "listType"    # I

    .prologue
    .line 707
    const v0, 0x10006

    if-eq p1, v0, :cond_a

    const v0, 0x10008

    if-ne p1, v0, :cond_c

    .line 708
    :cond_a
    const/4 v0, 0x0

    .line 710
    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x1

    goto :goto_b
.end method

.method private isActiveItemChanged()Z
    .registers 10

    .prologue
    .line 802
    const/4 v0, 0x0

    .line 806
    .local v0, "changed":Z
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->getCount()I

    move-result v1

    .line 807
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_6
    if-ge v2, v1, :cond_51

    .line 808
    iget-object v5, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget v4, v5, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    .line 809
    .local v4, "type":I
    iget-object v5, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v5}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$500(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Z

    move-result v5

    if-eqz v5, :cond_2e

    .line 810
    invoke-static {v4}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabPrefValue(I)Ljava/lang/String;

    move-result-object v3

    .line 815
    .local v3, "pref":Ljava/lang/String;
    :goto_1e
    invoke-static {v4}, Lcom/samsung/musicplus/util/ListUtils;->isFixedList(I)Z

    move-result v5

    if-nez v5, :cond_2b

    int-to-long v5, v4

    const-wide/16 v7, -0xb

    cmp-long v5, v5, v7

    if-nez v5, :cond_34

    .line 807
    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 812
    .end local v3    # "pref":Ljava/lang/String;
    :cond_2e
    int-to-long v5, v4

    invoke-static {v5, v6}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultPlayListPrefValue(J)Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "pref":Ljava/lang/String;
    goto :goto_1e

    .line 819
    :cond_34
    iget-object v5, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenu:Ljava/util/HashMap;

    if-eqz v5, :cond_2b

    iget-object v5, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenuOrigin:Ljava/util/HashMap;

    if-eqz v5, :cond_2b

    iget-object v5, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenu:Ljava/util/HashMap;

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    iget-object v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenuOrigin:Ljava/util/HashMap;

    invoke-virtual {v6, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2b

    .line 820
    const/4 v0, 0x1

    .line 824
    .end local v3    # "pref":Ljava/lang/String;
    .end local v4    # "type":I
    :cond_51
    return v0
.end method

.method private isItemOrderChanged()Z
    .registers 7

    .prologue
    .line 785
    const/4 v0, 0x0

    .line 789
    .local v0, "changed":Z
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->getCount()I

    move-result v2

    .line 790
    .local v2, "count":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_6
    if-ge v4, v2, :cond_23

    .line 791
    iget-object v5, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mCloneArray:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget-object v1, v5, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->text:Ljava/lang/String;

    .line 792
    .local v1, "clone":Ljava/lang/String;
    iget-object v5, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget-object v3, v5, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->text:Ljava/lang/String;

    .line 793
    .local v3, "current":Ljava/lang/String;
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_24

    .line 794
    const/4 v0, 0x1

    .line 798
    .end local v1    # "clone":Ljava/lang/String;
    .end local v3    # "current":Ljava/lang/String;
    :cond_23
    return v0

    .line 790
    .restart local v1    # "clone":Ljava/lang/String;
    .restart local v3    # "current":Ljava/lang/String;
    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_6
.end method

.method private makePrefMenuArray()V
    .registers 13

    .prologue
    const/4 v11, 0x0

    .line 651
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    iput-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mCloneArray:Ljava/util/ArrayList;

    .line 652
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iput-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenu:Ljava/util/HashMap;

    .line 653
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iput-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenuOrigin:Ljava/util/HashMap;

    .line 655
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$500(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Z

    move-result v7

    if-eqz v7, :cond_ba

    .line 656
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$600(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v8, "tab_menu_list_order"

    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabOrder()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 663
    .local v3, "tmpString":Ljava/lang/String;
    :goto_30
    new-instance v2, Ljava/util/StringTokenizer;

    const-string v7, "|"

    invoke-direct {v2, v3, v7}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    .local v2, "st":Ljava/util/StringTokenizer;
    :cond_37
    :goto_37
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_f4

    .line 669
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextElement()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 670
    .local v4, "token":Ljava/lang/String;
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 672
    .local v5, "type":I
    new-instance v6, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    invoke-direct {v6}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;-><init>()V

    .line 673
    .local v6, "vh":Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;
    iput v5, v6, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    .line 674
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$500(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Z

    move-result v7

    if-eqz v7, :cond_ca

    .line 675
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mContext:Landroid/content/Context;

    iget v8, v6, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    invoke-static {v8}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabName(I)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->text:Ljava/lang/String;

    .line 679
    :goto_66
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 681
    invoke-static {v5}, Lcom/samsung/musicplus/util/ListUtils;->isFixedList(I)Z

    move-result v7

    if-nez v7, :cond_37

    const-wide/16 v7, -0xb

    int-to-long v9, v5

    cmp-long v7, v7, v9

    if-eqz v7, :cond_37

    .line 685
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$500(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Z

    move-result v7

    if-eqz v7, :cond_da

    .line 686
    invoke-static {v5}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabPrefValue(I)Ljava/lang/String;

    move-result-object v1

    .line 690
    .local v1, "pref":Ljava/lang/String;
    :goto_84
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$600(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Landroid/content/SharedPreferences;

    move-result-object v7

    const/4 v8, 0x1

    invoke-interface {v7, v1, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 695
    .local v0, "active":Z
    invoke-direct {p0, v5}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->checkDefaultActiveMenu(I)Z

    move-result v7

    if-nez v7, :cond_e0

    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$600(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-interface {v7, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_e0

    .line 696
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenu:Ljava/util/HashMap;

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v7, v1, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 697
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenuOrigin:Ljava/util/HashMap;

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v7, v1, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 698
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v7, v1, v11}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$700(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;Ljava/lang/String;Z)V

    goto/16 :goto_37

    .line 659
    .end local v0    # "active":Z
    .end local v1    # "pref":Ljava/lang/String;
    .end local v2    # "st":Ljava/util/StringTokenizer;
    .end local v3    # "tmpString":Ljava/lang/String;
    .end local v4    # "token":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v6    # "vh":Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;
    :cond_ba
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$600(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v8, "playlist_menu_list_order"

    const-string v9, "-11|-12|-13|-14"

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "tmpString":Ljava/lang/String;
    goto/16 :goto_30

    .line 677
    .restart local v2    # "st":Ljava/util/StringTokenizer;
    .restart local v4    # "token":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v6    # "vh":Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;
    :cond_ca
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mContext:Landroid/content/Context;

    iget v8, v6, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    int-to-long v8, v8

    invoke-static {v8, v9}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultPlaylistName(J)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->text:Ljava/lang/String;

    goto :goto_66

    .line 688
    :cond_da
    int-to-long v7, v5

    invoke-static {v7, v8}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultPlayListPrefValue(J)Ljava/lang/String;

    move-result-object v1

    .restart local v1    # "pref":Ljava/lang/String;
    goto :goto_84

    .line 700
    .restart local v0    # "active":Z
    :cond_e0
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenu:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v7, v1, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 701
    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenuOrigin:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v7, v1, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_37

    .line 704
    .end local v0    # "active":Z
    .end local v1    # "pref":Ljava/lang/String;
    .end local v4    # "token":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v6    # "vh":Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;
    :cond_f4
    return-void
.end method

.method private refreshPrefValue(IZ)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "value"    # Z

    .prologue
    .line 772
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$500(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 773
    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabPrefValue(I)Ljava/lang/String;

    move-result-object v0

    .line 777
    .local v0, "pref":Ljava/lang/String;
    :goto_c
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenu:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 778
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mContext:Landroid/content/Context;

    instance-of v1, v1, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;

    if-eqz v1, :cond_2f

    .line 779
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;

    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->isActiveItemChanged()Z

    move-result v2

    if-nez v2, :cond_2b

    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->isItemOrderChanged()Z

    move-result v2

    if-eqz v2, :cond_36

    :cond_2b
    const/4 v2, 0x1

    :goto_2c
    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->enableDoneButton(Z)V

    .line 782
    :cond_2f
    return-void

    .line 775
    .end local v0    # "pref":Ljava/lang/String;
    :cond_30
    int-to-long v1, p1

    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultPlayListPrefValue(J)Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_c

    .line 779
    :cond_36
    const/4 v2, 0x0

    goto :goto_2c
.end method

.method private updateView(Landroid/view/View;Landroid/widget/CheckBox;I)V
    .registers 10
    .param p1, "view"    # Landroid/view/View;
    .param p2, "check"    # Landroid/widget/CheckBox;
    .param p3, "type"    # I

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 755
    invoke-static {p3}, Lcom/samsung/musicplus/util/ListUtils;->isFixedList(I)Z

    move-result v0

    if-nez v0, :cond_f

    int-to-long v0, p3

    const-wide/16 v2, -0xb

    cmp-long v0, v0, v2

    if-nez v0, :cond_19

    .line 756
    :cond_f
    invoke-virtual {p1, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 757
    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 758
    invoke-virtual {p2, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 768
    :goto_18
    return-void

    .line 760
    :cond_19
    invoke-virtual {p1, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 761
    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 762
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-static {v0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->access$500(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 763
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenu:Ljava/util/HashMap;

    invoke-static {p3}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabPrefValue(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_18

    .line 765
    :cond_3b
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mActiveMenu:Ljava/util/HashMap;

    int-to-long v1, p3

    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultPlayListPrefValue(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_18
.end method


# virtual methods
.method public getArrayList()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;",
            ">;"
        }
    .end annotation

    .prologue
    .line 829
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    return-object v0
.end method

.method public getCount()I
    .registers 2

    .prologue
    .line 715
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 720
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .registers 4
    .param p1, "position"    # I

    .prologue
    .line 725
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget v0, v0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 10
    .param p1, "position"    # I
    .param p2, "view"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 730
    move v2, p1

    .line 732
    .local v2, "pos":I
    if-nez p2, :cond_16

    .line 733
    iget-object v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 734
    .local v1, "inflater":Landroid/view/LayoutInflater;
    const v4, 0x7f04004d

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 735
    iget-object v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mContext:Landroid/content/Context;

    invoke-static {v4, p2}, Lcom/samsung/musicplus/util/UiUtils;->setReferenceListBackgroundWithHover(Landroid/content/Context;Landroid/view/View;)V

    .line 738
    .end local v1    # "inflater":Landroid/view/LayoutInflater;
    :cond_16
    const v4, 0x7f0a00e8

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 739
    .local v3, "text":Landroid/widget/TextView;
    const v4, 0x7f0a00e7

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 740
    .local v0, "check":Landroid/widget/CheckBox;
    new-instance v4, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter$1;

    invoke-direct {v4, p0, v2}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter$1;-><init>(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;I)V

    invoke-virtual {v0, v4}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 748
    iget-object v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget v4, v4, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    invoke-direct {p0, p2, v0, v4}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->updateView(Landroid/view/View;Landroid/widget/CheckBox;I)V

    .line 749
    iget-object v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->mArray:Ljava/util/ArrayList;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget-object v4, v4, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->text:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 751
    return-object p2
.end method
