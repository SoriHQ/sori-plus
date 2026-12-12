.class public Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;
.super Lcom/samsung/musicplus/MusicBaseActivity;
.source "MediaInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;
    }
.end annotation


# static fields
.field private static final MAX_COUNT:I = 0x6

.field private static final MENU_SEARCH:I = 0x7f0a0113

.field private static final RESULT_FIND_TAG:I = 0x1

.field private static final RESULT_META_DATA_EDIT:I

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mAdapter:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;

.field private mArrowLeft:Landroid/widget/ImageView;

.field private mArrowRight:Landroid/widget/ImageView;

.field private mBaseUri:Ljava/lang/String;

.field private mHeaderTitle:Landroid/widget/TextView;

.field private mListType:I

.field private mMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

.field private final mMetaDataObserver:Landroid/database/ContentObserver;

.field private mPager:Landroid/support/v4/view/ViewPager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 30
    const-class v0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;-><init>()V

    .line 86
    new-instance v0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$1;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$1;-><init>(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mMetaDataObserver:Landroid/database/ContentObserver;

    .line 149
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    return-object v0
.end method

.method static synthetic access$002(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;)Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;
    .param p1, "x1"    # Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    .prologue
    .line 28
    iput-object p1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    return-object p1
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mBaseUri:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .registers 1

    .prologue
    .line 28
    sget-object v0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mAdapter:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;

    return-object v0
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    .prologue
    .line 28
    iget v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mListType:I

    return v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)Landroid/widget/TextView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mHeaderTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)Landroid/widget/ImageView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mArrowLeft:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;)Landroid/widget/ImageView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mArrowRight:Landroid/widget/ImageView;

    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const v2, 0x20002

    .line 58
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    const v1, 0x7f040035

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setContentView(I)V

    .line 61
    if-nez p1, :cond_75

    .line 62
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 63
    .local v0, "intent":Landroid/content/Intent;
    if-eqz v0, :cond_24

    .line 64
    const-string v1, "uri"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mBaseUri:Ljava/lang/String;

    .line 65
    const-string v1, "list_type"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mListType:I

    .line 71
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_24
    :goto_24
    iget-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mBaseUri:Ljava/lang/String;

    if-eqz v1, :cond_38

    .line 72
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mBaseUri:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->getMetaData(Landroid/content/Context;Landroid/net/Uri;)Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    .line 75
    :cond_38
    new-instance v1, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;

    iget v2, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mListType:I

    invoke-direct {v1, p0, p0, v2}, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;-><init>(Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;Landroid/app/Activity;I)V

    iput-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mAdapter:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;

    .line 76
    const v1, 0x7f0a00ac

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v4/view/ViewPager;

    iput-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mPager:Landroid/support/v4/view/ViewPager;

    .line 77
    iget-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mPager:Landroid/support/v4/view/ViewPager;

    iget-object v2, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mAdapter:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;

    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 78
    iget-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mPager:Landroid/support/v4/view/ViewPager;

    iget-object v2, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mAdapter:Lcom/samsung/musicplus/mediainfo/MediaInfoActivity$MediaInfoPagerAdapter;

    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 79
    iget-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mPager:Landroid/support/v4/view/ViewPager;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 81
    iget-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mBaseUri:Ljava/lang/String;

    if-eqz v1, :cond_74

    .line 82
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mBaseUri:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mMetaDataObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 84
    :cond_74
    return-void

    .line 68
    :cond_75
    const-string v1, "uri"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mBaseUri:Ljava/lang/String;

    .line 69
    const-string v1, "list_type"

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mListType:I

    goto :goto_24
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 116
    invoke-virtual {p0}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f120007

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 117
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method protected onDestroy()V
    .registers 3

    .prologue
    .line 144
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mMetaDataObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 145
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onDestroy()V

    .line 147
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 3
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 132
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_12

    .line 139
    :goto_7
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 134
    :pswitch_c
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    invoke-static {p0, v0}, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->searchMediaInfo(Landroid/app/Activity;Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;)V

    goto :goto_7

    .line 132
    :pswitch_data_12
    .packed-switch 0x7f0a0113
        :pswitch_c
    .end packed-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .registers 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const v1, 0x7f0a0113

    .line 122
    invoke-static {}, Lcom/samsung/musicplus/util/UiUtils;->isKnoxModeOn()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 123
    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 127
    :goto_11
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0

    .line 125
    :cond_16
    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_11
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 109
    const-string v0, "uri"

    iget-object v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mBaseUri:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    const-string v0, "list_type"

    iget v1, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;->mListType:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 111
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 112
    return-void
.end method
