.class public Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;
.super Landroid/support/v13/app/FragmentPagerAdapter;
.source "MediaInfoActivity.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MediaInfoPagerAdapter"
.end annotation


# instance fields
.field private mDefaultFragment:Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;

.field private mFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private mPageTitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;Landroid/app/Activity;I)V
    .registers 6
    .param p2, "a"    # Landroid/app/Activity;
    .param p3, "listType"    # I

    .prologue
    .line 158
    iput-object p1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->this$0:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    .line 159
    invoke-virtual {p2}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/support/v13/app/FragmentPagerAdapter;-><init>(Landroid/app/FragmentManager;)V

    .line 152
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mFragments:Ljava/util/List;

    .line 154
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mPageTitles:Ljava/util/List;

    .line 160
    invoke-static {p1}, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->access$400(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)I

    move-result v0

    invoke-static {v0}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->newInstance(I)Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mDefaultFragment:Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;

    .line 161
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mDefaultFragment:Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;

    const v1, 0x7f0e0075

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->addFragment(Landroid/app/Fragment;I)V

    .line 162
    return-void
.end method


# virtual methods
.method public final addFragment(Landroid/app/Fragment;I)V
    .registers 5
    .param p1, "fg"    # Landroid/app/Fragment;
    .param p2, "title"    # I

    .prologue
    .line 175
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mFragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mPageTitles:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    invoke-virtual {p0}, Landroid/support/v4/view/PagerAdapter;->notifyDataSetChanged()V

    .line 178
    return-void
.end method

.method public clearFragments()V
    .registers 3

    .prologue
    .line 181
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mFragments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 182
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mPageTitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 183
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mDefaultFragment:Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;

    const v1, 0x7f0e0075

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->addFragment(Landroid/app/Fragment;I)V

    .line 184
    invoke-virtual {p0}, Landroid/support/v4/view/PagerAdapter;->notifyDataSetChanged()V

    .line 185
    return-void
.end method

.method public getCount()I
    .registers 2

    .prologue
    .line 171
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mFragments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroid/app/Fragment;
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 166
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mFragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Fragment;

    return-object v0
.end method

.method public onPageScrollStateChanged(I)V
    .registers 2
    .param p1, "state"    # I

    .prologue
    .line 189
    return-void
.end method

.method public onPageScrolled(IFI)V
    .registers 4
    .param p1, "position"    # I
    .param p2, "positionOffset"    # F
    .param p3, "positionOffsetPixels"    # I

    .prologue
    .line 193
    return-void
.end method

.method public onPageSelected(I)V
    .registers 7
    .param p1, "position"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 197
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->this$0:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->access$500(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)Landroid/widget/TextView;

    move-result-object v3

    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->this$0:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    invoke-virtual {v0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mPageTitles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->this$0:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->access$600(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)Landroid/widget/ImageView;

    move-result-object v3

    if-lez p1, :cond_3f

    move v0, v1

    :goto_2a
    invoke-virtual {v3, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 199
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->this$0:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->access$700(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->getCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge p1, v3, :cond_41

    :goto_3b
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 200
    return-void

    :cond_3f
    move v0, v2

    .line 198
    goto :goto_2a

    :cond_41
    move v1, v2

    .line 199
    goto :goto_3b
.end method

.method public setMetaDataInfo(Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;)V
    .registers 4
    .param p1, "metaData"    # Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    .prologue
    .line 207
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mDefaultFragment:Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;

    if-eqz v0, :cond_f

    .line 208
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->mDefaultFragment:Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;

    iget-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;->this$0:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setBasicMetaInfo(Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;Landroid/content/Context;)V

    .line 210
    :cond_f
    return-void
.end method
