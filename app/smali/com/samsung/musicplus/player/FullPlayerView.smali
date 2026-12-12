.class public Lcom/samsung/musicplus/player/FullPlayerView;
.super Lcom/samsung/musicplus/player/PlayerView;
.source "FullPlayerView.java"

# interfaces
.implements Lcom/samsung/musicplus/player/LyricScrollView$OnLyricTouchListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;,
        Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;,
        Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;,
        Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;
    }
.end annotation


# static fields
.field private static final DEFAULT_NEXT_FOUCS_VIEW_ID:I = 0x7f0a00d6

.field private static final EAR_SHOCK_VOLUME_VALUE:I = 0xa

.field private static final GRADIENT_END_COLOR:I = -0xebebec

.field private static final GRADIENT_START_COLOR:I = -0x515152

.field private static final HIDE_VOLUME:I = 0x2

.field private static final HIDE_VOLUME_TIME:I = 0xbb8

.field public static final LYRIC_DECODED:I = 0x12c

.field public static final PLAY_NEXT:I = 0x67

.field public static final PLAY_PREV:I = 0x66

.field private static final POSTERIZED_FLAG:Z = true

.field private static final SAME_GENRE_QUERY_WHERE:Ljava/lang/String; = "is_music=1 AND genre_name=?"

.field private static final TAG:Ljava/lang/String; = "MusicUi"

.field private static final UPDATE_VOLUME_UI:I = 0x1

