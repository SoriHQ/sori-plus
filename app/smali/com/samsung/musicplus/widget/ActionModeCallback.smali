.class public Lcom/samsung/musicplus/widget/ActionModeCallback;
.super Ljava/lang/Object;
.source "ActionModeCallback.java"

# interfaces
.implements Landroid/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;
    }
.end annotation


# static fields
.field private static final DESELECT_ALL:I = 0x7f0a0134

.field private static final SELECT_ALL:I = 0x7f0a0133


# instance fields
.field private mAbsListView:Landroid/widget/AbsListView;

.field private mActionMode:Landroid/view/ActionMode;

.field private mActionModeListener:Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;

.field private mCheckBox:Landroid/widget/CheckBox;

.field private mContext:Landroid/content/Context;

.field private mMenu:Landroid/view/Menu;

.field private mPopupMenu:Landroid/widget/PopupMenu;

.field private mRootView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/AbsListView;Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rootView"    # Landroid/view/View;
    .param p3, "alv"    # Landroid/widget/AbsListView;
    .param p4, "listener"    # Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;

    .prologue
    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mContext:Landroid/content/Context;

    .line 62
    iput-object p2, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mRootView:Landroid/view/View;

    .line 63
    iput-object p3, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    .line 64
    iput-object p4, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionModeListener:Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;

    .line 65
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/widget/ActionModeCallback;)Landroid/widget/CheckBox;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/ActionModeCallback;

    .prologue
    .line 26
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mCheckBox:Landroid/widget/CheckBox;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/widget/ActionModeCallback;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/ActionModeCallback;
    .param p1, "x1"    # Z

    .prologue
    .line 26
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/ActionModeCallback;->setSelectAll(Z)V

    return-void
.end method

.method private getValidListItemCount()I
    .registers 6

    .prologue
    .line 278
    const/4 v2, 0x0

    .line 279
    .local v2, "validCount":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    invoke-virtual {v3}, Landroid/widget/AdapterView;->getCount()I

    move-result v0

    .line 280
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    if-ge v1, v0, :cond_1b

    .line 281
    iget-object v3, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    invoke-virtual {v3, v1}, Landroid/widget/AdapterView;->getItemIdAtPosition(I)J

    move-result-wide v3

    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/widget/ActionModeCallback;->isValidItem(J)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 282
    add-int/lit8 v2, v2, 0x1

    .line 280
    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 285
    :cond_1b
    return v2
.end method

.method private isValidItem(J)Z
    .registers 5
    .param p1, "itemId"    # J

    .prologue
    .line 289
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_8

    .line 290
    const/4 v0, 0x1

    .line 292
    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method private setSelectAll(Z)V
    .registers 6
    .param p1, "isSelectAll"    # Z

    .prologue
    .line 269
    iget-object v2, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    invoke-virtual {v2}, Landroid/widget/AdapterView;->getCount()I

    move-result v0

    .line 270
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_1d

    .line 271
    iget-object v2, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    invoke-virtual {v2, v1}, Landroid/widget/AdapterView;->getItemIdAtPosition(I)J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/samsung/musicplus/widget/ActionModeCallback;->isValidItem(J)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 272
    iget-object v2, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    invoke-virtual {v2, v1, p1}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 270
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 275
    :cond_1d
    return-void
.end method


# virtual methods
.method public finish()V
    .registers 2

    .prologue
    .line 324
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionMode:Landroid/view/ActionMode;

    if-eqz v0, :cond_c

    .line 325
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {v0}, Landroid/view/ActionMode;->finish()V

    .line 326
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionMode:Landroid/view/ActionMode;

    .line 328
    :cond_c
    return-void
.end method

.method public getListCount()I
    .registers 2

    .prologue
    .line 296
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getCount()I

    move-result v0

    return v0
.end method

