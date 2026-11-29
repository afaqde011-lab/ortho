.class public Lcom/app/orsozoxi/Radio/AudioPlayerActivity;
.super Landroid/app/Activity;
.source "AudioPlayerActivity.java"


# static fields
.field static btnPause:Landroid/widget/Button;

.field static btnPlay:Landroid/widget/Button;

.field static context:Landroid/content/Context;

.field static linearLayoutPlayer:Landroid/widget/LinearLayout;

.field static textAlbumArtist:Landroid/widget/TextView;

.field static textComposer:Landroid/widget/TextView;

.field static textNowPlaying:Landroid/widget/TextView;


# instance fields
.field btnBack:Landroid/widget/Button;

.field btnNext:Landroid/widget/Button;

.field progressBar:Landroid/widget/ProgressBar;

.field textBufferDuration:Landroid/widget/TextView;

.field textDuration:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static changeButton()V
    .locals 3

    .line 131
    sget-boolean v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 132
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnPause:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 133
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnPlay:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    return-void

    .line 135
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnPause:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 136
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnPlay:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public static changeUI()V
    .locals 0

    .line 91
    invoke-static {}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->updateUI()V

    .line 92
    invoke-static {}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->changeButton()V

    return-void
.end method

.method private getViews()V
    .locals 2

    const v0, 0x7f0900a5

    .line 96
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnBack:Landroid/widget/Button;

    const v0, 0x7f0900a9

    .line 97
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnPause:Landroid/widget/Button;

    const v0, 0x7f0900a8

    .line 98
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnNext:Landroid/widget/Button;

    const v0, 0x7f0900aa

    .line 99
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnPlay:Landroid/widget/Button;

    const v0, 0x7f090477

    .line 100
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sput-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textNowPlaying:Landroid/widget/TextView;

    const v0, 0x7f090234

    .line 101
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    sput-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->linearLayoutPlayer:Landroid/widget/LinearLayout;

    const v0, 0x7f090471

    .line 102
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sput-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textAlbumArtist:Landroid/widget/TextView;

    const v0, 0x7f090474

    .line 103
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sput-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textComposer:Landroid/widget/TextView;

    const v0, 0x7f09037e

    .line 104
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->progressBar:Landroid/widget/ProgressBar;

    const v0, 0x7f090473

    .line 105
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textBufferDuration:Landroid/widget/TextView;

    const v0, 0x7f090475

    .line 106
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textDuration:Landroid/widget/TextView;

    .line 107
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textNowPlaying:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 108
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textAlbumArtist:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    return-void
.end method

.method private init()V
    .locals 3

    .line 45
    invoke-direct {p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->getViews()V

    .line 46
    invoke-direct {p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->setListeners()V

    .line 47
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0604e7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 48
    new-instance v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$1;-><init>(Lcom/app/orsozoxi/Radio/AudioPlayerActivity;)V

    sput-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->PROGRESSBAR_HANDLER:Landroid/os/Handler;

    return-void
.end method

.method private setListeners()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnBack:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$2;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$2;-><init>(Lcom/app/orsozoxi/Radio/AudioPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnPause:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$3;-><init>(Lcom/app/orsozoxi/Radio/AudioPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnPlay:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$4;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$4;-><init>(Lcom/app/orsozoxi/Radio/AudioPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->btnNext:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$5;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$5;-><init>(Lcom/app/orsozoxi/Radio/AudioPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static updateUI()V
    .locals 5

    .line 142
    :try_start_0
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Radio/MediaItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 143
    sget-object v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v2, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Radio/MediaItem;->getArtist()Ljava/lang/String;

    move-result-object v1

    .line 144
    sget-object v2, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v3, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Radio/MediaItem;->getAlbum()Ljava/lang/String;

    move-result-object v2

    .line 145
    sget-object v3, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v4, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v3}, Lcom/app/orsozoxi/Radio/MediaItem;->getComposer()Ljava/lang/String;

    move-result-object v3

    .line 146
    sget-object v4, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textNowPlaying:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textAlbumArtist:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v3, :cond_0

    .line 148
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 149
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textComposer:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 150
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textComposer:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 152
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textComposer:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 155
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 158
    :goto_0
    :try_start_1
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Radio/MediaItem;->getAlbumId()J

    .line 163
    sget-object v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->linearLayoutPlayer:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    sget-object v2, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/app/orsozoxi/Radio/UtilFunctions;->getDefaultAlbumArt(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 166
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 37
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ActionBar;->hide()V

    const p1, 0x7f0c0064

    .line 39
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->setContentView(I)V

    .line 40
    sput-object p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->context:Landroid/content/Context;

    .line 41
    invoke-direct {p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->init()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 113
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 115
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 118
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    goto :goto_0

    .line 120
    :cond_0
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    .line 125
    invoke-static {}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->updateUI()V

    .line 127
    :cond_1
    invoke-static {}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->changeButton()V

    return-void
.end method
