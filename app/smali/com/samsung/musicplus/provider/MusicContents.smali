.class public Lcom/samsung/musicplus/provider/MusicContents;
.super Ljava/lang/Object;
.source "MusicContents.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/provider/MusicContents$Audio;,
        Lcom/samsung/musicplus/provider/MusicContents$MediaColumns;,
        Lcom/samsung/musicplus/provider/MusicContents$MediaType;
    }
.end annotation


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.sori.music.library"

.field public static final CONTENT_AUTHORITY_SLASH:Ljava/lang/String; = "content://com.sori.music.library/"

.field public static DEFAULT_SONGS_SELECTION:Ljava/lang/String; = null

.field public static final DISABLE:Ljava/lang/String; = "disable"

.field public static final MUSIC_CONTENTS_URI:Landroid/net/Uri;

.field public static final MUSIC_CONTENTS_URI_WITHOUT_NOTIFY:Landroid/net/Uri;

.field public static final PARAM_NOTIFY_CHANGE:Ljava/lang/String; = "notifyChange"

.field public static SEARCH_CONTENT_URI:Landroid/net/Uri; = null

.field public static final UNKNOWN_STRING:Ljava/lang/String; = "<unknown>"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 56
    invoke-static {}, Lcom/samsung/musicplus/provider/MusicContents;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    .line 86
    sget-object v0, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    invoke-static {v0}, Lcom/samsung/musicplus/provider/MusicContents;->getNotifyDisabledUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI_WITHOUT_NOTIFY:Landroid/net/Uri;

    .line 99
    invoke-static {}, Lcom/samsung/musicplus/provider/MusicContents;->getSearchContentUri()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/provider/MusicContents;->SEARCH_CONTENT_URI:Landroid/net/Uri;

    .line 113
    const-string v0, "media_type&1=1"

    sput-object v0, Lcom/samsung/musicplus/provider/MusicContents;->DEFAULT_SONGS_SELECTION:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 256
    return-void
.end method

.method private static final getContentUri()Landroid/net/Uri;
    .registers 1

    const-string v0, "content://com.sori.music.library/audio/media"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public static getNotifyDisabledUri(Landroid/net/Uri;)Landroid/net/Uri;
    .registers 4
    .param p0, "uri"    # Landroid/net/Uri;

    .prologue
    .line 76
    if-nez p0, :cond_4

    .line 77
    const/4 v0, 0x0

    .line 79
    :goto_3
    return-object v0

    :cond_4
    invoke-virtual {p0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "notifyChange"

    const-string v2, "disable"

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    goto :goto_3
.end method

.method private static getSearchContentUri()Landroid/net/Uri;
    .registers 1

    const-string v0, "content://com.sori.music.library/audio/search/fancy"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method
