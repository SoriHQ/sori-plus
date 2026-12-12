.class public Lcom/samsung/musicplus/util/Version;
.super Ljava/lang/Object;
.source "Version.java"


# static fields
.field public static final ANDROID_UNDER_KITKAT:Z

.field public static final LIBRARY_API_1:Z

.field public static final LIBRARY_OVER_API_1:Z

.field public static final LIBRARY_OVER_API_2:Z

.field public static final PLAYER_VERSION:D = 2.0


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 10
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x13

    if-ge v0, v3, :cond_21

    move v0, v1

    :goto_9
    sput-boolean v0, Lcom/samsung/musicplus/util/Version;->ANDROID_UNDER_KITKAT:Z

    .line 19
    sget v0, Lcom/samsung/library/music/Build$VERSION;->CURRENT:I

    const/4 v3, 0x2

    if-le v0, v3, :cond_23

    move v0, v1

    :goto_11
    sput-boolean v0, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_2:Z

    .line 28
    sget v0, Lcom/samsung/library/music/Build$VERSION;->CURRENT:I

    if-le v0, v1, :cond_25

    move v0, v1

    :goto_18
    sput-boolean v0, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_1:Z

    .line 33
    sget v0, Lcom/samsung/library/music/Build$VERSION;->CURRENT:I

    if-ne v0, v1, :cond_27

    :goto_1e
    sput-boolean v1, Lcom/samsung/musicplus/util/Version;->LIBRARY_API_1:Z

    return-void

    :cond_21
    move v0, v2

    .line 10
    goto :goto_9

    :cond_23
    move v0, v2

    .line 19
    goto :goto_11

    :cond_25
    move v0, v2

    .line 28
    goto :goto_18

    :cond_27
    move v1, v2

    .line 33
    goto :goto_1e
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
