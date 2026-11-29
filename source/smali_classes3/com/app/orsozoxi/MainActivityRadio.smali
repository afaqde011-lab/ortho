.class public Lcom/app/orsozoxi/MainActivityRadio;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivityRadio.java"


# static fields
.field static btnNext:Landroid/widget/Button;

.field static btnPause:Landroid/widget/Button;

.field static btnPlay:Landroid/widget/Button;

.field static btnPrevious:Landroid/widget/Button;

.field static context:Landroid/content/Context;

.field static imageViewAlbumArt:Landroid/widget/ImageView;

.field static linearLayoutPlayingSong:Landroid/widget/LinearLayout;

.field static playingSong:Landroid/widget/TextView;


# instance fields
.field LOG_CLASS:Ljava/lang/String;

.field btnPlayer:Landroid/widget/Button;

.field btnStop:Landroid/widget/Button;

.field customAdapter:Lcom/app/orsozoxi/Radio/CustomAdapter;

.field mediaLayout:Landroid/widget/RelativeLayout;

.field progressBar:Landroid/widget/ProgressBar;

.field private quality:I

.field textBufferDuration:Landroid/widget/TextView;

.field textDuration:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 35
    const-string v0, "MainActivity"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->LOG_CLASS:Ljava/lang/String;

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->customAdapter:Lcom/app/orsozoxi/Radio/CustomAdapter;

    const/16 v0, 0x18

    .line 48
    iput v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->quality:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/MainActivityRadio;)I
    .locals 0

    .line 34
    iget p0, p0, Lcom/app/orsozoxi/MainActivityRadio;->quality:I

    return p0
.end method

.method static synthetic access$002(Lcom/app/orsozoxi/MainActivityRadio;I)I
    .locals 0

    .line 34
    iput p1, p0, Lcom/app/orsozoxi/MainActivityRadio;->quality:I

    return p1
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivityRadio;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivityRadio;->setListItems()V

    return-void
.end method

.method public static changeButton()V
    .locals 3

    .line 285
    sget-boolean v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 286
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPause:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 287
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPlay:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    return-void

    .line 289
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPause:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 290
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPlay:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public static changeUI()V
    .locals 0

    .line 295
    invoke-static {}, Lcom/app/orsozoxi/MainActivityRadio;->updateUI()V

    .line 296
    invoke-static {}, Lcom/app/orsozoxi/MainActivityRadio;->changeButton()V

    return-void
.end method

.method private getViews()V
    .locals 1

    const v0, 0x7f090477

    .line 117
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sput-object v0, Lcom/app/orsozoxi/MainActivityRadio;->playingSong:Landroid/widget/TextView;

    const v0, 0x7f0900a7

    .line 118
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->btnPlayer:Landroid/widget/Button;

    const v0, 0x7f090233

    .line 120
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->mediaLayout:Landroid/widget/RelativeLayout;

    const v0, 0x7f0900a9

    .line 121
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPause:Landroid/widget/Button;

    const v0, 0x7f0900aa

    .line 122
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPlay:Landroid/widget/Button;

    const v0, 0x7f090235

    .line 123
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    sput-object v0, Lcom/app/orsozoxi/MainActivityRadio;->linearLayoutPlayingSong:Landroid/widget/LinearLayout;

    const v0, 0x7f09037e

    .line 124
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->progressBar:Landroid/widget/ProgressBar;

    const v0, 0x7f0900ac

    .line 125
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->btnStop:Landroid/widget/Button;

    const v0, 0x7f090473

    .line 126
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->textBufferDuration:Landroid/widget/TextView;

    const v0, 0x7f090475

    .line 127
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->textDuration:Landroid/widget/TextView;

    const v0, 0x7f0901e9

    .line 128
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    sput-object v0, Lcom/app/orsozoxi/MainActivityRadio;->imageViewAlbumArt:Landroid/widget/ImageView;

    const v0, 0x7f0900a8

    .line 129
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnNext:Landroid/widget/Button;

    const v0, 0x7f0900ab

    .line 130
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPrevious:Landroid/widget/Button;

    return-void