.method public getSelectedPositions()[I
    .registers 10

    .prologue
    .line 300
    iget-object v8, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    invoke-virtual {v8}, Landroid/widget/AbsListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v7

    .line 301
    .local v7, "sp":Landroid/util/SparseBooleanArray;
    if-eqz v7, :cond_e

    invoke-virtual {v7}, Landroid/util/SparseBooleanArray;->size()I

    move-result v8

    if-nez v8, :cond_10

    .line 302
    :cond_e
    const/4 v5, 0x0

    .line 320
    :cond_f
    return-object v5

    .line 306
    :cond_10
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 307
    .local v4, "positionList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-virtual {v7}, Landroid/util/SparseBooleanArray;->size()I

    move-result v6

    .line 308
    .local v6, "size":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1a
    if-ge v0, v6, :cond_30

    .line 309
    invoke-virtual {v7, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v8

    if-eqz v8, :cond_2d

    .line 310
    invoke-virtual {v7, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 308
    :cond_2d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 315
    :cond_30
    const/4 v0, 0x0

    .line 316
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    new-array v5, v8, [I

    .line 317
    .local v5, "positions":[I
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "i$":Ljava/util/Iterator;
    :goto_3b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 318
    .local v3, "in":Ljava/lang/Integer;
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "i":I
    .local v1, "i":I
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v8, v5, v0

    move v0, v1

    .end local v1    # "i":I
    .restart local v0    # "i":I
    goto :goto_3b
.end method

.method public invalidateActionMode()V
    .registers 13

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 218
    iget-object v8, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionMode:Landroid/view/ActionMode;

    if-nez v8, :cond_7

    .line 266
    :goto_6
    return-void

    .line 222
    :cond_7
    iget-object v8, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    invoke-virtual {v8}, Landroid/widget/AbsListView;->getCheckedItemCount()I

    move-result v4

    .line 223
    .local v4, "selectedCount":I
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/ActionModeCallback;->getValidListItemCount()I

    move-result v5

    .line 225
    .local v5, "validListItemCount":I
    if-nez v5, :cond_17

    .line 226
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/ActionModeCallback;->finish()V

    goto :goto_6

    .line 229
    :cond_17
    if-lez v4, :cond_61

    if-ne v4, v5, :cond_61

    move v3, v6

    .line 231
    .local v3, "enableSelectAll":Z
    :goto_1c
    if-nez v4, :cond_63

    move v2, v6

    .line 233
    .local v2, "enableDeselectAll":Z
    :goto_1f
    iget-object v8, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {v8}, Landroid/view/ActionMode;->getCustomView()Landroid/view/View;

    move-result-object v1

    .line 234
    .local v1, "customView":Landroid/view/View;
    if-eqz v1, :cond_4e

    .line 236
    iget-object v8, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {v8}, Landroid/view/ActionMode;->getCustomView()Landroid/view/View;

    move-result-object v8

    const v9, 0x7f0a0076

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 238
    .local v0, "actionModeTitle":Landroid/widget/TextView;
    iget-object v8, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f0e00d6

    new-array v10, v7, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v6

    invoke-virtual {v8, v9, v10}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    .end local v0    # "actionModeTitle":Landroid/widget/TextView;
    :cond_4e
    iget-object v8, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mCheckBox:Landroid/widget/CheckBox;

    if-eqz v8, :cond_59

    .line 253
    iget-object v8, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mCheckBox:Landroid/widget/CheckBox;

    if-nez v3, :cond_65

    :goto_56
    invoke-virtual {v8, v7}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 265
    :cond_59
    iget-object v6, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionModeListener:Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;

    iget-object v7, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mMenu:Landroid/view/Menu;

    invoke-interface {v6, v7}, Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;->onPrepareActionMode(Landroid/view/Menu;)V

    goto :goto_6

    .end local v1    # "customView":Landroid/view/View;
    .end local v2    # "enableDeselectAll":Z
    .end local v3    # "enableSelectAll":Z
    :cond_61
    move v3, v7

    .line 229
    goto :goto_1c

    .restart local v3    # "enableSelectAll":Z
    :cond_63
    move v2, v7

    .line 231
    goto :goto_1f

    .restart local v1    # "customView":Landroid/view/View;
    .restart local v2    # "enableDeselectAll":Z
    :cond_65
    move v7, v6

    .line 253
    goto :goto_56
.end method

.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .registers 6
    .param p1, "mode"    # Landroid/view/ActionMode;
    .param p2, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 208
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionModeListener:Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mAbsListView:Landroid/widget/AbsListView;

    invoke-virtual {v1}, Landroid/widget/AbsListView;->getCheckedItemIds()[J

    move-result-object v1

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/ActionModeCallback;->getSelectedPositions()[I

    move-result-object v2

    invoke-interface {v0, p2, v1, v2}, Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;->onActionItemClicked(Landroid/view/MenuItem;[J[I)V

    .line 210
    const/4 v0, 0x1

    return v0
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .registers 9
    .param p1, "mode"    # Landroid/view/ActionMode;
    .param p2, "menu"    # Landroid/view/Menu;

    .prologue
    .line 69
    iput-object p1, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionMode:Landroid/view/ActionMode;

    .line 70
    iput-object p2, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mMenu:Landroid/view/Menu;

    .line 73
    iget-object v3, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionModeListener:Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;

    invoke-interface {v3, p2}, Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;->onInflateOptionsMenu(Landroid/view/Menu;)V

    .line 120
    iget-object v3, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    const v4, 0x7f040018

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 122
    .local v0, "actionModeView":Landroid/view/View;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/4 v5, -0x1

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    invoke-virtual {p1, v0}, Landroid/view/ActionMode;->setCustomView(Landroid/view/View;)V

    .line 125
    const v3, 0x7f0a0073

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 126
    .local v2, "selectAllLayout":Landroid/view/View;
    const v3, 0x7f0a0074

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 127
    .local v1, "selectAll":Landroid/view/View;
    const v3, 0x7f0a0075

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    iput-object v3, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mCheckBox:Landroid/widget/CheckBox;

    .line 128
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 129
    new-instance v3, Lcom/samsung/musicplus/widget/ActionModeCallback$3;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/widget/ActionModeCallback$3;-><init>(Lcom/samsung/musicplus/widget/ActionModeCallback;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iget-object v3, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mContext:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/samsung/musicplus/util/UiUtils;->setReferenceListBackgroundWithHover(Landroid/content/Context;Landroid/view/View;)V

    .line 186
    const/4 v3, 0x1

    return v3
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .registers 5
    .param p1, "mode"    # Landroid/view/ActionMode;

    .prologue
    .line 192
    iget-object v1, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mRootView:Landroid/view/View;

    const v2, 0x7f0a0073

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 193
    .local v0, "selectAllLayout":Landroid/view/View;
    if-eqz v0, :cond_10

    .line 194
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 196
    :cond_10
    iget-object v1, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mCheckBox:Landroid/widget/CheckBox;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 198
    iget-object v1, p0, Lcom/samsung/musicplus/widget/ActionModeCallback;->mActionModeListener:Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;

    invoke-interface {v1}, Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;->onDestroyActionMode()V

    .line 199
    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .registers 4
    .param p1, "mode"    # Landroid/view/ActionMode;
    .param p2, "menu"    # Landroid/view/Menu;

    .prologue
    .line 203
    const/4 v0, 0x1

    return v0
.end method
