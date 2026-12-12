.class Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter;
.source "FolderListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/normal/FolderListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FolderListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/normal/FolderListFragment;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/contents/normal/FolderListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 6
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I
    .param p4, "c"    # Landroid/database/Cursor;
    .param p5, "flags"    # I

    .prologue
    .line 73
    iput-object p1, p0, Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;->this$0:Lcom/samsung/musicplus/contents/normal/FolderListFragment;

    .line 74
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 75
    return-void
.end method


# virtual methods
.method protected bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 112
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;

    .line 113
    .local v0, "vh":Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 114
    return-void
.end method

.method protected bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 11
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    const/4 v6, -0x1

    .line 94
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;

    .line 95
    .local v3, "vh":Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;
    iget-object v4, v3, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    iget v5, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText1Index:I

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object v4, v3, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    if-eqz v4, :cond_48

    iget v4, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText2Index:I

    if-ltz v4, :cond_48

    .line 97
    iget-object v4, v3, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 98
    iget v4, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText2Index:I

    invoke-interface {p3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 99
    .local v2, "text2":Ljava/lang/String;
    const-string v4, ""

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_43

    .line 100
    const-string v4, "/"

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 101
    .local v1, "start":I
    const-string v4, "/"

    invoke-virtual {v2, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 102
    .local v0, "end":I
    if-eq v1, v6, :cond_43

    if-eq v0, v6, :cond_43

    .line 103
    invoke-virtual {v2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 106
    .end local v0    # "end":I
    .end local v1    # "start":I
    :cond_43
    iget-object v4, v3, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    .end local v2    # "text2":Ljava/lang/String;
    :cond_48
    return-void
.end method

.method protected getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    .registers 3

    .prologue
    .line 89
    new-instance v0, Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;-><init>(Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter;Lcom/samsung/musicplus/contents/normal/FolderListFragment$1;)V

    return-object v0
.end method

.method protected newOtherView(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 79
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;

    .line 80
    .local v1, "vh":Lcom/samsung/musicplus/contents/normal/FolderListFragment$FolderListAdapter$FolderTabViewHolder;
    const v2, 0x7f0a0085

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 81
    .local v0, "thumbnailIcon":Landroid/view/View;
    instance-of v2, v0, Landroid/view/ViewStub;

    if-eqz v2, :cond_16

    .line 82
    check-cast v0, Landroid/view/ViewStub;

    .end local v0    # "thumbnailIcon":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 84
    :cond_16
    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 85
    return-void
.end method