.end method

.method private init()V
    .locals 3

    .line 68
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivityRadio;->getViews()V

    .line 69
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivityRadio;->setListeners()V

    .line 70
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->playingSong:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 71
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivityRadio;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0604e7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 73
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f120378

    .line 74
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivityRadio;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f1200a5

    .line 75
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivityRadio;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 76
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120372

    .line 77
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivityRadio;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivityRadio$3;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivityRadio$3;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120373

    .line 85
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivityRadio;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivityRadio$2;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivityRadio$2;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120374

    .line 93
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivityRadio;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivityRadio$1;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivityRadio$1;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 103
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private setListItems()V
    .locals 3

    .line 111
    new-instance v0, Lcom/app/orsozoxi/Radio/CustomAdapter;

    const v1, 0x7f0c0080

    sget-object v2, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1, v2}, Lcom/app/orsozoxi/Radio/CustomAdapter;-><init>(Landroid/content/Context;ILjava/util/ArrayList;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->customAdapter:Lcom/app/orsozoxi/Radio/CustomAdapter;

    return-void
.end method

.method private setListeners()V
    .locals 2

    .line 134
    const-string v0, "TAG"

    const-string v1, "TAG Tapped INOUT(OUT)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->btnPlayer:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/MainActivityRadio$4;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivityRadio$4;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPlay:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/MainActivityRadio$5;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivityRadio$5;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPause:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/MainActivityRadio$6;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivityRadio$6;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 196
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnNext:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/MainActivityRadio$7;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivityRadio$7;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->btnPrevious:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/MainActivityRadio$8;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivityRadio$8;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio;->btnStop:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/MainActivityRadio$9;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivityRadio$9;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->imageViewAlbumArt:Landroid/widget/ImageView;

    new-instance v1, Lcom/app/orsozoxi/MainActivityRadio$10;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivityRadio$10;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static updateUI()V
    .locals 4

    .line 272
    :try_start_0
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Radio/MediaItem;

    .line 273
    sget-object v1, Lcom/app/orsozoxi/MainActivityRadio;->playingSong:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/app/orsozoxi/Radio/MediaItem;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Radio/MediaItem;->getArtist()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Radio/MediaItem;->getAlbum()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 278
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->imageViewAlbumArt:Landroid/widget/ImageView;

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    sget-object v2, Lcom/app/orsozoxi/MainActivityRadio;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/app/orsozoxi/Radio/UtilFunctions;->getDefaultAlbumArt(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 280
    sget-object v0, Lcom/app/orsozoxi/MainActivityRadio;->linearLayoutPlayingSong:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 52
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0045

    .line 53
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivityRadio;->setContentView(I)V

    .line 54
    sput-object p0, Lcom/app/orsozoxi/MainActivityRadio;->context:Landroid/content/Context;

    const p1, 0x7f09050c

    .line 57
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    .line 58
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 59
    new-instance v0, Landroid/webkit/WebViewClient;

    invoke-direct {v0}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 60
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 61
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 62
    const-string v0, "https://orsozoxi.net/radio/radio_fn.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 64
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivityRadio;->init()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 239
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    .line 242
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 244
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    goto :goto_0

    .line 247
    :cond_0
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    .line 252
    invoke-static {}, Lcom/app/orsozoxi/MainActivityRadio;->updateUI()V

    .line 256
    :cond_1
    invoke-static {}, Lcom/app/orsozoxi/MainActivityRadio;->changeButton()V

    .line 257
    new-instance v0, Lcom/app/orsozoxi/MainActivityRadio$11;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivityRadio$11;-><init>(Lcom/app/orsozoxi/MainActivityRadio;)V

    sput-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->PROGRESSBAR_HANDLER:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
