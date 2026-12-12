.class Lcom/samsung/musicplus/dialog/EditTitleDialog$1;
.super Ljava/lang/Object;
.source "EditTitleDialog.java"

# interfaces
.implements Landroid/text/InputFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/dialog/EditTitleDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/dialog/EditTitleDialog;)V
    .registers 2

    .prologue
    .line 95
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .registers 10
    .param p1, "source"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "dest"    # Landroid/text/Spanned;
    .param p5, "dstart"    # I
    .param p6, "dend"    # I

    .prologue
    const v2, 0x7f0e00d8

    .line 100
    invoke-static {p1}, Lcom/samsung/musicplus/util/EmojiList;->hasEmojiString(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 101
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$000(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/Toast;

    move-result-object v1

    if-eqz v1, :cond_23

    .line 102
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$000(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/Toast;->setText(I)V

    .line 103
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$000(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 105
    :cond_23
    const-string p1, ""

    .line 115
    .end local p1    # "source":Ljava/lang/CharSequence;
    :cond_25
    :goto_25
    return-object p1

    .line 107
    .restart local p1    # "source":Ljava/lang/CharSequence;
    :cond_26
    const-string v1, "[\\*/\\\\\\?:<>\\|\"]+"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 108
    .local v0, "ps":Ljava/util/regex/Pattern;
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 109
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$000(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/Toast;

    move-result-object v1

    if-eqz v1, :cond_50

    .line 110
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$000(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/Toast;->setText(I)V

    .line 111
    iget-object v1, p0, Lcom/samsung/musicplus/dialog/EditTitleDialog$1;->this$0:Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-static {v1}, Lcom/samsung/musicplus/dialog/EditTitleDialog;->access$000(Lcom/samsung/musicplus/dialog/EditTitleDialog;)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 113
    :cond_50
    const-string p1, ""

    goto :goto_25
.end method
