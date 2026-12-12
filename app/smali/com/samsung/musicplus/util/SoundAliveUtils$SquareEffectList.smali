.class final enum Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;
.super Ljava/lang/Enum;
.source "SoundAliveUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/SoundAliveUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "SquareEffectList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

.field public static final enum AUTO:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

.field public static final enum CLASSIC:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

.field public static final enum CUSTOM:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

.field public static final enum JAZZ:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

.field public static final enum NORMAL:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

.field public static final enum POP:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

.field public static final enum ROCK:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;


# instance fields
.field private name:I

.field private value:I


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .prologue
    const/4 v9, 0x5

    const/4 v8, 0x4

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 60
    new-instance v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    const-string v1, "AUTO"

    const/16 v2, 0x63

    const v3, 0x7f0e003d

    invoke-direct {v0, v1, v5, v2, v3}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->AUTO:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    .line 61
    new-instance v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    const-string v1, "NORMAL"

    const v2, 0x7f0e0043

    invoke-direct {v0, v1, v6, v5, v2}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->NORMAL:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    .line 62
    new-instance v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    const-string v1, "CLASSIC"

    const v2, 0x7f0e0042

    invoke-direct {v0, v1, v7, v9, v2}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->CLASSIC:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    .line 63
    new-instance v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    const-string v1, "ROCK"

    const/4 v2, 0x3

    const v3, 0x7f0e003f

    invoke-direct {v0, v1, v2, v7, v3}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->ROCK:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    .line 64
    new-instance v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    const-string v1, "POP"

    const v2, 0x7f0e003e

    invoke-direct {v0, v1, v8, v6, v2}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->POP:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    .line 65
    new-instance v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    const-string v1, "JAZZ"

    const v2, 0x7f0e0041

    invoke-direct {v0, v1, v9, v8, v2}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->JAZZ:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    .line 66
    new-instance v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    const-string v1, "CUSTOM"

    const/4 v2, 0x6

    const/16 v3, 0xd

    const v4, 0x7f0e004e

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->CUSTOM:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    .line 59
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    sget-object v1, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->AUTO:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    aput-object v1, v0, v5

    sget-object v1, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->NORMAL:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    aput-object v1, v0, v6

    sget-object v1, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->CLASSIC:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    aput-object v1, v0, v7

    const/4 v1, 0x3

    sget-object v2, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->ROCK:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    aput-object v2, v0, v1

    sget-object v1, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->POP:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    aput-object v1, v0, v8

    sget-object v1, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->JAZZ:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    aput-object v1, v0, v9

    const/4 v1, 0x6

    sget-object v2, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->CUSTOM:Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    aput-object v2, v0, v1

    sput-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->$VALUES:[Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .registers 5
    .param p3, "effectValue"    # I
    .param p4, "effectName"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .prologue
    .line 72
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 73
    iput p3, p0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->value:I

    .line 74
    iput p4, p0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->name:I

    .line 75
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 59
    const-class v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    return-object v0
.end method

.method public static values()[Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;
    .registers 1

    .prologue
    .line 59
    sget-object v0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->$VALUES:[Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;

    return-object v0
.end method


# virtual methods
.method public getName()I
    .registers 2

    .prologue
    .line 78
    iget v0, p0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->name:I

    return v0
.end method

.method public getValue()I
    .registers 2

    .prologue
    .line 82
    iget v0, p0, Lcom/samsung/musicplus/util/SoundAliveUtils$SquareEffectList;->value:I

    return v0
.end method
