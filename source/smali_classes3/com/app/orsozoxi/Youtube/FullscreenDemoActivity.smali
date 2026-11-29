.class public Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;
.super Lcom/app/orsozoxi/Youtube/YouTubeFailureRecoveryActivity;
.source "FullscreenDemoActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.implements Lcom/google/android/youtube/player/YouTubePlayer$OnFullscreenListener;


# static fields
.field private static final PORTRAIT_ORIENTATION:I


# instance fields
.field private baseLayout:Landroid/widget/LinearLayout;

.field private fullscreen:Z

.field private otherViews:Landroid/view/View;

.field private player:Lcom/google/android/youtube/player/YouTubePlayer;

.field private playerView:Lcom/google/android/youtube/player/YouTubePlayerView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x7

    .line 53
    sput v0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->PORTRAIT_ORIENTATION:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/YouTubeFailureRecoveryActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->sharePost()V

    return-void
.end method

.method private doLayout()V
    .locals 7

    .line 165
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->playerView:Lcom/google/android/youtube/player/YouTubePlayerView;

    .line 166
    invoke-virtual {v0}, Lcom/google/android/youtube/player/YouTubePlayerView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 167
    iget-boolean v1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->fullscreen:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    .line 170
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 171
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 173
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->otherViews:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 177
    :cond_0
    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->otherViews:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 178
    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->otherViews:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 179
    invoke-virtual {p0}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    const/4 v5, 0x2

    const/4 v6, -0x2

    if-ne v4, v5, :cond_1

    .line 180
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 181
    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 182
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 183
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 184
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->baseLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-void

    .line 186
    :cond_1
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 187
    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    const/4 v2, 0x0

    .line 188
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 189
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 190
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->baseLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-void
.end method

.method private sharePost()V
    .locals 3

    .line 106
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 107
    const-string/jumbo v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 108
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->getSelectedPlaylistItem()Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getChannelTitle()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->getSelectedPlaylistItem()Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\nwww.youtube.com/watch?v="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->getSelectedPlaylistItem()Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getResourceId()Lcom/app/orsozoxi/Youtube/Beans/Resource;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/Resource;->getVideoId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\u062a\u0645 \u0627\u0631\u0633\u0627\u0644 \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0645\u0646 \u062a\u0637\u0628\u064a\u0642 \u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649+\u0627\u0644\u0642\u0637\u0645\u0627\u0631\u0633\nhttps://www.orsozoxi.net/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 109
    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    :try_start_0
    const-string/jumbo v1, "\u062a\u0637\u0628\u064a\u0642 \u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649+\u0627\u0644\u0642\u0637\u0645\u0627\u0631\u0633"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method protected getYouTubePlayerProvider()Lcom/google/android/youtube/player/YouTubePlayer$Provider;
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->playerView:Lcom/google/android/youtube/player/YouTubePlayerView;

    return-object v0
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 147
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->player:Lcom/google/android/youtube/player/YouTubePlayer;

    invoke-interface {p1}, Lcom/google/android/youtube/player/YouTubePlayer;->getFullscreenControlFlags()I

    move-result p1

    const/4 v0, 0x4

    if-eqz p2, :cond_0

    .line 155
    sget p2, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->PORTRAIT_ORIENTATION:I

    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->setRequestedOrientation(I)V

    or-int/2addr p1, v0

    goto :goto_0

    .line 158
    :cond_0
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->setRequestedOrientation(I)V

    and-int/lit8 p1, p1, -0x5

    .line 161
    :goto_0
    iget-object p2, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->player:Lcom/google/android/youtube/player/YouTubePlayer;

    invoke-interface {p2, p1}, Lcom/google/android/youtube/player/YouTubePlayer;->setFullscreenControlFlags(I)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 142
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->player:Lcom/google/android/youtube/player/YouTubePlayer;

    iget-boolean v0, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->fullscreen:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-interface {p1, v0}, Lcom/google/android/youtube/player/YouTubePlayer;->setFullscreen(Z)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 204
    invoke-super {p0, p1}, Lcom/app/orsozoxi/Youtube/YouTubeFailureRecoveryActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 205
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->doLayout()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 66
    invoke-super {p0, p1}, Lcom/app/orsozoxi/Youtube/YouTubeFailureRecoveryActivity;->onCreate(Landroid/os/Bundle;)V

    .line 68
    new-instance p1, Landroid/os/StrictMode$ThreadPolicy$Builder;

    invoke-direct {p1}, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>()V

    invoke-virtual {p1}, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitAll()Landroid/os/StrictMode$ThreadPolicy$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object p1

    .line 69
    invoke-static {p1}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    const p1, 0x7f0c00ab

    .line 71
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->setContentView(I)V

    const p1, 0x7f090220

    .line 72
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->baseLayout:Landroid/widget/LinearLayout;

    const p1, 0x7f09036b

    .line 73
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/youtube/player/YouTubePlayerView;

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->playerView:Lcom/google/android/youtube/player/YouTubePlayerView;

    const p1, 0x7f0904ca

    .line 75
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 76
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->getSelectedPlaylistItem()Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getChannelTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0904b9

    .line 78
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 79
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->getSelectedPlaylistItem()Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090346

    .line 83
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->otherViews:Landroid/view/View;

    .line 89
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->playerView:Lcom/google/android/youtube/player/YouTubePlayerView;

    const-string v0, "AIzaSyA0px-uSFG5hMRZi6CNw-xoQjaFLQumH1w"

    invoke-virtual {p1, v0, p0}, Lcom/google/android/youtube/player/YouTubePlayerView;->initialize(Ljava/lang/String;Lcom/google/android/youtube/player/YouTubePlayer$OnInitializedListener;)V

    .line 91
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->doLayout()V

    const p1, 0x7f090213

    .line 93
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity$1;-><init>(Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onFullscreen(Z)V
    .locals 0

    .line 198
    iput-boolean p1, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->fullscreen:Z

    .line 199
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->doLayout()V

    return-void
.end method

.method public onInitializationSuccess(Lcom/google/android/youtube/player/YouTubePlayer$Provider;Lcom/google/android/youtube/player/YouTubePlayer;Z)V
    .locals 0

    .line 125
    iput-object p2, p0, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;->player:Lcom/google/android/youtube/player/YouTubePlayer;

    const/16 p1, 0x8

    .line 128
    invoke-interface {p2, p1}, Lcom/google/android/youtube/player/YouTubePlayer;->addFullscreenControlFlag(I)V

    .line 129
    invoke-interface {p2, p0}, Lcom/google/android/youtube/player/YouTubePlayer;->setOnFullscreenListener(Lcom/google/android/youtube/player/YouTubePlayer$OnFullscreenListener;)V

    if-nez p3, :cond_0

    .line 131
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->getSelectedPlaylistItem()Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    move-result-object p1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object p1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getResourceId()Lcom/app/orsozoxi/Youtube/Beans/Resource;

    move-result-object p1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Youtube/Beans/Resource;->getVideoId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/google/android/youtube/player/YouTubePlayer;->cueVideo(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