.field private static mAverageColors:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/net/Uri;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final PLAYER_SIDE_CAST_COLUMNS:[Ljava/lang/String;

.field private mAddPlaylist:Landroid/widget/ImageView;

.field private mAddToPlayListShowing:Z

.field private mAlbumArtAdapter:Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

.field private mAlbumArtUriListener:Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;

.field private mAlbumTop:Landroid/widget/TextView;

.field private mAlbumUriPosition:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private mArtistTop:Landroid/widget/TextView;

.field private mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

.field private mBackgroundColors:[I

.field private mBackgroundDrawable:Landroid/graphics/drawable/GradientDrawable;

.field private mBitmapBuffer:[I

.field private mCollectColor:Lcom/samsung/musicplus/util/bitmap/CollectColor;

.field private mEasyModePaddingLeft:I

.field private mEasyModePaddingRight:I

.field private mEasyModePaddingTop:I

.field private mEmptyViewStub:Landroid/view/View;

.field private mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

.field private mGLAlbumArtOnAnimationListener:Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

.field private mGLAlbumArtOnPublishImageListener:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

.field private mGLParticlesTouchNotifyListener:Lcom/samsung/musicplus/widget/TouchNotifyRelativeLayout$OnTouchNotifyListener;

.field private mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mHdmiConnected:Z

.field private mIsStarred:Z

.field private mIsVolumeBarShowing:Z

.field private mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

.field private mLyricDownOut:Landroid/view/animation/Animation;

.field private mLyricScroll:Landroid/widget/ScrollView;

.field private mLyricText:Landroid/widget/TextView;

.field private mLyricUpIn:Landroid/view/animation/Animation;

.field private mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

.field private mLyricViewShowing:Z

.field private mNoItemImageView:Landroid/widget/ImageView;

.field private mNoItemTextView:Landroid/widget/TextView;

.field private mNoUpdateAlbumArtPosition:Z

.field private mNowplayignQueryCompleteListener:Lcom/samsung/musicplus/player/NowPlayingCursorLoader$OnQueryCompleteListener;

.field private mOldAlbum:Landroid/widget/ImageView;

.field private final mOnClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;

.field private mParticlesInCoord:[F

.field private mParticlesOutCoord:[F

.field private mPreferences:Landroid/content/SharedPreferences;

.field private final mQueueReceiver:Landroid/content/BroadcastReceiver;

.field private mRecommendedMusicAdapter:Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

.field private mRepeatGroup:Landroid/widget/LinearLayout;

.field private mRepeatText:Landroid/widget/TextView;

.field private mShuffleGroup:Landroid/widget/LinearLayout;

.field private mShuffleText:Landroid/widget/TextView;

.field private mSideCastAdapter:Lcom/samsung/musicplus/player/PlayerSideCastAdapter;

.field private mSideCastGridView:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

.field private mSideCastTextView:Landroid/widget/TextView;

.field private mSideCastUpdater:Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;

.field private mSongCountString:Ljava/lang/String;

.field private mStarButton:Landroid/widget/ImageView;

.field private mTitleTop:Landroid/widget/TextView;

.field private mToast:Landroid/widget/Toast;

.field private mTopTitleView:Landroid/view/View;

.field private mUhaTagView:Landroid/widget/TextView;

.field private final mUiHandler:Landroid/os/Handler;

.field private mViewScreenCoordinates:[I

.field private mVolumeButton:Landroid/widget/ImageView;

.field private final mVolumeChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mVolumeDmrPanel:Landroid/view/View;

.field private mVolumePanel:Landroid/view/View;

.field private mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

.field private mVolumeSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

.field private mVolumeText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "root"    # Landroid/view/View;

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x1

    const/4 v1, -0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 877
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/PlayerView;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 133
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mIsStarred:Z

    .line 191
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumUriPosition:Landroid/util/SparseArray;

    .line 197
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesInCoord:[F

    .line 202
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I

    .line 208
    new-array v0, v2, [F

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesOutCoord:[F

    .line 235
    new-array v0, v2, [I

    fill-array-data v0, :array_c8

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mBackgroundColors:[I

    .line 240
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mBackgroundDrawable:Landroid/graphics/drawable/GradientDrawable;

    .line 380
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/FullPlayerView$2;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mQueueReceiver:Landroid/content/BroadcastReceiver;

    .line 390
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/FullPlayerView$3;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUiHandler:Landroid/os/Handler;

    .line 516
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$5;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/FullPlayerView$5;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumArtUriListener:Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;

    .line 523
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$6;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/FullPlayerView$6;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNowplayignQueryCompleteListener:Lcom/samsung/musicplus/player/NowPlayingCursorLoader$OnQueryCompleteListener;

    .line 561
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$7;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/FullPlayerView$7;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArtOnAnimationListener:Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    .line 627
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$8;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/FullPlayerView$8;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArtOnPublishImageListener:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .line 651
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$9;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/FullPlayerView$9;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLParticlesTouchNotifyListener:Lcom/samsung/musicplus/widget/TouchNotifyRelativeLayout$OnTouchNotifyListener;

    .line 729
    iput-boolean v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricViewShowing:Z

    .line 1354
    iput v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingLeft:I

    .line 1356
    iput v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingRight:I

    .line 1358
    iput v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingTop:I

    .line 1475
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddToPlayListShowing:Z

    .line 1665
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$13;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/FullPlayerView$13;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOnClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;

    .line 1794
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v2

    const-string v1, "album"

    aput-object v1, v0, v5

    const/4 v1, 0x4

    const-string v2, "artist"

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->PLAYER_SIDE_CAST_COLUMNS:[Ljava/lang/String;

    .line 2092
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mIsVolumeBarShowing:Z

    .line 2256
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$17;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/FullPlayerView$17;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 2357
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mHdmiConnected:Z

    .line 878
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->getInstance(Landroid/content/Context;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    .line 879
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const-string v1, "music_player_pref"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mPreferences:Landroid/content/SharedPreferences;

    .line 880
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;Lcom/samsung/musicplus/player/FullPlayerView$1;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGestureDetector:Landroid/view/GestureDetector;

    .line 882
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v1, v5}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamMaxVolume(I)I

    move-result v4

    const/4 v5, 0x0

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/content/Context;Landroid/view/View;ILcom/samsung/musicplus/player/FullPlayerView$1;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    .line 884
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/player/FullPlayerView;->initializeView(Landroid/view/View;)V

    .line 885
    return-void

    .line 235
    nop

    :array_c8
    .array-data 4
        -0x515152
        -0xebebec    # -1.9683E38f
    .end array-data
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/ImageView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOldAlbum:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/NowPlayingCursorLoader;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/player/FullPlayerView;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->refreshTopTitleView()V

    return-void
.end method

.method static synthetic access$1100(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/view/MotionEvent;Landroid/view/MotionEvent;)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p1, "x1"    # Landroid/view/MotionEvent;
    .param p2, "x2"    # Landroid/view/MotionEvent;

    .prologue
    .line 118
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/FullPlayerView;->handleMotionEvent(Landroid/view/MotionEvent;Landroid/view/MotionEvent;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/view/GestureDetector;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGestureDetector:Landroid/view/GestureDetector;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/util/SparseArray;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumUriPosition:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumArtAdapter:Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    return-object v0
.end method

.method static synthetic access$1602(Lcom/samsung/musicplus/player/FullPlayerView;Lcom/samsung/musicplus/player/GLAlbumArtAdapter;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p1, "x1"    # Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    .prologue
    .line 118
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumArtAdapter:Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumArtUriListener:Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;

    return-object v0
.end method

.method static synthetic access$1802(Lcom/samsung/musicplus/player/FullPlayerView;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p1, "x1"    # Z

    .prologue
    .line 118
    iput-boolean p1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNoUpdateAlbumArtPosition:Z

    return p1
.end method

.method static synthetic access$1900(Lcom/samsung/musicplus/player/FullPlayerView;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateGLAlbumartPosition()V

    return-void
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/library/music/audio/SecAudioManager;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    return-object v0
.end method

.method static synthetic access$2000()Ljava/util/HashMap;
    .registers 1

    .prologue
    .line 118
    sget-object v0, Lcom/samsung/musicplus/player/FullPlayerView;->mAverageColors:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$2100(Lcom/samsung/musicplus/player/FullPlayerView;I)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p1, "x1"    # I

    .prologue
    .line 118
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->setBackground(I)V

    return-void
.end method

.method static synthetic access$2200(Lcom/samsung/musicplus/player/FullPlayerView;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->hideLyricView()V

    return-void
.end method

.method static synthetic access$2300(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/graphics/Bitmap;)I
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p1, "x1"    # Landroid/graphics/Bitmap;

    .prologue
    .line 118
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->getAverageColor(Landroid/graphics/Bitmap;)I

    move-result v0

    return v0
.end method

.method static synthetic access$2400(Lcom/samsung/musicplus/player/FullPlayerView;)[I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mViewScreenCoordinates:[I

    return-object v0
.end method

.method static synthetic access$2500(Lcom/samsung/musicplus/player/FullPlayerView;)[F
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesInCoord:[F

    return-object v0
.end method

.method static synthetic access$2600(Lcom/samsung/musicplus/player/FullPlayerView;)[F
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mParticlesOutCoord:[F

    return-object v0
.end method

.method static synthetic access$2700(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    return-object v0
.end method

.method static synthetic access$2800(Lcom/samsung/musicplus/player/FullPlayerView;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddToPlayListShowing:Z

    return v0
.end method

.method static synthetic access$2900(Lcom/samsung/musicplus/player/FullPlayerView;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mIsVolumeBarShowing:Z

    return v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/content/SharedPreferences;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mPreferences:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method static synthetic access$3000(Lcom/samsung/musicplus/player/FullPlayerView;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->setInvisibleTitleView()V

    return-void
.end method

.method static synthetic access$3200(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/PlayerSideCastAdapter;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastAdapter:Lcom/samsung/musicplus/player/PlayerSideCastAdapter;

    return-object v0
.end method

.method static synthetic access$3300(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRecommendedMusicAdapter:Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    return-object v0
.end method

.method static synthetic access$3302(Lcom/samsung/musicplus/player/FullPlayerView;Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;)Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p1, "x1"    # Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    .prologue
    .line 118
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRecommendedMusicAdapter:Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    return-object p1
.end method

.method static synthetic access$3400(Lcom/samsung/musicplus/player/FullPlayerView;)[Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->PLAYER_SIDE_CAST_COLUMNS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3500(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/database/Cursor;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p1, "x1"    # Landroid/database/Cursor;

    .prologue
    .line 118
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateTotalCount(Landroid/database/Cursor;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/samsung/musicplus/player/FullPlayerView;I)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p1, "x1"    # I

    .prologue
    .line 118
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->setVolume(I)V

    return-void
.end method

.method static synthetic access$3700(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/SeekBar$OnSeekBarChangeListener;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    return-object v0
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/player/FullPlayerView;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->ensureLyricView()Z

    move-result v0

    return v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/TextView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricText:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/player/FullPlayerView;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricViewShowing:Z

    return v0
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/ScrollView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricScroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/player/FullPlayerView;I)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p1, "x1"    # I

    .prologue
    .line 118
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V

    return-void
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/LyricScrollView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    return-object v0
.end method

.method private changeVolume(I)V
    .registers 5
    .param p1, "volumeAdjust"    # I

    .prologue
    .line 2298
    if-eqz p1, :cond_1a

    .line 2300
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/samsung/library/music/audio/SecAudioManager;->adjustStreamVolume(III)V

    .line 2301
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 2302
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 2305
    :cond_1a
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->showVolumePanel()V

    .line 2306
    return-void
.end method

.method private doCheckInvalidCase()Z
    .registers 2

    .prologue
    .line 1411
    iget v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingTop:I

    if-ltz v0, :cond_c

    iget v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingLeft:I

    if-ltz v0, :cond_c

    iget v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingRight:I

    if-gez v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private doUpdateSeekBarView(Landroid/widget/SeekBar;)V
    .registers 4
    .param p1, "seekbar"    # Landroid/widget/SeekBar;

    .prologue
    .line 1428
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getSeekBarView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1429
    if-eqz p1, :cond_16

    .line 1430
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 1431
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getSeekBarListener()Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1433
    :cond_16
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->setSeekBar(Landroid/widget/SeekBar;)V

    .line 1434
    return-void
.end method

.method private ensureEasyModeView(Landroid/view/View;)V
    .registers 3
    .param p1, "root"    # Landroid/view/View;

    .prologue
    .line 1394
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleText:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    if-nez v0, :cond_1e

    .line 1395
    :cond_8
    const v0, 0x7f0a00d5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleText:Landroid/widget/TextView;

    .line 1396
    const v0, 0x7f0a00d8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    .line 1398
    :cond_1e
    return-void
.end method

.method private ensureLyricView()Z
    .registers 7

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 808
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricText:Landroid/widget/TextView;

    if-eqz v2, :cond_c

    move v2, v3

    .line 828
    :goto_b
    return v2

    .line 811
    :cond_c
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    .line 812
    .local v0, "root":Landroid/view/View;
    const v2, 0x7f0a00c4

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewStub;

    .line 814
    .local v1, "stub":Landroid/view/ViewStub;
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isNowPlayingListShown()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 815
    iput-boolean v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricViewShowing:Z

    .line 818
    :cond_21
    if-eqz v1, :cond_55

    .line 819
    invoke-virtual {v1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 820
    const v2, 0x7f0a004d

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/samsung/musicplus/player/LyricScrollView;

    iput-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    .line 822
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    const v5, 0x7f0a004f

    invoke-virtual {v2, v5}, Lcom/samsung/musicplus/player/LyricScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    iput-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricScroll:Landroid/widget/ScrollView;

    .line 823
    const v2, 0x7f0a0050

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricText:Landroid/widget/TextView;

    .line 824
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    invoke-virtual {v2, p0}, Lcom/samsung/musicplus/player/LyricScrollView;->setTabListener(Lcom/samsung/musicplus/player/LyricScrollView$OnLyricTouchListener;)V

    .line 825
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    invoke-virtual {v2, v4}, Lcom/samsung/musicplus/player/LyricScrollView;->setFocusable(Z)V

    move v2, v3

    .line 826
    goto :goto_b

    :cond_55
    move v2, v4

    .line 828
    goto :goto_b
.end method

.method private ensureTopTitleView()V
    .registers 4

    .prologue
    .line 1069
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    if-nez v1, :cond_1d

    .line 1070
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a00c5

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    .line 1071
    .local v0, "stub":Landroid/view/ViewStub;
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    .line 1072
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1074
    .end local v0    # "stub":Landroid/view/ViewStub;
    :cond_1d
    return-void
.end method

.method private ensureVolumePanel()Z
    .registers 6

    .prologue
    const/4 v2, 0x1

    .line 2143
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    if-eqz v1, :cond_c

    .line 2144
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    move v1, v2

    .line 2172
    :goto_b
    return v1

    .line 2148
    :cond_c
    const v1, 0x7f04004a

    const v3, 0x7f0a00e1

    invoke-direct {p0, v1, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->inflateVolumePanel(II)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    .line 2149
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    if-eqz v1, :cond_81

    .line 2150
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    .line 2151
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    const v3, 0x7f0a00e2

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeText:Landroid/widget/TextView;

    .line 2152
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    const v3, 0x7f0a00e3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    .line 2153
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v1, v3}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 2154
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamMaxVolume(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->setMax(I)V

    .line 2155
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isAudioShockWarningEnabled()Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->setVolumeSeekbarDualMode(Z)V

    .line 2156
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lcom/sori/shim/S;->ProgressBar_setDualColorProgress(Landroid/widget/ProgressBar;I)Z

    .line 2157
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f020097

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->setDualProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2159
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePanel:Landroid/view/View;

    const v3, 0x7f0a00e4

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 2160
    .local v0, "soundAlive":Landroid/view/View;
    new-instance v1, Lcom/samsung/musicplus/player/FullPlayerView$16;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/player/FullPlayerView$16;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move v1, v2

    .line 2170
    goto :goto_b

    .line 2172
    .end local v0    # "soundAlive":Landroid/view/View;
    :cond_81
    const/4 v1, 0x0

    goto :goto_b
.end method

.method private getAverageColor(Landroid/graphics/Bitmap;)I
    .registers 3
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 285
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mCollectColor:Lcom/samsung/musicplus/util/bitmap/CollectColor;

    if-nez v0, :cond_b

    .line 286
    new-instance v0, Lcom/samsung/musicplus/util/bitmap/CollectColor;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/bitmap/CollectColor;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mCollectColor:Lcom/samsung/musicplus/util/bitmap/CollectColor;

    .line 288
    :cond_b
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mCollectColor:Lcom/samsung/musicplus/util/bitmap/CollectColor;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/util/bitmap/CollectColor;->getImage(Landroid/graphics/Bitmap;)I

    move-result v0

    return v0
.end method

.method private getBackgroundStartColor(Landroid/graphics/Bitmap;)I
    .registers 3
    .param p1, "bm"    # Landroid/graphics/Bitmap;

    .prologue
    .line 321
    if-nez p1, :cond_6

    const v0, -0x515152

    :goto_5
    return v0

    :cond_6
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->getAverageColor(Landroid/graphics/Bitmap;)I

    move-result v0

    goto :goto_5
.end method

.method private getLyricLoader()Lcom/samsung/musicplus/util/LyricsLoader;
    .registers 2

    .prologue
    .line 704
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/ID3TagLyricParser;->getInstance(Landroid/content/Context;)Lcom/samsung/musicplus/util/ID3TagLyricParser;

    move-result-object v0

    return-object v0
.end method

.method private getRandomSongs()[J
    .registers 15

    .prologue
    const/4 v13, 0x1

    const/4 v12, 0x0

    .line 1998
    const-string v0, "MusicSideCast"

    const-string v1, "findSimilarSongGroup, chooseRandomSongIds()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2000
    const/4 v6, 0x0

    .line 2001
    .local v6, "c":Landroid/database/Cursor;
    const/4 v8, 0x0

    .line 2003
    .local v8, "ids":[J
    :try_start_b
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->PLAYER_SIDE_CAST_COLUMNS:[Ljava/lang/String;

    const-string v3, "title != \'\' AND is_music=1"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 2005
    invoke-static {v6}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J
    :try_end_20
    .catchall {:try_start_b .. :try_end_20} :catchall_32

    move-result-object v8

    .line 2007
    if-eqz v6, :cond_26

    .line 2008
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 2012
    :cond_26
    array-length v11, v8

    .line 2015
    .local v11, "size":I
    const/4 v9, 0x1

    .line 2017
    .local v9, "loop":I
    if-nez v11, :cond_39

    .line 2018
    const-string v0, "MusicSideCast"

    const-string v1, "findSimilarSongGroup - ramdomsong is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2032
    :cond_31
    return-object v12

    .line 2007
    .end local v9    # "loop":I
    .end local v11    # "size":I
    :catchall_32
    move-exception v0

    if-eqz v6, :cond_38

    .line 2008
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_38
    throw v0

    .line 2020
    .restart local v9    # "loop":I
    .restart local v11    # "size":I
    :cond_39
    if-ne v11, v13, :cond_54

    .line 2021
    new-array v12, v13, [J

    .line 2027
    .local v12, "temp":[J
    :goto_3d
    new-instance v10, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {v10, v0, v1}, Ljava/util/Random;-><init>(J)V

    .line 2028
    .local v10, "rand":Ljava/util/Random;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_47
    if-ge v7, v9, :cond_31

    .line 2029
    invoke-virtual {v10, v11}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    aget-wide v0, v8, v0

    aput-wide v0, v12, v7

    .line 2028
    add-int/lit8 v7, v7, 0x1

    goto :goto_47

    .line 2023
    .end local v7    # "i":I
    .end local v10    # "rand":Ljava/util/Random;
    .end local v12    # "temp":[J
    :cond_54
    div-int/lit8 v9, v11, 0x2

    .line 2024
    new-array v12, v9, [J

    .restart local v12    # "temp":[J
    goto :goto_3d
.end method

.method private getSimilarGenreSongs(Ljava/lang/String;)[J
    .registers 10
    .param p1, "genre"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    .line 1968
    if-nez p1, :cond_c

    .line 1970
    const-string v0, "MusicSideCast"

    const-string v1, "findSimilarSongGroup, genre is null. So it will go to random music."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v7

    .line 1992
    :cond_b
    :goto_b
    return-object v0

    .line 1975
    :cond_c
    const-string v0, "MusicSideCast"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "findSimilarSongGroup, genre : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1977
    const/4 v6, 0x0

    .line 1979
    .local v6, "c":Landroid/database/Cursor;
    :try_start_25
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->PLAYER_SIDE_CAST_COLUMNS:[Ljava/lang/String;

    const-string v3, "is_music=1 AND genre_name=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 1984
    if-eqz v6, :cond_44

    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I
    :try_end_41
    .catchall {:try_start_25 .. :try_end_41} :catchall_57

    move-result v0

    if-gtz v0, :cond_4c

    .line 1990
    :cond_44
    if-eqz v6, :cond_4a

    .line 1991
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 1992
    const/4 v6, 0x0

    :cond_4a
    move-object v0, v7

    goto :goto_b

    .line 1987
    :cond_4c
    :try_start_4c
    invoke-static {v6}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_57

    move-result-object v0

    .line 1990
    if-eqz v6, :cond_b

    .line 1991
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 1992
    const/4 v6, 0x0

    goto :goto_b

    .line 1990
    :catchall_57
    move-exception v0

    if-eqz v6, :cond_5e

    .line 1991
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 1992
    const/4 v6, 0x0

    :cond_5e
    throw v0
.end method

.method private getSimilarSongsQuerySelection()Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;
    .registers 8

    .prologue
    const/4 v4, 0x0

    .line 1927
    new-instance v1, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;

    invoke-direct {v1}, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;-><init>()V

    .line 1929
    .local v1, "info":Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;
    const/4 v2, -0x1

    .line 1931
    .local v2, "mood":I
    sget-object v5, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    iput-object v5, v1, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->uri:Landroid/net/Uri;

    .line 1932
    iget-object v5, p0, Lcom/samsung/musicplus/player/FullPlayerView;->PLAYER_SIDE_CAST_COLUMNS:[Ljava/lang/String;

    iput-object v5, v1, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->projection:[Ljava/lang/String;

    .line 1935
    if-ltz v2, :cond_22

    .line 1936
    iget-object v5, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v5, v2}, Lcom/samsung/musicplus/util/UiUtils;->getSameMoodSongIds(Landroid/content/Context;I)[J

    move-result-object v3

    .line 1937
    .local v3, "songs":[J
    const-string v5, "_id"

    invoke-static {v5, v3}, Lcom/samsung/musicplus/util/UiUtils;->convertAudioIdsToSelection(Ljava/lang/String;[J)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->selection:Ljava/lang/String;

    .line 1938
    iput-object v4, v1, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->selectionArgs:[Ljava/lang/String;

    .line 1965
    .end local v1    # "info":Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;
    :cond_21
    :goto_21
    return-object v1

    .line 1940
    .end local v3    # "songs":[J
    .restart local v1    # "info":Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;
    :cond_22
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getGenre()Ljava/lang/String;

    move-result-object v0

    .line 1941
    .local v0, "genre":Ljava/lang/String;
    const-string v5, "is_music=1 AND genre_name=?"

    iput-object v5, v1, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->selection:Ljava/lang/String;

    .line 1942
    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    iput-object v5, v1, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->selectionArgs:[Ljava/lang/String;

    .line 1946
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->getSimilarGenreSongs(Ljava/lang/String;)[J

    move-result-object v3

    .line 1947
    .restart local v3    # "songs":[J
    if-nez v3, :cond_21

    .line 1948
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getRandomSongs()[J

    move-result-object v3

    .line 1953
    if-nez v3, :cond_40

    move-object v1, v4

    .line 1954
    goto :goto_21

    .line 1961
    :cond_40
    const-string v5, "_id"

    invoke-static {v5, v3}, Lcom/samsung/musicplus/util/UiUtils;->convertAudioIdsToSelection(Ljava/lang/String;[J)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->selection:Ljava/lang/String;

    .line 1962
    iput-object v4, v1, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->selectionArgs:[Ljava/lang/String;

    goto :goto_21
.end method

.method private handleAlbumFlingEvent(I)V
    .registers 8
    .param p1, "direction"    # I

    .prologue
    .line 325
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getAlbumArtView()Landroid/widget/ImageView;

    move-result-object v0

    .line 326
    .local v0, "albumArt":Landroid/widget/ImageView;
    invoke-virtual {v0}, Landroid/widget/ImageView;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 378
    :goto_a
    return-void

    .line 330
    :cond_b
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOldAlbum:Landroid/widget/ImageView;

    if-nez v4, :cond_45

    .line 333
    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOldAlbum:Landroid/widget/ImageView;

    .line 334
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOldAlbum:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOldAlbum:Landroid/widget/ImageView;

    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 336
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOldAlbum:Landroid/widget/ImageView;

    const v5, 0x7f020028

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 337
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v4

    const v5, 0x7f0a00c3

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 339
    .local v1, "albumRoom":Landroid/view/ViewGroup;
    if-eqz v1, :cond_45

    .line 340
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOldAlbum:Landroid/widget/ImageView;

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 346
    .end local v1    # "albumRoom":Landroid/view/ViewGroup;
    :cond_45
    const/16 v4, 0x67

    if-ne p1, v4, :cond_76

    .line 347
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v5, 0x7f05000b

    invoke-static {v4, v5}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    .line 348
    .local v2, "in":Landroid/view/animation/Animation;
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v5, 0x7f05000c

    invoke-static {v4, v5}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v3

    .line 353
    .local v3, "out":Landroid/view/animation/Animation;
    :goto_5b
    new-instance v4, Lcom/samsung/musicplus/player/FullPlayerView$1;

    invoke-direct {v4, p0, p1, v2}, Lcom/samsung/musicplus/player/FullPlayerView$1;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;ILandroid/view/animation/Animation;)V

    invoke-virtual {v3, v4}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 375
    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V

    .line 376
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOldAlbum:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 377
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOldAlbum:Landroid/widget/ImageView;

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_a

    .line 350
    .end local v2    # "in":Landroid/view/animation/Animation;
    .end local v3    # "out":Landroid/view/animation/Animation;
    :cond_76
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v5, 0x7f05000a

    invoke-static {v4, v5}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    .line 351
    .restart local v2    # "in":Landroid/view/animation/Animation;
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v5, 0x7f05000d

    invoke-static {v4, v5}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v3

    .restart local v3    # "out":Landroid/view/animation/Animation;
    goto :goto_5b
.end method

.method private handleMotionEvent(Landroid/view/MotionEvent;Landroid/view/MotionEvent;)V
    .registers 7
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;

    .prologue
    .line 444
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 445
    .local v0, "distX":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 447
    .local v1, "distY":F
    cmpl-float v2, v0, v1

    if-lez v2, :cond_38

    const/high16 v2, 0x42c80000    # 100.0f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_38

    .line 448
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isLyricViewShowing()Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 449
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V

    .line 451
    :cond_2e
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->refreshTopTitleView()V

    .line 456
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getAlbumView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 465
    :cond_38
    return-void
.end method

.method private hasTopTitleView()Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 1062
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a00c5

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_12

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    if-eqz v1, :cond_13

    :cond_12
    :goto_12
    return v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_12
.end method

.method private hideLyricView()V
    .registers 2

    .prologue
    .line 800
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/LyricScrollView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_18

    .line 801
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/LyricScrollView;->clearAnimation()V

    .line 802
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V

    .line 803
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->refreshTopTitleView()V

    .line 805
    :cond_18
    return-void
.end method

.method private inflateVolumePanel(II)Landroid/view/View;
    .registers 8
    .param p1, "layout"    # I
    .param p2, "panelId"    # I

    .prologue
    .line 2333
    const/4 v3, 0x1

    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    if-ne v3, v4, :cond_2b

    .line 2335
    const v2, 0x7f0a00be

    .line 2342
    .local v2, "volumnRoot":I
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-static {v4, p1, v3}, Landroid/view/ViewStub;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 2344
    .local v0, "buttonRoot":Landroid/view/View;
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 2346
    .local v1, "target":Landroid/view/View;
    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 2347
    .end local v0    # "buttonRoot":Landroid/view/View;
    .end local v1    # "target":Landroid/view/View;
    .end local v2    # "volumnRoot":I
    :goto_2a
    return-object v1

    .line 2339
    :cond_2b
    const/4 v1, 0x0

    goto :goto_2a
.end method

.method private initEasyModeViewAttr()V
    .registers 3

    .prologue
    .line 1401
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->doCheckInvalidCase()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 1402
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0c015a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingTop:I

    .line 1404
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0c0158

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingLeft:I

    .line 1406
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0c0159

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingRight:I

    .line 1409
    :cond_33
    return-void
.end method

.method private initGLGallery(Landroid/view/View;)V
    .registers 8
    .param p1, "root"    # Landroid/view/View;

    .prologue
    const/16 v5, 0x8

    const/4 v4, 0x0

    .line 1700
    sget-object v2, Lcom/samsung/musicplus/player/FullPlayerView;->mAverageColors:Ljava/util/HashMap;

    if-nez v2, :cond_e

    .line 1701
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    sput-object v2, Lcom/samsung/musicplus/player/FullPlayerView;->mAverageColors:Ljava/util/HashMap;

    .line 1704
    :cond_e
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020028

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1707
    .local v0, "defaultAlbumArt":Landroid/graphics/Bitmap;
    const v2, 0x7f0a004a

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/samsung/musicplus/glwidget/GLGalleryView;

    iput-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    .line 1709
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    if-eqz v2, :cond_5a

    .line 1710
    const v2, 0x7f0a0049

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1711
    .local v1, "view":Landroid/view/View;
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1713
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v2, v4}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setVisibility(I)V

    .line 1714
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v2, v4}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setOpaque(Z)V

    .line 1716
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v2, v0}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setDefaultAlbumArt(Landroid/graphics/Bitmap;)V

    .line 1718
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArtOnAnimationListener:Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;

    invoke-interface {v2, v3}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setOnAnimationListener(Lcom/samsung/musicplus/glwidget/GLGalleryView$OnAnimationListener;)V

    .line 1720
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setAdapterWrap(Z)V

    .line 1722
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    new-instance v3, Lcom/samsung/musicplus/player/FullPlayerView$14;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/player/FullPlayerView$14;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    invoke-interface {v2, v3}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1730
    .end local v1    # "view":Landroid/view/View;
    :cond_5a
    const v2, 0x7f0a00dc

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/samsung/musicplus/glwidget/GLGalleryView;

    iput-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    .line 1732
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    if-eqz v2, :cond_a4

    .line 1733
    const v2, 0x7f0a00db

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1734
    .restart local v1    # "view":Landroid/view/View;
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1736
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v2, v4}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setVisibility(I)V

    .line 1737
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v2, v4}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setOpaque(Z)V

    .line 1740
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v2, v0}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setDefaultAlbumArt(Landroid/graphics/Bitmap;)V

    .line 1743
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRecommendedMusicAdapter:Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    if-eqz v2, :cond_8d

    .line 1744
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRecommendedMusicAdapter:Lcom/samsung/musicplus/player/GLRecommendedMusicAdapter;

    invoke-interface {v2, v3}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setAdapter(Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;)V

    .line 1746
    :cond_8d
    new-instance v2, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/content/ContentResolver;)V

    iput-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastUpdater:Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;

    .line 1748
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    new-instance v3, Lcom/samsung/musicplus/player/FullPlayerView$15;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/player/FullPlayerView$15;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    invoke-interface {v2, v3}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1773
    .end local v1    # "view":Landroid/view/View;
    :cond_a4
    return-void
.end method

.method private initSideCastView(Landroid/view/View;)V
    .registers 7
    .param p1, "root"    # Landroid/view/View;

    .prologue
    .line 1681
    const v0, 0x7f0a00db

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastGridView:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .line 1682
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastGridView:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    if-nez v0, :cond_10

    .line 1691
    :goto_f
    return-void

    .line 1686
    :cond_10
    new-instance v0, Lcom/samsung/musicplus/player/PlayerSideCastAdapter;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f040045

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/samsung/musicplus/player/PlayerSideCastAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastAdapter:Lcom/samsung/musicplus/player/PlayerSideCastAdapter;

    .line 1688
    new-instance v0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastUpdater:Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;

    .line 1689
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastGridView:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastAdapter:Lcom/samsung/musicplus/player/PlayerSideCastAdapter;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1690
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastGridView:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mOnClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setOnItemClickListener(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;)V

    goto :goto_f
.end method

.method private initializeTopTitleView(Landroid/view/View;Z)V
    .registers 6
    .param p1, "v"    # Landroid/view/View;
    .param p2, "enableAirView"    # Z

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 1082
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTitleTop:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mArtistTop:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    .line 1110
    :cond_a
    :goto_a
    return-void

    .line 1086
    :cond_b
    const v0, 0x7f0a00de

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTitleTop:Landroid/widget/TextView;

    .line 1093
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTitleTop:Landroid/widget/TextView;

    if-eqz v0, :cond_24

    .line 1094
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTitleTop:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 1095
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTitleTop:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 1098
    :cond_24
    const v0, 0x7f0a00df

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mArtistTop:Landroid/widget/TextView;

    .line 1099
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mArtistTop:Landroid/widget/TextView;

    if-eqz v0, :cond_38

    .line 1100
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mArtistTop:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 1103
    :cond_38
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumTop:Landroid/widget/TextView;

    if-nez v0, :cond_a

    .line 1104
    const v0, 0x7f0a00e0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumTop:Landroid/widget/TextView;

    .line 1106
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumTop:Landroid/widget/TextView;

    if-eqz v0, :cond_a

    .line 1107
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumTop:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    goto :goto_a
.end method

.method private initializeView(Landroid/view/View;)V
    .registers 5
    .param p1, "root"    # Landroid/view/View;

    .prologue
    const v2, 0x7f0a00d6

    .line 963
    const-string v0, "MusicUi"

    const-string v1, "initializeView"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 964
    const v0, 0x7f0a00d2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    .line 965
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_23

    .line 966
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 967
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 970
    :cond_23
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    .line 971
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_66

    .line 972
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 973
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isSupportFavorite()Z

    move-result v0

    if-eqz v0, :cond_ad

    const/4 v0, 0x0

    :goto_3d
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 974
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_66

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-ne v0, v1, :cond_66

    .line 977
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    const v1, 0x7f0a00b2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setNextFocusDownId(I)V

    .line 978
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getSeekBarView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 985
    :cond_66
    const v0, 0x7f0a00d0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddPlaylist:Landroid/widget/ImageView;

    .line 986
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddPlaylist:Landroid/widget/ImageView;

    if-eqz v0, :cond_b0

    .line 987
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddPlaylist:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 994
    :cond_7a
    :goto_7a
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v1, 0x7f050006

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricDownOut:Landroid/view/animation/Animation;

    .line 995
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v1, 0x7f050007

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricUpIn:Landroid/view/animation/Animation;

    .line 997
    const v0, 0x7f0a00d4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleGroup:Landroid/widget/LinearLayout;

    .line 998
    const v0, 0x7f0a00d7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatGroup:Landroid/widget/LinearLayout;

    .line 1001
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->initGLGallery(Landroid/view/View;)V

    .line 1006
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateEasyModeView()V

    .line 1007
    return-void

    .line 973
    :cond_ad
    const/16 v0, 0x8

    goto :goto_3d

    .line 989
    :cond_b0
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    const-string v1, "add_to_playlist"

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    if-eqz v0, :cond_7a

    .line 991
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->hideAddToPlaylist(Z)V

    goto :goto_7a
.end method

.method private isHdmiConnected()Z
    .registers 2

    .prologue
    .line 2366
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mHdmiConnected:Z

    return v0
.end method

.method private isSupportAddPlayList()Z
    .registers 3

    .prologue
    .line 1189
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v0

    .line 1190
    .local v0, "listType":I
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v1, 0x1

    :goto_d
    return v1

    :cond_e
    const/4 v1, 0x0

    goto :goto_d
.end method

.method private isSupportFavorite()Z
    .registers 3

    .prologue
    .line 1184
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v0

    .line 1185
    .local v0, "listType":I
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v1, 0x1

    :goto_d
    return v1

    :cond_e
    const/4 v1, 0x0

    goto :goto_d
.end method

.method private refreshTopTitleView()V
    .registers 2

    .prologue
    .line 1031
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->hasTopTitleView()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1032
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateTopTitleView()V

    .line 1033
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateTopTitleInfo()V

    .line 1034
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibleIfLyricOn()V

    .line 1036
    :cond_f
    return-void
.end method

.method private resetHideVolumeTimer()V
    .registers 5

    .prologue
    const/4 v3, 0x2

    .line 2248
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 2249
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUiHandler:Landroid/os/Handler;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2250
    return-void
.end method

.method private setBackground(I)V
    .registers 4
    .param p1, "color"    # I

    .prologue
    .line 248
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mBackgroundColors:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 249
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mBackgroundDrawable:Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    .line 250
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mBackgroundDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mBackgroundColors:[I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 251
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mBackgroundDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 252
    return-void
.end method

.method private setButtonsNextFocus(I)V
    .registers 5
    .param p1, "nextViewId"    # I

    .prologue
    .line 861
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    if-eqz v2, :cond_9

    .line 862
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setNextFocusDownId(I)V

    .line 865
    :cond_9
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getShuffleButtonView()Landroid/widget/ImageView;

    move-result-object v1

    .line 866
    .local v1, "shuffle":Landroid/widget/ImageView;
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getRepeatButtonView()Landroid/widget/ImageView;

    move-result-object v0

    .line 868
    .local v0, "repeat":Landroid/widget/ImageView;
    if-eqz v1, :cond_16

    .line 869
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setNextFocusUpId(I)V

    .line 871
    :cond_16
    if-eqz v0, :cond_1b

    .line 872
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setNextFocusUpId(I)V

    .line 874
    :cond_1b
    return-void
.end method

.method private setEmptyView()V
    .registers 3

    .prologue
    .line 2042
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEmptyViewStub:Landroid/view/View;

    if-nez v0, :cond_1e

    .line 2043
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a0061

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEmptyViewStub:Landroid/view/View;

    .line 2044
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEmptyViewStub:Landroid/view/View;

    instance-of v0, v0, Landroid/view/ViewStub;

    if-eqz v0, :cond_1e

    .line 2045
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEmptyViewStub:Landroid/view/View;

    check-cast v0, Landroid/view/ViewStub;

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 2048
    :cond_1e
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEmptyViewStub:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2049
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->setEmptyViewText()V

    .line 2050
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->setEmptyViewIcon()V

    .line 2051
    return-void
.end method

.method private setEmptyViewIcon()V
    .registers 3

    .prologue
    .line 2063
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a0044

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNoItemImageView:Landroid/widget/ImageView;

    .line 2064
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNoItemImageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2065
    return-void
.end method

.method private setInvisibleEmptyView()V
    .registers 3

    .prologue
    .line 2068
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEmptyViewStub:Landroid/view/View;

    if-eqz v0, :cond_b

    .line 2069
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEmptyViewStub:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2071
    :cond_b
    return-void
.end method

.method private setInvisibleTitleView()V
    .registers 4

    .prologue
    const/4 v2, 0x4

    .line 1132
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    if-eqz v0, :cond_a

    .line 1133
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1135
    :cond_a
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isSideCastView()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 1136
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a00c7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1139
    :cond_1e
    return-void
.end method

.method private setVisibilityListButton(Z)V
    .registers 4
    .param p1, "easyMode"    # Z

    .prologue
    .line 1629
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getListButtonView()Landroid/view/View;

    move-result-object v0

    .line 1631
    .local v0, "v":Landroid/view/View;
    if-nez v0, :cond_7

    .line 1642
    :cond_6
    :goto_6
    return-void

    .line 1635
    :cond_7
    if-eqz p1, :cond_e

    .line 1636
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    .line 1638
    :cond_e
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getAlbumViewVisibility()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1639
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6
.end method

.method private setVisibilityLyricView(I)V
    .registers 4
    .param p1, "visible"    # I

    .prologue
    const v0, 0x7f0a00d6

    .line 841
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    if-eqz v1, :cond_18

    .line 842
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    invoke-virtual {v1, p1}, Lcom/samsung/musicplus/player/LyricScrollView;->setVisibility(I)V

    .line 843
    if-nez p1, :cond_14

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/LyricScrollView;->getId()I

    move-result v0

    :cond_14
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->setButtonsNextFocus(I)V

    .line 848
    :goto_17
    return-void

    .line 846
    :cond_18
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->setButtonsNextFocus(I)V

    goto :goto_17
.end method

.method private setVolume(I)V
    .registers 5
    .param p1, "progress"    # I

    .prologue
    .line 2314
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/samsung/library/music/audio/SecAudioManager;->setStreamVolume(III)V

    .line 2315
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->showVolumePanel()V

    .line 2316
    return-void
.end method

.method private showAddToPlaylistView()V
    .registers 7

    .prologue
    const v5, 0x7f060001

    const/high16 v4, 0x7f060000

    const/4 v3, 0x1

    .line 1481
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->hideVolumePanel()V

    .line 1482
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getAlbumViewVisibility()Z

    move-result v2

    if-nez v2, :cond_12

    .line 1483
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->togglePlayerView()V

    .line 1486
    :cond_12
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isLyricViewShowing()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 1487
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mKeepLyricShowingState:Z

    .line 1488
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->toggleLyricView()Z

    .line 1491
    :cond_1d
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    .line 1492
    .local v1, "manager":Landroid/app/FragmentManager;
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddToPlayListShowing:Z

    .line 1493
    const-string v2, "add_to_playlist"

    invoke-virtual {v1, v2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_30

    .line 1505
    :goto_2f
    return-void

    .line 1496
    :cond_30
    invoke-virtual {v1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    .line 1497
    .local v0, "ft":Landroid/app/FragmentTransaction;
    invoke-virtual {v0, v4, v5, v4, v5}, Landroid/app/FragmentTransaction;->setCustomAnimations(IIII)Landroid/app/FragmentTransaction;

    .line 1499
    const-string v2, "add_to_playlist"

    invoke-virtual {v0, v2}, Landroid/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 1500
    const v2, 0x7f0a00be

    invoke-static {}, Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;->getNewInstance()Landroid/app/Fragment;

    move-result-object v3

    const-string v4, "add_to_playlist"

    invoke-virtual {v0, v2, v3, v4}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 1502
    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    .line 1504
    const v2, 0x7f0a005f

    invoke-direct {p0, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->setButtonsNextFocus(I)V

    goto :goto_2f
.end method

.method private showToast(Ljava/lang/String;)V
    .registers 4
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 2178
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mToast:Landroid/widget/Toast;

    if-nez v0, :cond_13

    .line 2179
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mToast:Landroid/widget/Toast;

    .line 2184
    :goto_d
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2185
    return-void

    .line 2181
    :cond_13
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    .line 2182
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0, v1}, Landroid/widget/Toast;->setDuration(I)V

    goto :goto_d
.end method

.method private toggleStarred()V
    .registers 7

    .prologue
    .line 1645
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentAudioId()J

    move-result-wide v2

    iget-boolean v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mIsStarred:Z

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/samsung/musicplus/util/FileOperationTask;->toggleFavorites(Landroid/content/Context;Ljava/lang/String;JZZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mIsStarred:Z

    .line 1647
    return-void
.end method

.method private toggleVolumePannel()V
    .registers 4

    .prologue
    .line 2076
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamVolume(I)I

    move-result v0

    .line 2078
    .local v0, "streamVolume":I
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->toggleNormal()V

    .line 2079
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeBar(I)V

    .line 2090
    return-void
.end method

.method private updateButtonThumbnailImage(Landroid/net/Uri;)V
    .registers 6
    .param p1, "albumArtUri"    # Landroid/net/Uri;

    .prologue
    .line 1252
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getThumbnailButtonView()Landroid/view/View;

    move-result-object v1

    .line 1254
    .local v1, "v":Landroid/view/View;
    if-eqz v1, :cond_12

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_12

    .line 1255
    if-nez p1, :cond_13

    .line 1256
    const/4 v2, 0x0

    invoke-super {p0, v2}, Lcom/samsung/musicplus/player/PlayerView;->updateButtonThumbnailImage(Landroid/graphics/Bitmap;)V

    .line 1279
    :cond_12
    :goto_12
    return-void

    .line 1258
    :cond_13
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1259
    .local v0, "b":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_21

    .line 1260
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateButtonThumbnailImage(Landroid/graphics/Bitmap;)V

    goto :goto_12

    .line 1262
    :cond_21
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    move-result-object v2

    new-instance v3, Lcom/samsung/musicplus/player/FullPlayerView$12;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/player/FullPlayerView$12;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    invoke-virtual {v2, p1, v3}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->loadBitmap(Landroid/net/Uri;Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    goto :goto_12
.end method

.method private updateEasyModeView()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1379
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 1380
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->ensureEasyModeView(Landroid/view/View;)V

    .line 1381
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->initEasyModeViewAttr()V

    .line 1383
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleText:Landroid/widget/TextView;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    if-eqz v0, :cond_26

    .line 1384
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1385
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1387
    :cond_26
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateShuffleGroupPadding(Z)V

    .line 1388
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateRepeatGroupPadding(Z)V

    .line 1389
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a00d9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->doUpdateSeekBarView(Landroid/widget/SeekBar;)V

    .line 1391
    :cond_3c
    return-void
.end method

.method private updateExtraButtons()V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 1194
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddPlaylist:Landroid/widget/ImageView;

    if-eqz v0, :cond_11

    .line 1195
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddPlaylist:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isSupportAddPlayList()Z

    move-result v0

    if-eqz v0, :cond_21

    move v0, v1

    :goto_e
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1197
    :cond_11
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_20

    .line 1198
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isSupportFavorite()Z

    move-result v2

    if-eqz v2, :cond_23

    :goto_1d
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1200
    :cond_20
    return-void

    .line 1195
    :cond_21
    const/4 v0, 0x4

    goto :goto_e

    .line 1198
    :cond_23
    const/16 v1, 0x8

    goto :goto_1d
.end method

.method private updateGLAlbumartPosition()V
    .registers 4

    .prologue
    .line 555
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateGLAlbumartPosition skipped: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNoUpdateAlbumArtPosition:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNoUpdateAlbumArtPosition:Z

    if-nez v0, :cond_27

    .line 557
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListPosition()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setSelection(I)V

    .line 559
    :cond_27
    return-void
.end method

.method private updateLyricsView()V
    .registers 6

    .prologue
    const/4 v4, 0x4

    .line 711
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mPreferences:Landroid/content/SharedPreferences;

    const-string v2, "lyric"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_43

    .line 712
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    if-eqz v1, :cond_13

    .line 713
    invoke-direct {p0, v4}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V

    .line 716
    :cond_13
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getLyricLoader()Lcom/samsung/musicplus/util/LyricsLoader;

    move-result-object v0

    .line 717
    .local v0, "loader":Lcom/samsung/musicplus/util/LyricsLoader;
    if-eqz v0, :cond_42

    .line 718
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUiHandler:Landroid/os/Handler;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentPath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/samsung/musicplus/util/LyricsLoader;->loadLyrics(Landroid/os/Handler;Ljava/lang/String;)V

    .line 719
    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateLyricsView : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 727
    .end local v0    # "loader":Lcom/samsung/musicplus/util/LyricsLoader;
    :cond_42
    :goto_42
    return-void

    .line 722
    :cond_43
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    if-eqz v1, :cond_4a

    .line 723
    invoke-direct {p0, v4}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V

    .line 725
    :cond_4a
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibleIfLyricOn()V

    goto :goto_42
.end method

.method private updateNormalView()V
    .registers 4

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 1417
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleText:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    .line 1418
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1419
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1421
    :cond_15
    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateShuffleGroupPadding(Z)V

    .line 1422
    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateRepeatGroupPadding(Z)V

    .line 1423
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a00b2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->doUpdateSeekBarView(Landroid/widget/SeekBar;)V

    .line 1424
    return-void
.end method

.method private updateRepeatGroupPadding(Z)V
    .registers 7
    .param p1, "easyMode"    # Z

    .prologue
    .line 1456
    const/4 v2, 0x0

    .line 1457
    .local v2, "paddingTop":I
    const/4 v1, 0x0

    .line 1458
    .local v1, "paddingRight":I
    if-eqz p1, :cond_2d

    .line 1459
    iget v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingTop:I

    .line 1460
    iget v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingRight:I

    .line 1467
    :goto_8
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatGroup:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_2c

    .line 1468
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatGroup:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1469
    .local v0, "layoutParams":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v0}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    invoke-virtual {v0}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginEnd()I

    move-result v4

    invoke-virtual {v0, v3, v2, v1, v4}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 1470
    const/16 v3, 0xb

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 1471
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatGroup:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1473
    .end local v0    # "layoutParams":Landroid/widget/RelativeLayout$LayoutParams;
    :cond_2c
    return-void

    .line 1463
    :cond_2d
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0c01d8

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .end local v1    # "paddingRight":I
    iput v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingLeft:I

    .restart local v1    # "paddingRight":I
    goto :goto_8
.end method

.method private updateShuffleGroupPadding(Z)V
    .registers 8
    .param p1, "easyMode"    # Z

    .prologue
    const/4 v5, 0x0

    .line 1437
    const/4 v2, 0x0

    .line 1438
    .local v2, "paddingTop":I
    const/4 v1, 0x0

    .line 1439
    .local v1, "paddingLeft":I
    if-eqz p1, :cond_21

    .line 1440
    iget v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingTop:I

    .line 1441
    iget v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingLeft:I

    .line 1448
    :goto_9
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleGroup:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_20

    .line 1449
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleGroup:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1450
    .local v0, "layoutParams":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v0, v1, v2, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 1451
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleGroup:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1453
    .end local v0    # "layoutParams":Landroid/widget/RelativeLayout$LayoutParams;
    :cond_20
    return-void

    .line 1444
    :cond_21
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0c01d7

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .end local v1    # "paddingLeft":I
    iput v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mEasyModePaddingLeft:I

    .restart local v1    # "paddingLeft":I
    goto :goto_9
.end method

.method private updateTopTitleInfo()V
    .registers 4

    .prologue
    .line 1044
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTitleTop:Landroid/widget/TextView;

    if-eqz v1, :cond_1a

    .line 1047
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v0

    .line 1048
    .local v0, "title":Landroid/widget/TextView;
    if-nez v0, :cond_d

    .line 1049
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateSongInfo()V

    .line 1051
    :cond_d
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTitleTop:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1053
    .end local v0    # "title":Landroid/widget/TextView;
    :cond_1a
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mArtistTop:Landroid/widget/TextView;

    if-eqz v1, :cond_2b

    .line 1054
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mArtistTop:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getArtistTextView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1056
    :cond_2b
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumTop:Landroid/widget/TextView;

    if-eqz v1, :cond_3c

    .line 1057
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumTop:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getAlbumTextView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1059
    :cond_3c
    return-void
.end method

.method private updateTopTitleView()V
    .registers 3

    .prologue
    .line 1039
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->ensureTopTitleView()V

    .line 1040
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->initializeTopTitleView(Landroid/view/View;Z)V

    .line 1041
    return-void
.end method

.method private updateTotalCount(Landroid/database/Cursor;)V
    .registers 8
    .param p1, "data"    # Landroid/database/Cursor;

    .prologue
    const v5, 0x7f0f0008

    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 1891
    const/4 v0, 0x0

    .line 1892
    .local v0, "songCount":I
    if-eqz p1, :cond_e

    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_5c

    .line 1893
    :cond_e
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->setEmptyView()V

    .line 1894
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-virtual {v1, v5, v0, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSongCountString:Ljava/lang/String;

    .line 1901
    :goto_25
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a00da

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastTextView:Landroid/widget/TextView;

    .line 1902
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastTextView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v4, 0x7f0e00e0

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSongCountString:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1904
    return-void

    .line 1897
    :cond_5c
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->setInvisibleEmptyView()V

    .line 1898
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-virtual {v1, v5, v0, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSongCountString:Ljava/lang/String;

    goto :goto_25
.end method

.method private updateUhqTagView()V
    .registers 8

    .prologue
    .line 1161
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/musicplus/util/UiUtils;->isLocalContents(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6c

    .line 1162
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getSamplingRate()I

    move-result v2

    .line 1163
    .local v2, "samplingRate":I
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getBitDepth()I

    move-result v0

    .line 1164
    .local v0, "bitDepth":I
    invoke-static {}, Lcom/samsung/musicplus/util/UiUtils;->isSupportUhqa()Z

    move-result v4

    if-eqz v4, :cond_6c

    invoke-static {v2, v0}, Lcom/samsung/musicplus/util/UiUtils;->isUhqa(II)Z

    move-result v4

    if-eqz v4, :cond_6c

    .line 1165
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v1

    .line 1166
    .local v1, "parent":Landroid/view/View;
    const v4, 0x7f0a004c

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 1167
    .local v3, "uhaTagStub":Landroid/view/View;
    instance-of v4, v3, Landroid/view/ViewStub;

    if-eqz v4, :cond_3d

    .line 1168
    check-cast v3, Landroid/view/ViewStub;

    .end local v3    # "uhaTagStub":Landroid/view/View;
    invoke-virtual {v3}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 1169
    const v4, 0x7f0a0055

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUhaTagView:Landroid/widget/TextView;

    .line 1171
    :cond_3d
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUhaTagView:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v6, v0}, Lcom/samsung/musicplus/util/UiUtils;->getBitDepth(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v6, v2}, Lcom/samsung/musicplus/util/UiUtils;->getSamplingRate(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1173
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUhaTagView:Landroid/widget/TextView;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1181
    .end local v0    # "bitDepth":I
    .end local v1    # "parent":Landroid/view/View;
    .end local v2    # "samplingRate":I
    :cond_6b
    :goto_6b
    return-void

    .line 1178
    :cond_6c
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUhaTagView:Landroid/widget/TextView;

    if-eqz v4, :cond_6b

    .line 1179
    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUhaTagView:Landroid/widget/TextView;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6b
.end method


# virtual methods
.method public getSoundAliveButton()Landroid/view/View;
    .registers 2

    .prologue
    .line 2374
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->getSoundAliveButton()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getVolumeSeekBar()Landroid/view/View;
    .registers 2

    .prologue
    .line 2378
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->getVolumeSeekBar()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public handleAlbumFling(I)V
    .registers 3
    .param p1, "direction"    # I

    .prologue
    .line 485
    packed-switch p1, :pswitch_data_e

    .line 498
    :goto_3
    return-void

    .line 487
    :pswitch_4
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/samsung/musicplus/util/ServiceUtils;->playPrev(Z)V

    goto :goto_3

    .line 490
    :pswitch_9
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->playNext()V

    goto :goto_3

    .line 485
    nop

    :pswitch_data_e
    .packed-switch 0x66
        :pswitch_4
        :pswitch_9
    .end packed-switch
.end method

.method public hideAddToPlaylist(Z)V
    .registers 6
    .param p1, "force"    # Z

    .prologue
    const/4 v3, 0x0

    .line 1517
    if-nez p1, :cond_e

    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStop:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mPause:Z

    if-eqz v0, :cond_e

    .line 1519
    :cond_b
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddToPlayListShowing:Z

    .line 1529
    :goto_d
    return-void

    .line 1522
    :cond_e
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    const-string v1, "add_to_playlist"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/app/FragmentManager;->popBackStackImmediate(Ljava/lang/String;I)Z

    .line 1524
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddToPlayListShowing:Z

    .line 1526
    const v0, 0x7f0a00d6

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->setButtonsNextFocus(I)V

    .line 1528
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->requestShowLyricView()V

    goto :goto_d
.end method

.method public hideVolumePanel()V
    .registers 3

    .prologue
    .line 2123
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->hide()V

    .line 2132
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_11

    .line 2133
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    const v1, 0x7f0a00d6

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setNextFocusDownId(I)V

    .line 2135
    :cond_11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mIsVolumeBarShowing:Z

    .line 2136
    return-void
.end method

.method public invalidateVolumeBar(I)V
    .registers 3
    .param p1, "volume"    # I

    .prologue
    .line 2201
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isMediaSilentMode()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 2204
    const/4 p1, 0x0

    .line 2207
    :cond_9
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->setVolume(I)V

    .line 2216
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeButton(I)V

    .line 2217
    return-void
.end method

.method isLyricViewShowing()Z
    .registers 2

    .prologue
    .line 832
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/LyricScrollView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method public isSideCastView()Z
    .registers 2

    .prologue
    .line 1775
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastGridView:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    if-eqz v0, :cond_a

    :cond_8
    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public isVisibleNormalVolumePanel()Z
    .registers 2

    .prologue
    .line 2382
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->isVisibleNormalVolumePanel()Z

    move-result v0

    return v0
.end method

.method public isVolumeBarShowing()Z
    .registers 2

    .prologue
    .line 2197
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mIsVolumeBarShowing:Z

    return v0
.end method

.method public onBackPressed()V
    .registers 2

    .prologue
    .line 942
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddToPlayListShowing:Z

    .line 943
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->requestShowLyricView()V

    .line 944
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 1547
    iget-boolean v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mPause:Z

    if-eqz v1, :cond_5

    .line 1571
    :goto_4
    return-void

    .line 1551
    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 1553
    .local v0, "viewId":I
    sparse-switch v0, :sswitch_data_2a

    goto :goto_4

    .line 1562
    :sswitch_d
    iget-boolean v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddToPlayListShowing:Z

    if-eqz v1, :cond_25

    .line 1563
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->hideAddToPlaylist(Z)V

    goto :goto_4

    .line 1555
    :sswitch_16
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->toggleVolumePannel()V

    goto :goto_4

    .line 1558
    :sswitch_1a
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->toggleStarred()V

    .line 1559
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->sendAccessibilityEvent(I)V

    goto :goto_4

    .line 1565
    :cond_25
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->showAddToPlaylistView()V

    goto :goto_4

    .line 1553
    nop

    :sswitch_data_2a
    .sparse-switch
        0x7f0a00d0 -> :sswitch_d
        0x7f0a00d2 -> :sswitch_16
        0x7f0a00d6 -> :sswitch_1a
    .end sparse-switch
.end method

.method protected onCreateView(Landroid/view/View;)V
    .registers 7
    .param p1, "root"    # Landroid/view/View;

    .prologue
    .line 502
    invoke-super {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->onCreateView(Landroid/view/View;)V

    .line 503
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getAlbumView()Landroid/view/View;

    move-result-object v0

    .line 504
    .local v0, "albumView":Landroid/view/View;
    new-instance v1, Landroid/view/GestureDetector;

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    new-instance v3, Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/samsung/musicplus/player/FullPlayerView$AlbumViewGestureDetector;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;Lcom/samsung/musicplus/player/FullPlayerView$1;)V

    invoke-direct {v1, v2, v3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGestureDetector:Landroid/view/GestureDetector;

    .line 505
    if-eqz v0, :cond_20

    .line 506
    new-instance v1, Lcom/samsung/musicplus/player/FullPlayerView$4;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/player/FullPlayerView$4;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 514
    :cond_20
    return-void
.end method

.method public onDestroy()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 948
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    if-eqz v1, :cond_c

    .line 949
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/NowPlayingCursorLoader;->release()V

    .line 950
    iput-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    .line 953
    :cond_c
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getLyricLoader()Lcom/samsung/musicplus/util/LyricsLoader;

    move-result-object v0

    .line 954
    .local v0, "l":Lcom/samsung/musicplus/util/LyricsLoader;
    if-eqz v0, :cond_15

    .line 955
    invoke-interface {v0}, Lcom/samsung/musicplus/util/LyricsLoader;->release()V

    .line 958
    :cond_15
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUiHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 959
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getUiHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 960
    return-void
.end method

.method public onHandleLyricTouchEvent(Landroid/view/MotionEvent;)V
    .registers 3
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 2352
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGestureDetector:Landroid/view/GestureDetector;

    if-eqz v0, :cond_9

    .line 2353
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 2355
    :cond_9
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .registers 5
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x0

    .line 1581
    iget-boolean v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mPause:Z

    if-eqz v2, :cond_6

    .line 1596
    :goto_5
    return v1

    .line 1585
    :cond_6
    const/4 v0, -0x1

    .line 1587
    .local v0, "resId":I
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    packed-switch v2, :pswitch_data_18

    goto :goto_5

    .line 1589
    :pswitch_f
    const v0, 0x7f0e0087

    .line 1595
    invoke-virtual {p0, p1, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->showBubbleTipPopup(Landroid/view/View;I)V

    .line 1596
    const/4 v1, 0x1

    goto :goto_5

    .line 1587
    nop

    :pswitch_data_18
    .packed-switch 0x7f0a00d2
        :pswitch_f
    .end packed-switch
.end method

.method public onPause()V
    .registers 2

    .prologue
    .line 889
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    if-eqz v0, :cond_9

    .line 890
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->onPause()V

    .line 892
    :cond_9
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    if-eqz v0, :cond_12

    .line 893
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->onPause()V

    .line 896
    :cond_12
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->onPause()V

    .line 897
    return-void
.end method

.method public onResume()V
    .registers 3

    .prologue
    .line 901
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->onResume()V

    .line 903
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    if-eqz v0, :cond_c

    .line 904
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->onResume()V

    .line 906
    :cond_c
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    if-eqz v0, :cond_15

    .line 907
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v0}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->onResume()V

    .line 909
    :cond_15
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamVolume(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeButton(I)V

    .line 910
    return-void
.end method

.method public onStart()V
    .registers 4

    .prologue
    .line 914
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->onStart()V

    .line 917
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 918
    .local v0, "f":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 919
    const-string v1, "com.samsung.musicplus.action.META_EDITED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 920
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mQueueReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 921
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArtOnPublishImageListener:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->addOnPublishImageListener(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    .line 923
    return-void
.end method

.method public onStop()V
    .registers 3

    .prologue
    .line 927
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->onStop()V

    .line 929
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mQueueReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 930
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArtOnPublishImageListener:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->removeOnPublishImageListener(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    .line 932
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->stopObserving()V

    .line 933
    return-void
.end method

.method public refreshEasyModeView()V
    .registers 2

    .prologue
    .line 1361
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1362
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateEasyModeView()V

    .line 1366
    :goto_b
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateExtraButtons()V

    .line 1373
    return-void

    .line 1364
    :cond_f
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateNormalView()V

    goto :goto_b
.end method

.method protected requestShowLyricView()V
    .registers 2

    .prologue
    .line 1533
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isLyricViewShowing()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 1534
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumViewShowing:Z

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAddToPlayListShowing:Z

    if-nez v0, :cond_1b

    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mKeepLyricShowingState:Z

    if-eqz v0, :cond_1b

    .line 1535
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->toggleLyricView()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1536
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mKeepLyricShowingState:Z

    .line 1540
    :cond_1b
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->requestShowLyricView()V

    .line 1541
    return-void
.end method

.method protected setBackground(Landroid/graphics/Bitmap;)V
    .registers 3
    .param p1, "bm"    # Landroid/graphics/Bitmap;

    .prologue
    .line 256
    invoke-super {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->setBackground(Landroid/graphics/Bitmap;)V

    .line 257
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->getBackgroundStartColor(Landroid/graphics/Bitmap;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->setBackground(I)V

    .line 258
    return-void
.end method

.method protected setEmptyViewText()V
    .registers 5

    .prologue
    .line 2054
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0e00a8

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    .line 2055
    .local v0, "noItemText":Ljava/lang/CharSequence;
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0b0020

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 2057
    .local v1, "noItemTextColor":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0a0045

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNoItemTextView:Landroid/widget/TextView;

    .line 2058
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNoItemTextView:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2059
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNoItemTextView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2060
    return-void
.end method

.method public setHdmiConnected(Z)V
    .registers 2
    .param p1, "isConnected"    # Z

    .prologue
    .line 2360
    iput-boolean p1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mHdmiConnected:Z

    .line 2361
    return-void
.end method

.method protected setTitleScroll(Z)V
    .registers 3
    .param p1, "enable"    # Z

    .prologue
    .line 1011
    invoke-super {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->setTitleScroll(Z)V

    .line 1013
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTitleTop:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    .line 1014
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTitleTop:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 1016
    :cond_c
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mArtistTop:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    .line 1017
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mArtistTop:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 1019
    :cond_15
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumTop:Landroid/widget/TextView;

    if-eqz v0, :cond_1e

    .line 1020
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumTop:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 1022
    :cond_1e
    return-void
.end method

.method protected setVisibleIfLyricOn()V
    .registers 5

    .prologue
    const v3, 0x7f0a00c7

    const/4 v2, 0x4

    const/4 v1, 0x0

    .line 1114
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isLyricViewShowing()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 1115
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    if-eqz v0, :cond_14

    .line 1116
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1118
    :cond_14
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isSideCastView()Z

    move-result v0

    if-nez v0, :cond_25

    .line 1119
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1129
    :cond_25
    :goto_25
    return-void

    .line 1123
    :cond_26
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    if-eqz v0, :cond_2f

    .line 1124
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mTopTitleView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1126
    :cond_2f
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_25
.end method

.method public setVolumeSeekbarDualMode(Z)V
    .registers 3
    .param p1, "b"    # Z

    .prologue
    .line 2370
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->setVolumeSeekbarDualMode(Z)V

    .line 2371
    return-void
.end method

.method public showBubbleTipPopup(Landroid/view/View;I)V
    .registers 13
    .param p1, "view"    # Landroid/view/View;
    .param p2, "resId"    # I

    .prologue
    const/4 v9, 0x0

    .line 1600
    if-eqz p1, :cond_6

    const/4 v7, -0x1

    if-ne p2, v7, :cond_7

    .line 1626
    :cond_6
    :goto_6
    return-void

    .line 1604
    :cond_7
    const/4 v7, 0x2

    new-array v3, v7, [I

    .line 1605
    .local v3, "screenPos":[I
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 1606
    .local v0, "displayFrame":Landroid/graphics/Rect;
    invoke-virtual {p1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1607
    invoke-virtual {p1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 1609
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    .line 1610
    .local v6, "width":I
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 1611
    .local v1, "height":I
    const/4 v7, 0x1

    aget v7, v3, v7

    div-int/lit8 v8, v1, 0x2

    add-int v2, v7, v8

    .line 1612
    .local v2, "midy":I
    iget-object v7, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v4, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1614
    .local v4, "screenWidth":I
    iget-object v7, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const-string v8, ""

    invoke-static {v7, v8, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    .line 1615
    .local v5, "tipPopUp":Landroid/widget/Toast;
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v7

    if-ge v2, v7, :cond_5b

    .line 1617
    const/16 v7, 0x35

    aget v8, v3, v9

    sub-int v8, v4, v8

    div-int/lit8 v9, v6, 0x2

    sub-int/2addr v8, v9

    invoke-virtual {v5, v7, v8, v1}, Landroid/widget/Toast;->setGravity(III)V

    .line 1624
    :goto_4a
    iget-object v7, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    .line 1625
    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    goto :goto_6

    .line 1621
    :cond_5b
    const/16 v7, 0x51

    invoke-virtual {v5, v7, v9, v1}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_4a
.end method

.method public showVolumePanel()V
    .registers 4

    .prologue
    .line 2095
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamVolume(I)I

    move-result v0

    .line 2097
    .local v0, "streamVolume":I
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumePopupWindow:Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->showNormal()V

    .line 2098
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeBar(I)V

    .line 2119
    return-void
.end method

.method public startRequery()V
    .registers 7

    .prologue
    .line 1779
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastAdapter:Lcom/samsung/musicplus/player/PlayerSideCastAdapter;

    if-nez v1, :cond_8

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLRecommendedMusic:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    if-eqz v1, :cond_24

    .line 1780
    :cond_8
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastUpdater:Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;

    if-eqz v1, :cond_24

    .line 1781
    const-string v1, "MusicSideCast"

    const-string v2, "startRequery()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1782
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getSimilarSongsQuerySelection()Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;

    move-result-object v0

    .line 1783
    .local v0, "info":Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;
    if-nez v0, :cond_25

    .line 1784
    const-string v1, "MusicSideCast"

    const-string v2, "query info is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1785
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateTotalCount(Landroid/database/Cursor;)V

    .line 1792
    .end local v0    # "info":Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;
    :cond_24
    :goto_24
    return-void

    .line 1787
    .restart local v0    # "info":Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;
    :cond_25
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastUpdater:Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;

    iget-object v2, v0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->uri:Landroid/net/Uri;

    iget-object v3, v0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->projection:[Ljava/lang/String;

    iget-object v4, v0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->selection:Ljava/lang/String;

    iget-object v5, v0, Lcom/samsung/musicplus/player/FullPlayerView$SideCastQueryInfo;->selectionArgs:[Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->startObserving(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_24
.end method

.method public stopObserving()V
    .registers 2

    .prologue
    .line 936
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastUpdater:Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;

    if-eqz v0, :cond_9

    .line 937
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mSideCastUpdater:Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView$SideCastAsyncUpdater;->stopObserving()V

    .line 939
    :cond_9
    return-void
.end method

.method protected toggleLyricView()Z
    .registers 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 733
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isNowPlayingListShown()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 796
    :cond_8
    :goto_8
    return v1

    .line 736
    :cond_9
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mPreferences:Landroid/content/SharedPreferences;

    const-string v4, "lyric"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 737
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    if-eqz v3, :cond_1b

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricText:Landroid/widget/TextView;

    if-nez v3, :cond_54

    .line 738
    :cond_1b
    const-string v2, "MusicUi"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Do not toggle, Lyrics view : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "LyricText : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricText:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 743
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isLocalTrack()Z

    move-result v2

    if-nez v2, :cond_8

    .line 744
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v3, 0x7f0e001c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->showToast(Ljava/lang/String;)V

    goto :goto_8

    .line 748
    :cond_54
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricText:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 750
    .local v0, "lyric":Ljava/lang/CharSequence;
    if-eqz v0, :cond_8

    const-string v3, ""

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 751
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    invoke-virtual {v3}, Lcom/samsung/musicplus/player/LyricScrollView;->getVisibility()I

    move-result v3

    if-nez v3, :cond_89

    .line 752
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricDownOut:Landroid/view/animation/Animation;

    new-instance v4, Lcom/samsung/musicplus/player/FullPlayerView$10;

    invoke-direct {v4, p0}, Lcom/samsung/musicplus/player/FullPlayerView$10;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    invoke-virtual {v3, v4}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 768
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricDownOut:Landroid/view/animation/Animation;

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/player/LyricScrollView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 769
    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V

    .line 770
    iput-boolean v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricViewShowing:Z

    :goto_87
    move v1, v2

    .line 793
    goto :goto_8

    .line 772
    :cond_89
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricUpIn:Landroid/view/animation/Animation;

    new-instance v4, Lcom/samsung/musicplus/player/FullPlayerView$11;

    invoke-direct {v4, p0}, Lcom/samsung/musicplus/player/FullPlayerView$11;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;)V

    invoke-virtual {v3, v4}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 789
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricView:Lcom/samsung/musicplus/player/LyricScrollView;

    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricUpIn:Landroid/view/animation/Animation;

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/player/LyricScrollView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 790
    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityLyricView(I)V

    .line 791
    iput-boolean v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLyricViewShowing:Z

    goto :goto_87
.end method

.method public toggleMute()V
    .registers 4

    .prologue
    .line 2319
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v1}, Lcom/samsung/library/music/audio/SecAudioManager;->isMediaSilentMode()Z

    move-result v0

    .line 2320
    .local v0, "isMute":Z
    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    if-nez v0, :cond_12

    const/4 v1, 0x1

    :goto_b
    invoke-virtual {v2, v1}, Lcom/samsung/library/music/audio/SecAudioManager;->setMediaSilentMode(Z)V

    .line 2321
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->showVolumePanel()V

    .line 2322
    return-void

    .line 2320
    :cond_12
    const/4 v1, 0x0

    goto :goto_b
.end method

.method protected togglePlayerView()V
    .registers 2

    .prologue
    .line 1342
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getAlbumViewVisibility()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1343
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->hideVolumePanel()V

    .line 1346
    :cond_9
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->togglePlayerView()V

    .line 1347
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->hideAddToPlaylist(Z)V

    .line 1349
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->getAlbumViewVisibility()Z

    move-result v0

    if-eqz v0, :cond_1d

    const v0, 0x7f0a00d6

    :goto_19
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->setButtonsNextFocus(I)V

    .line 1350
    return-void

    .line 1349
    :cond_1d
    const v0, 0x7f0a005f

    goto :goto_19
.end method

.method protected updateAlbumArt(I)V
    .registers 6
    .param p1, "listType"    # I

    .prologue
    .line 1222
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    if-eqz v3, :cond_32

    .line 1223
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListPosition()I

    move-result v2

    .line 1224
    .local v2, "position":I
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mGLAlbumArt:Lcom/samsung/musicplus/glwidget/GLGalleryView;

    invoke-interface {v3}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->getSelectedItemPosition()I

    move-result v3

    if-eq v2, v3, :cond_13

    .line 1225
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateGLAlbumartPosition()V

    .line 1227
    :cond_13
    iget-boolean v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNoUpdateAlbumArtPosition:Z

    if-nez v3, :cond_32

    .line 1228
    const/4 v1, 0x0

    .line 1229
    .local v1, "color":Ljava/lang/Integer;
    const/4 v0, 0x0

    .line 1230
    .local v0, "albumArtUri":Landroid/net/Uri;
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumArtAdapter:Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    if-eqz v3, :cond_2d

    .line 1231
    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumUriPosition:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "albumArtUri":Landroid/net/Uri;
    check-cast v0, Landroid/net/Uri;

    .line 1232
    .restart local v0    # "albumArtUri":Landroid/net/Uri;
    sget-object v3, Lcom/samsung/musicplus/player/FullPlayerView;->mAverageColors:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "color":Ljava/lang/Integer;
    check-cast v1, Ljava/lang/Integer;

    .line 1234
    .restart local v1    # "color":Ljava/lang/Integer;
    :cond_2d
    if-nez v1, :cond_33

    .line 1235
    invoke-super {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->updateAlbumArt(I)V

    .line 1249
    .end local v0    # "albumArtUri":Landroid/net/Uri;
    .end local v1    # "color":Ljava/lang/Integer;
    .end local v2    # "position":I
    :cond_32
    :goto_32
    return-void

    .line 1238
    .restart local v0    # "albumArtUri":Landroid/net/Uri;
    .restart local v1    # "color":Ljava/lang/Integer;
    .restart local v2    # "position":I
    :cond_33
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->updateAlbumLoading(Z)V

    .line 1239
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->setBackground(I)V

    .line 1240
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateButtonThumbnailImage(Landroid/net/Uri;)V

    goto :goto_32
.end method

.method protected updateButtonThumbnailImage(Landroid/graphics/Bitmap;)V
    .registers 5
    .param p1, "source"    # Landroid/graphics/Bitmap;

    .prologue
    .line 1283
    if-nez p1, :cond_1c

    .line 1284
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumArtAdapter:Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    if-eqz v1, :cond_1c

    .line 1285
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAlbumUriPosition:Landroid/util/SparseArray;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListPosition()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 1286
    .local v0, "albumArtUri":Landroid/net/Uri;
    if-eqz v0, :cond_1c

    .line 1287
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1292
    .end local v0    # "albumArtUri":Landroid/net/Uri;
    :cond_1c
    invoke-super {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->updateButtonThumbnailImage(Landroid/graphics/Bitmap;)V

    .line 1293
    return-void
.end method

.method public updateControllerView(I)V
    .registers 3
    .param p1, "listType"    # I

    .prologue
    .line 1297
    invoke-super {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->updateControllerView(I)V

    .line 1298
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->setVisibilityListButton(Z)V

    .line 1299
    return-void
.end method

.method public updateNowPlayingListView()V
    .registers 5

    .prologue
    .line 1204
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateNowPlayingListView()V

    .line 1210
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    if-nez v0, :cond_18

    .line 1211
    new-instance v0, Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mNowplayignQueryCompleteListener:Lcom/samsung/musicplus/player/NowPlayingCursorLoader$OnQueryCompleteListener;

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/musicplus/player/NowPlayingCursorLoader;-><init>(Landroid/content/ContentResolver;Lcom/samsung/musicplus/service/IPlayerService;Lcom/samsung/musicplus/player/NowPlayingCursorLoader$OnQueryCompleteListener;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    .line 1214
    :cond_18
    return-void
.end method

.method public updatePlayerOptionButtons()V
    .registers 1

    .prologue
    .line 1142
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateShuffleIcon()V

    .line 1143
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateRepeatIcon()V

    .line 1144
    return-void
.end method

.method public updateRepeatIcon()V
    .registers 4

    .prologue
    .line 1319
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateRepeatIcon()V

    .line 1321
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    if-nez v0, :cond_8

    .line 1338
    :goto_7
    return-void

    .line 1325
    :cond_8
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getRepeat()I

    move-result v0

    packed-switch v0, :pswitch_data_3e

    goto :goto_7

    .line 1327
    :pswitch_10
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008c

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 1330
    :pswitch_1f
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 1333
    :pswitch_2e
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mRepeatText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 1325
    nop

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_10
        :pswitch_1f
        :pswitch_2e
    .end packed-switch
.end method

.method public updateShuffleIcon()V
    .registers 4

    .prologue
    .line 1303
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateShuffleIcon()V

    .line 1305
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleText:Landroid/widget/TextView;

    if-nez v0, :cond_8

    .line 1315
    :goto_7
    return-void

    .line 1309
    :cond_8
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getShuffle()I

    move-result v0

    if-nez v0, :cond_1d

    .line 1313
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0089

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 1310
    :cond_1d
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mShuffleText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0088

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7
.end method

.method public updateStarredIcon()V
    .registers 4

    .prologue
    .line 1650
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_a

    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->isSupportFavorite()Z

    move-result v0

    if-nez v0, :cond_b

    .line 1663
    :cond_a
    :goto_a
    return-void

    .line 1654
    :cond_b
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1655
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentAudioId()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/samsung/musicplus/util/UiUtils;->isFavorite(Landroid/content/Context;J)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mIsStarred:Z

    .line 1656
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mIsStarred:Z

    if-eqz v0, :cond_38

    .line 1657
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    const v1, 0x7f02007c

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1658
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0090

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_a

    .line 1660
    :cond_38
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    const v1, 0x7f02007b

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1661
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mStarButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0091

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_a
.end method

.method protected updateTrackAllInfo()V
    .registers 1

    .prologue
    .line 1148
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateTrackAllInfo()V

    .line 1149
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateLyricsView()V

    .line 1150
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateUhqTagView()V

    .line 1151
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateExtraButtons()V

    .line 1152
    return-void
.end method

.method public updateVolumeBar(I)V
    .registers 3
    .param p1, "volume"    # I

    .prologue
    .line 2188
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->invalidateVolumeBar(I)V

    .line 2191
    invoke-direct {p0}, Lcom/samsung/musicplus/player/FullPlayerView;->resetHideVolumeTimer()V

    .line 2193
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->dismissVolumePanel()V

    .line 2194
    return-void
.end method

.method public updateVolumeButton(I)V
    .registers 8
    .param p1, "volume"    # I

    .prologue
    .line 2231
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateVolumeButton volume : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2232
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_47

    .line 2233
    if-lez p1, :cond_48

    .line 2234
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    const v1, 0x7f02007f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 2235
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    const-string v1, "%s %d"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v5, 0x7f0e0087

    invoke-virtual {v4, v5}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2242
    :cond_47
    :goto_47
    return-void

    .line 2238
    :cond_48
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    const v1, 0x7f020080

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 2239
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_47
.end method

.method public updateVolumeButtonWithDealy(I)V
    .registers 6
    .param p1, "delay"    # I

    .prologue
    const/4 v3, 0x1

    .line 2226
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 2227
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView;->mUiHandler:Landroid/os/Handler;

    int-to-long v1, p1

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2228
    return-void
.end method

.method public volumeDown()V
    .registers 2

    .prologue
    .line 2279
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->changeVolume(I)V

    .line 2280
    return-void
.end method

.method public volumeUp()V
    .registers 2

    .prologue
    .line 2283
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/FullPlayerView;->changeVolume(I)V

    .line 2284
    return-void
.end method
