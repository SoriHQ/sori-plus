.class public Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;
.super Landroid/app/Fragment;
.source "MediaInfoDefaultFragment.java"


# instance fields
.field private mMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 19
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method

.method public static newInstance(I)Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;
    .registers 4
    .param p0, "listType"    # I

    .prologue
    .line 24
    new-instance v1, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;

    invoke-direct {v1}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;-><init>()V

    .line 25
    .local v1, "f":Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 26
    .local v0, "args":Landroid/os/Bundle;
    const-string v2, "list_type"

    invoke-virtual {v0, v2, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 27
    invoke-virtual {v1, v0}, Landroid/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 28
    return-object v1
.end method

.method private setItemText(IILjava/lang/String;)V
    .registers 5
    .param p1, "viewId"    # I
    .param p2, "str"    # I
    .param p3, "text"    # Ljava/lang/String;

    .prologue
    .line 98
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;Ljava/lang/String;)V

    .line 99
    return-void
.end method

.method private setItemText(IILjava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p1, "viewId"    # I
    .param p2, "str"    # I
    .param p3, "text"    # Ljava/lang/String;
    .param p4, "description"    # Ljava/lang/String;

    .prologue
    .line 102
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v2

    .line 103
    .local v2, "root":Landroid/view/View;
    if-nez v2, :cond_7

    .line 130
    :cond_6
    :goto_6
    return-void

    .line 106
    :cond_7
    invoke-virtual {v2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 108
    .local v1, "frame":Landroid/view/View;
    if-nez p3, :cond_13

    .line 109
    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    .line 111
    :cond_13
    const v4, 0x7f0a00a1

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 112
    .local v3, "title":Landroid/widget/TextView;
    const v4, 0x7f0a00a2

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 114
    .local v0, "content":Landroid/widget/TextView;
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(I)V

    .line 115
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    if-eqz p4, :cond_30

    .line 118
    invoke-virtual {v0, p4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 125
    :cond_30
    const v4, 0x7f0a00a0

    if-eq p1, v4, :cond_44

    const v4, 0x7f0a0095

    if-eq p1, v4, :cond_44

    const v4, 0x7f0a0096

    if-eq p1, v4, :cond_44

    const v4, 0x7f0a0097

    if-ne p1, v4, :cond_6

    .line 127
    :cond_44
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setSelected(Z)V

    goto :goto_6
.end method

.method private setMetaDataInfo(Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;)V
    .registers 11
    .param p1, "metaData"    # Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    .prologue
    .line 46
    if-nez p1, :cond_3

    .line 85
    :goto_2
    return-void

    .line 49
    :cond_3
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 52
    .local v2, "context":Landroid/content/Context;
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v5

    const v6, 0x7f0a0094

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 53
    .local v1, "albumView":Landroid/widget/ImageView;
    iget-wide v5, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->albumId:J

    invoke-static {v2, v5, v6}, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->getAlbumArt(Landroid/content/Context;J)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 54
    .local v0, "albumArt":Landroid/graphics/Bitmap;
    if-nez v0, :cond_ac

    .line 55
    const v5, 0x7f020029

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 61
    :goto_26
    invoke-virtual {p0, p1, v2}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setBasicMetaInfo(Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;Landroid/content/Context;)V

    .line 63
    iget-wide v5, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->duration:J

    invoke-static {v2, v5, v6}, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->getTrackLength(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v4

    .line 64
    .local v4, "trackLength":Ljava/lang/String;
    const v5, 0x7f0a0098

    const v6, 0x7f0e0068

    invoke-static {v2, v4}, Lcom/samsung/musicplus/util/UiUtils;->getDurationTalkback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v5, v6, v4, v7}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;Ljava/lang/String;)V

    .line 67
    const v5, 0x7f0a0099

    const v6, 0x7f0e0069

    iget-object v7, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->genre:Ljava/lang/String;

    invoke-static {v2, v7}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v5, v6, v7}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    .line 69
    const v5, 0x7f0a009a

    const v6, 0x7f0e006a

    iget-object v7, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->year:Ljava/lang/String;

    invoke-direct {p0, v5, v6, v7}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    .line 71
    const v5, 0x7f0a009b

    const v6, 0x7f0e006b

    iget-object v7, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->track:Ljava/lang/String;

    invoke-direct {p0, v5, v6, v7}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    .line 73
    const v5, 0x7f0a009c

    const v6, 0x7f0e006c

    iget-object v7, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->mimeType:Ljava/lang/String;

    invoke-direct {p0, v5, v6, v7}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    .line 75
    const v5, 0x7f0a009d

    const v6, 0x7f0e006d

    iget v7, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->bitDepth:I

    invoke-static {v2, v7}, Lcom/samsung/musicplus/util/UiUtils;->getBitDepth(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v5, v6, v7}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    .line 78
    const v5, 0x7f0a009e

    const v6, 0x7f0e006e

    iget v7, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->samplingRate:I

    invoke-static {v2, v7}, Lcom/samsung/musicplus/util/UiUtils;->getSamplingRate(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v5, v6, v7}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    .line 81
    iget-wide v5, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->size:J

    invoke-static {v2, v5, v6}, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->getFileSize(Landroid/content/Context;J)[Ljava/lang/String;

    move-result-object v3

    .line 82
    .local v3, "fileSize":[Ljava/lang/String;
    const v5, 0x7f0a009f

    const v6, 0x7f0e006f

    const/4 v7, 0x0

    aget-object v7, v3, v7

    const/4 v8, 0x1

    aget-object v8, v3, v8

    invoke-direct {p0, v5, v6, v7, v8}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;Ljava/lang/String;)V

    .line 84
    const v5, 0x7f0a00a0

    const v6, 0x7f0e0070

    iget-object v7, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->data:Ljava/lang/String;

    invoke-direct {p0, v5, v6, v7}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    goto/16 :goto_2

    .line 57
    .end local v3    # "fileSize":[Ljava/lang/String;
    .end local v4    # "trackLength":Ljava/lang/String;
    :cond_ac
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_26
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 33
    const v0, 0x7f04002c

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public onResume()V
    .registers 2

    .prologue
    .line 38
    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    .line 39
    invoke-static {}, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils;->getMetaData()Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->mMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    .line 40
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->mMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    if-eqz v0, :cond_12

    .line 41
    iget-object v0, p0, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->mMetaData:Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setMetaDataInfo(Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;)V

    .line 43
    :cond_12
    return-void
.end method

.method public setBasicMetaInfo(Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;Landroid/content/Context;)V
    .registers 6
    .param p1, "metaData"    # Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 89
    const v0, 0x7f0a0095

    const v1, 0x7f0e0066

    iget-object v2, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->title:Ljava/lang/String;

    invoke-static {p2, v2}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    .line 91
    const v0, 0x7f0a0096

    const v1, 0x7f0e0065

    iget-object v2, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->artist:Ljava/lang/String;

    invoke-static {p2, v2}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    .line 94
    const v0, 0x7f0a0097

    const v1, 0x7f0e0067

    iget-object v2, p1, Lcom/samsung/musicplus/mediainfo/MediaInfoUtils$MetaData;->album:Ljava/lang/String;

    invoke-static {p2, v2}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/musicplus/mediainfo/MediaInfoDefaultFragment;->setItemText(IILjava/lang/String;)V

    .line 95
    return-void
.end method
