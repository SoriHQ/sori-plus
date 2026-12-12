.class public Lcom/samsung/musicplus/widget/list/MusicListView;
.super Landroid/widget/ListView;
.source "MusicListView.java"

# interfaces
.implements Lcom/samsung/musicplus/base/list/IActionMode;


# instance fields
.field private mActionModeHelper:Lcom/samsung/musicplus/widget/list/ActionModeHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 32
    invoke-direct {p0, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 33
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/MusicListView;->ensureActionMode()V

    .line 34
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 37
    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 38
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/MusicListView;->ensureActionMode()V

    .line 39
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 43
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/MusicListView;->ensureActionMode()V

    .line 44
    return-void
.end method

.method private ensureActionMode()V
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/MusicListView;->mActionModeHelper:Lcom/samsung/musicplus/widget/list/ActionModeHelper;

    if-nez v0, :cond_b

    .line 58
    new-instance v0, Lcom/samsung/musicplus/widget/list/ActionModeHelper;

    invoke-direct {v0}, Lcom/samsung/musicplus/widget/list/ActionModeHelper;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/MusicListView;->mActionModeHelper:Lcom/samsung/musicplus/widget/list/ActionModeHelper;

    .line 60
    :cond_b
    return-void
.end method

.method private performItemClickTempChoiceMode(Landroid/view/View;IJ)Z
    .registers 7
    .param p1, "view"    # Landroid/view/View;
    .param p2, "position"    # I
    .param p3, "id"    # J

    .prologue
    .line 83
    const/4 v0, 0x0

    .line 84
    .local v0, "handled":Z
    const/4 v1, 0x0

    invoke-super {p0, v1}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    .line 85
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/AbsListView;->performItemClick(Landroid/view/View;IJ)Z

    move-result v0

    .line 86
    const/4 v1, 0x2

    invoke-super {p0, v1}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    .line 87
    return v0
.end method


# virtual methods
.method public performItemClick(Landroid/view/View;IJ)Z
    .registers 6
    .param p1, "view"    # Landroid/view/View;
    .param p2, "position"    # I
    .param p3, "id"    # J

    .prologue
    .line 71
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/MusicListView;->mActionModeHelper:Lcom/samsung/musicplus/widget/list/ActionModeHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/samsung/musicplus/widget/list/ActionModeHelper;->interceptItemClick(Landroid/view/View;IJ)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 72
    const/4 v0, 0x1

    .line 77
    :goto_9
    return v0

    .line 74
    :cond_a
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/MusicListView;->mActionModeHelper:Lcom/samsung/musicplus/widget/list/ActionModeHelper;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/list/ActionModeHelper;->isCustomChoiceMode()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 75
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/widget/list/MusicListView;->performItemClickTempChoiceMode(Landroid/view/View;IJ)Z

    move-result v0

    goto :goto_9

    .line 77
    :cond_17
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/AbsListView;->performItemClick(Landroid/view/View;IJ)Z

    move-result v0

    goto :goto_9
.end method

.method public setActionModeEnabled(Z)V
    .registers 3
    .param p1, "enabled"    # Z

    .prologue
    .line 92
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/MusicListView;->mActionModeHelper:Lcom/samsung/musicplus/widget/list/ActionModeHelper;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/list/ActionModeHelper;->setActionModeEnabled(Z)V

    .line 93
    return-void
.end method

.method public setChoiceMode(I)V
    .registers 3
    .param p1, "choiceMode"    # I

    .prologue
    .line 48
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/MusicListView;->ensureActionMode()V

    .line 49
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/MusicListView;->mActionModeHelper:Lcom/samsung/musicplus/widget/list/ActionModeHelper;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/list/ActionModeHelper;->convertChoiceMode(I)I

    move-result v0

    invoke-super {p0, v0}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    .line 50
    return-void
.end method

.method public setItemChecked(IZ)V
    .registers 4
    .param p1, "position"    # I
    .param p2, "value"    # Z

    .prologue
    .line 64
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/MusicListView;->mActionModeHelper:Lcom/samsung/musicplus/widget/list/ActionModeHelper;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/list/ActionModeHelper;->isMultipleChoiceModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 65
    invoke-super {p0, p1, p2}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 67
    :cond_b
    return-void
.end method

.method public setOnDisabledItemClickListener(Lcom/samsung/musicplus/widget/list/OnDisabledItemClickListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/samsung/musicplus/widget/list/OnDisabledItemClickListener;

    .prologue
    .line 96
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/MusicListView;->mActionModeHelper:Lcom/samsung/musicplus/widget/list/ActionModeHelper;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/list/ActionModeHelper;->setOnDisabledItemClickListener(Lcom/samsung/musicplus/widget/list/OnDisabledItemClickListener;)V

    .line 97
    return-void
.end method
