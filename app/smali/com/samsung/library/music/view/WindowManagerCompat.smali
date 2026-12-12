.class public Lcom/samsung/library/music/view/WindowManagerCompat;
.super Ljava/lang/Object;
.source "WindowManagerCompat.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setWindowStatusBarFlag(Landroid/app/Activity;)V
    .registers 3
    .param p0, "a"    # Landroid/app/Activity;

    .prologue
    .line 21
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 22
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    invoke-static {v0}, Lcom/sori/shim/S;->LayoutParams_get_privateFlags(Landroid/view/WindowManager$LayoutParams;)I

    move-result v1

    or-int/lit16 v1, v1, 0x2000

    invoke-static {v1, v0}, Lcom/sori/shim/S;->LayoutParams_put_privateFlags(ILandroid/view/WindowManager$LayoutParams;)V

    .line 23
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 24
    return-void
.end method

.method public static setWindowStatusBarFlag(Landroid/view/Window;Z)Z
    .registers 4
    .param p0, "window"    # Landroid/view/Window;
    .param p1, "isFull"    # Z

    .prologue
    .line 40
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 41
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    if-eqz p1, :cond_15

    .line 48
    invoke-static {v0}, Lcom/sori/shim/S;->LayoutParams_get_privateFlags(Landroid/view/WindowManager$LayoutParams;)I

    move-result v1

    xor-int/lit16 v1, v1, 0x2000

    invoke-static {v1, v0}, Lcom/sori/shim/S;->LayoutParams_put_privateFlags(ILandroid/view/WindowManager$LayoutParams;)V

    .line 59
    :goto_c
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 63
    const/16 v1, 0x100

    invoke-virtual {p0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 64
    return p1

    .line 50
    :cond_15
    invoke-static {v0}, Lcom/sori/shim/S;->LayoutParams_get_privateFlags(Landroid/view/WindowManager$LayoutParams;)I

    move-result v1

    or-int/lit16 v1, v1, 0x2000

    invoke-static {v1, v0}, Lcom/sori/shim/S;->LayoutParams_put_privateFlags(ILandroid/view/WindowManager$LayoutParams;)V

    goto :goto_c
.end method
