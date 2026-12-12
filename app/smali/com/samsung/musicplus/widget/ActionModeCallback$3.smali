.class Lcom/samsung/musicplus/widget/ActionModeCallback$3;
.super Ljava/lang/Object;
.source "ActionModeCallback.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/ActionModeCallback;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/ActionModeCallback;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/ActionModeCallback;)V
    .registers 2

    .prologue
    .line 129
    iput-object p1, p0, Lcom/samsung/musicplus/widget/ActionModeCallback$3;->this$0:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 132
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback$3;->this$0:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/ActionModeCallback;->access$000(Lcom/samsung/musicplus/widget/ActionModeCallback;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 133
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback$3;->this$0:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-static {v0, v1}, Lcom/samsung/musicplus/widget/ActionModeCallback;->access$100(Lcom/samsung/musicplus/widget/ActionModeCallback;Z)V

    .line 134
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback$3;->this$0:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/ActionModeCallback;->access$000(Lcom/samsung/musicplus/widget/ActionModeCallback;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 139
    :goto_1c
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback$3;->this$0:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/ActionModeCallback;->invalidateActionMode()V

    .line 140
    const v0, 0x8000

    invoke-virtual {p1, v0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    .line 141
    return-void

    .line 136
    :cond_28
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback$3;->this$0:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-static {v0, v2}, Lcom/samsung/musicplus/widget/ActionModeCallback;->access$100(Lcom/samsung/musicplus/widget/ActionModeCallback;Z)V

    .line 137
    iget-object v0, p0, Lcom/samsung/musicplus/widget/ActionModeCallback$3;->this$0:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/ActionModeCallback;->access$000(Lcom/samsung/musicplus/widget/ActionModeCallback;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_1c
.end method
