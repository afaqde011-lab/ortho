.class public Lcom/app/orsozoxi/Fragments/RadioHomeFragment;
.super Landroidx/fragment/app/Fragment;
.source "RadioHomeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final CATEGORY:Ljava/lang/String; = "category"

.field public static final CHANNEL:Ljava/lang/String; = "channel"

.field public static final DESCRIPTION:Ljava/lang/String; = "description"

.field public static final FEEDBURNERORIGLINK:Ljava/lang/String; = "content:encoded"

.field public static final GUID:Ljava/lang/String; = "guid"

.field public static final ITEM:Ljava/lang/String; = "item"

.field public static final LINK:Ljava/lang/String; = "link"

.field public static final PUBLISHEDDATE:Ljava/lang/String; = "pubDate"

.field public static final TITLE:Ljava/lang/String; = "title"

.field static btnNext:Landroid/widget/Button;

.field static btnPause:Landroid/widget/Button;

.field static btnPlay:Landroid/widget/Button;

.field static btnPrevious:Landroid/widget/Button;

.field static imageViewAlbumArt:Landroid/widget/ImageView;

.field static linearLayoutPlayingSong:Landroid/widget/LinearLayout;

.field static playingSong:Landroid/widget/TextView;


# instance fields
.field private animationListener:Landroid/widget/ProgressBar;

.field btnPlayer:Landroid/widget/Button;

.field btnStop:Landroid/widget/Button;

.field private category:Ljava/lang/String;

.field customAdapter:Lcom/app/orsozoxi/Radio/CustomAdapter;

.field private description:Ljava/lang/String;

.field private factory:Lorg/xmlpull/v1/XmlPullParserFactory;

.field private feedburner:Ljava/lang/String;

.field private guid:Ljava/lang/String;

.field private link:Ljava/lang/String;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field private mImages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mediaLayout:Landroid/widget/RelativeLayout;

.field new_link:Ljava/lang/String;

.field private parser:Lorg/xmlpull/v1/XmlPullParser;

.field progressBar:Landroid/widget/ProgressBar;

.field private pubDate:Ljava/lang/String;

.field private quality:I

.field private rootView:Landroid/view/View;

.field private rssFeed:Lcom/app/orsozoxi/Beans/RSSFeed;

.field private rssFeedList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation
.end field

.field private tagName:Ljava/lang/String;

.field textBufferDuration:Landroid/widget/TextView;

.field private title:Ljava/lang/String;

.field private urlStream:Ljava/io/InputStream;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 69
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->customAdapter:Lcom/app/orsozoxi/Radio/CustomAdapter;

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mImages:Ljava/util/ArrayList;

    const/16 v0, 0x18

    .line 86
    iput v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->quality:I

    .line 662
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->new_link:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->startRadio()V

    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->alert()V

    return-void
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method private alert()V
    .locals 5

    .line 121
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 122
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c0093

    const/4 v3, 0x0

    .line 123
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 124
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-string v3, "RadioOrsozoxi"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 125
    const-string/jumbo v3, "skipMessage"

    const-string v4, "NOT checked"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0903fd

    .line 127
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 128
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 132
    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$1;

    invoke-direct {v1, p0, v3}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$1;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;Landroid/widget/CheckBox;)V

    const v3, 0x7f12032d

    invoke-virtual {v0, v3, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 153
    const-string v1, "checked"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 154
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    .line 158
    :cond_0
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->startRadio()V

    return-void
.end method

.method public static changeButton()V
    .locals 3

    .line 560
    sget-boolean v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 561
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPause:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 562
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPlay:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    return-void

    .line 564
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPause:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 565
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPlay:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public static downloadUrl(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 665
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 666
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 667
    const-string v0, "GET"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 668
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 669
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->connect()V

    .line 670
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method private getRadioDetails()V
    .locals 3

    .line 576
    new-instance v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 603
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 604
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    new-instance v2, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda2;-><init>()V

    .line 605
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private getViews()V
    .locals 2

    .line 372
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f090477

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sput-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->playingSong:Landroid/widget/TextView;

    .line 373
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0900a7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPlayer:Landroid/widget/Button;

    .line 375
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f090233

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mediaLayout:Landroid/widget/RelativeLayout;

    .line 376
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0900a9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPause:Landroid/widget/Button;

    .line 377
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0900aa

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPlay:Landroid/widget/Button;

    .line 378
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f090235

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    sput-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->linearLayoutPlayingSong:Landroid/widget/LinearLayout;

    .line 379
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f09037e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->progressBar:Landroid/widget/ProgressBar;

    .line 380
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0900ac

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnStop:Landroid/widget/Button;

    .line 381
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f090473

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->textBufferDuration:Landroid/widget/TextView;

    .line 383
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0901e9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    sput-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->imageViewAlbumArt:Landroid/widget/ImageView;

    .line 384
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0900a8

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnNext:Landroid/widget/Button;

    .line 385
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0900ab

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    sput-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPrevious:Landroid/widget/Button;

    return-void
.end method

.method private init()V
    .locals 3

    .line 211
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getViews()V

    .line 212
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->setListeners()V

    .line 213
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->playingSong:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 214
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0604e7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 215
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/Beans/RadioQuality;

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 216
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/RadioQuality;

    const/16 v1, 0x40

    if-nez v0, :cond_0

    .line 221
    iput v1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->quality:I

    return-void

    .line 226
    :cond_0
    iput v1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->quality:I

    .line 227
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget v1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->quality:I

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->listOfSongs(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    .line 228
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->setListItems()V

    return-void
.end method

.method private initFeeds()V
    .locals 4

    .line 679
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/Beans/Feeds;

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 680
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Feeds;

    if-eqz v0, :cond_0

    .line 682
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Feeds;->getFeeds()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Feeds;->getFeeds()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 684
    :goto_0
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Feeds;->getFeeds()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 686
    iget-object v2, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mImages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Feeds;->getFeeds()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/Beans/RSSFeed;

    invoke-virtual {v3}, Lcom/app/orsozoxi/Beans/RSSFeed;->getFeedburnerOrigLink()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 690
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/app/orsozoxi/Others/Util;->hasConnection(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 694
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parseData()V

    :cond_1
    return-void
.end method

.method private initFloating()V
    .locals 2

    .line 844
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0902a6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/16 v1, 0x8

    .line 845
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setVisibility(I)V

    .line 847
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 848
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 849
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$10;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$10;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    .line 857
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0901a3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initView()V
    .locals 3

    .line 102
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->initFloating()V

    .line 103
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->init()V

    .line 106
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->playingSong:Landroid/widget/TextView;

    const v1, 0x7f12020d

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 108
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    const v1, 0x7f09050c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 109
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 110
    new-instance v1, Landroid/webkit/WebViewClient;

    invoke-direct {v1}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 111
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 112
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 113
    const-string v1, "https://radio.orsozoxi.net/public/tracks1.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 115
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    return-void
.end method

.method static synthetic lambda$getRadioDetails$0()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 580
    const-string v0, "https://radio.orsozoxi.net:5024"

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 581
    invoke-virtual {v2}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    .line 580
    invoke-static {v2, v3, v0}, Lorg/jsoup/Jsoup;->parse(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    .line 592
    :goto_0
    invoke-virtual {v0}, Lorg/jsoup/nodes/Document;->getAllElements()Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 593
    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->getElementsByIndexEquals(I)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v3

    .line 594
    const-string v4, "Currently playing:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 595
    const-string v0, ""

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Unknown"

    .line 596
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "-"

    .line 597
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 598
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1

    :catch_0
    move-exception v0

    .line 587
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-object v1
.end method

.method static synthetic lambda$getRadioDetails$3(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 623
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 624
    sget-object p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->playingSong:Landroid/widget/TextView;

    const-string v0, "-"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private parseData()V
    .locals 2

    .line 701
    new-instance v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda4;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 705
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 706
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda5;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    .line 707
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private setListItems()V
    .locals 4

    .line 366
    new-instance v0, Lcom/app/orsozoxi/Radio/CustomAdapter;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f0c0080

    sget-object v3, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    invoke-direct {v0, v1, v2, v3}, Lcom/app/orsozoxi/Radio/CustomAdapter;-><init>(Landroid/content/Context;ILjava/util/ArrayList;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->customAdapter:Lcom/app/orsozoxi/Radio/CustomAdapter;

    return-void
.end method

.method private setListeners()V
    .locals 2

    .line 389
    const-string v0, "TAG"

    const-string v1, "TAG Tapped INOUT(OUT)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPlayer:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$2;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$2;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPlay:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$3;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 415
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPause:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$4;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$4;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 440
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnNext:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$5;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$5;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 447
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPrevious:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$6;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$6;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnStop:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$7;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$7;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 473
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->imageViewAlbumArt:Landroid/widget/ImageView;

    new-instance v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$8;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$8;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private startRadio()V
    .locals 4

    const/4 v0, 0x0

    .line 166
    sput-boolean v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    .line 167
    sput v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    .line 170
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 172
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    goto :goto_0

    .line 175
    :cond_0
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    :goto_0
    if-nez v0, :cond_2

    .line 180
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "quality"

    if-lt v0, v1, :cond_1

    .line 185
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v3, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {v0, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 186
    iget v1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->quality:I

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 188
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_1

    .line 192
    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v3, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {v0, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 193
    iget v1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->quality:I

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 194
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    .line 198
    :cond_2
    :try_start_0
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 203
    :catch_0
    :goto_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->updateUI()V

    .line 204
    invoke-static {}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->changeButton()V

    .line 205
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/app/orsozoxi/Radio/Controls;->playControl(Landroid/content/Context;)V

    .line 207
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getRadioDetails()V

    return-void
.end method


# virtual methods
.method public changeUI()V
    .locals 0

    .line 570
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->updateUI()V

    .line 571
    invoke-static {}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->changeButton()V

    return-void
.end method

.method synthetic lambda$getRadioDetails$1$com-app-orsozoxi-Fragments-RadioHomeFragment(Ljava/lang/Long;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 619
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getRadioDetails()V

    return-void
.end method

.method synthetic lambda$getRadioDetails$2$com-app-orsozoxi-Fragments-RadioHomeFragment(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    if-eqz p1, :cond_0

    .line 609
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Radio/MediaItem;->setAlbum(Ljava/lang/String;)V

    .line 610
    sget-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Radio/MediaItem;

    .line 611
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->playingSong:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getArtist()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getAlbum()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 613
    :cond_0
    sget-object p1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->playingSong:Landroid/widget/TextView;

    const-string v0, "-"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const-wide/16 v0, 0x2d

    .line 617
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v0, v1, p1}, Lio/reactivex/Observable;->timer(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p1

    .line 618
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda3;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    .line 619
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method synthetic lambda$parseData$4$com-app-orsozoxi-Fragments-RadioHomeFragment()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 703
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parse()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$parseData$5$com-app-orsozoxi-Fragments-RadioHomeFragment(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    if-eqz p1, :cond_0

    .line 709
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 711
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/Beans/Feeds;

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 712
    new-instance v1, Lcom/app/orsozoxi/Beans/Feeds;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Feeds;-><init>()V

    .line 713
    invoke-virtual {v1, p1}, Lcom/app/orsozoxi/Beans/Feeds;->setFeeds(Ljava/util/ArrayList;)V

    .line 714
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 716
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mImages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 717
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 719
    iget-object v1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mImages:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Beans/RSSFeed;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Beans/RSSFeed;->getFeedburnerOrigLink()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 865
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0901a3

    if-eq p1, v0, :cond_0

    return-void

    .line 868
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c00a4

    const/4 v0, 0x0

    .line 92
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    .line 94
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->initView()V

    .line 96
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rootView:Landroid/view/View;

    return-object p1
.end method

.method public onResume()V
    .locals 2

    .line 513
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 517
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 520
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    goto :goto_0

    .line 522
    :cond_0
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    .line 527
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->updateUI()V

    .line 531
    :cond_1
    invoke-static {}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->changeButton()V

    .line 532
    new-instance v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$9;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$9;-><init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    sput-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->PROGRESSBAR_HANDLER:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public parse()Ljava/util/ArrayList;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    .line 762
    const-string v0, "http://gergesyaromany.net"

    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->factory:Lorg/xmlpull/v1/XmlPullParserFactory;

    .line 763
    invoke-virtual {v2}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    .line 764
    const-string v2, "http://gergesyaromany.net/category/radiohashtag3/feed"

    invoke-static {v2}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->downloadUrl(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->urlStream:Ljava/io/InputStream;

    .line 765
    iget-object v3, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 766
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    .line 768
    new-instance v3, Lcom/app/orsozoxi/Beans/RSSFeed;

    invoke-direct {v3}, Lcom/app/orsozoxi/Beans/RSSFeed;-><init>()V

    iput-object v3, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rssFeed:Lcom/app/orsozoxi/Beans/RSSFeed;

    .line 769
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rssFeedList:Ljava/util/ArrayList;

    const/4 v3, 0x0

    :goto_0
    const/4 v5, 0x1

    if-eq v2, v5, :cond_a

    if-nez v3, :cond_a

    .line 771
    iget-object v6, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->tagName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v7, 0x2

    .line 773
    const-string v8, "item"

    const-string v9, ""

    if-eq v2, v7, :cond_2

    const/4 v7, 0x3

    if-eq v2, v7, :cond_0

    goto/16 :goto_1

    .line 818
    :cond_0
    :try_start_1
    const-string v2, "channel"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v3, v5

    goto/16 :goto_1

    .line 820
    :cond_1
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->tagName:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 822
    new-instance v10, Lcom/app/orsozoxi/Beans/RSSFeed;

    iget-object v11, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->title:Ljava/lang/String;

    iget-object v12, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->new_link:Ljava/lang/String;

    iget-object v13, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->description:Ljava/lang/String;

    iget-object v14, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->category:Ljava/lang/String;

    iget-object v15, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->pubDate:Ljava/lang/String;

    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->guid:Ljava/lang/String;

    iget-object v5, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    move-object/from16 v16, v2

    move-object/from16 v17, v5

    invoke-direct/range {v10 .. v17}, Lcom/app/orsozoxi/Beans/RSSFeed;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v10, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rssFeed:Lcom/app/orsozoxi/Beans/RSSFeed;

    .line 826
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rssFeedList:Ljava/util/ArrayList;

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 827
    iput-object v9, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->new_link:Ljava/lang/String;

    goto/16 :goto_1

    .line 777
    :cond_2
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 778
    new-instance v2, Lcom/app/orsozoxi/Beans/RSSFeed;

    invoke-direct {v2}, Lcom/app/orsozoxi/Beans/RSSFeed;-><init>()V

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rssFeed:Lcom/app/orsozoxi/Beans/RSSFeed;

    .line 780
    :cond_3
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->tagName:Ljava/lang/String;

    const-string/jumbo v5, "title"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 781
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->title:Ljava/lang/String;

    .line 783
    :cond_4
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->tagName:Ljava/lang/String;

    const-string v5, "link"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 786
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->tagName:Ljava/lang/String;

    const-string v5, "description"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 789
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->tagName:Ljava/lang/String;

    const-string v5, "category"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 790
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->category:Ljava/lang/String;

    .line 792
    :cond_5
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->tagName:Ljava/lang/String;

    const-string v5, "pubDate"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 793
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->pubDate:Ljava/lang/String;

    .line 795
    :cond_6
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->tagName:Ljava/lang/String;

    const-string v5, "guid"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 796
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->guid:Ljava/lang/String;

    .line 799
    :cond_7
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->tagName:Ljava/lang/String;

    const-string v5, "content:encoded"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 800
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    .line 802
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    const-string/jumbo v5, "src="

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 804
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    const-string/jumbo v5, "src=\""

    invoke-virtual {v2, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x5

    .line 805
    iget-object v5, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    const-string v6, "\""

    invoke-virtual {v5, v6, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    .line 806
    iget-object v6, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    invoke-virtual {v6, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    .line 808
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9

    .line 809
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    goto :goto_1

    .line 812
    :cond_8
    iput-object v9, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->feedburner:Ljava/lang/String;

    .line 831
    :cond_9
    :goto_1
    iget-object v2, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 834
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 837
    :cond_a
    iget-object v0, v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->rssFeedList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setUserVisibleHint(Z)V
    .locals 2

    .line 340
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V

    .line 344
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 347
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    goto :goto_0

    .line 349
    :cond_0
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    :goto_0
    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    .line 354
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getRadioDetails()V

    :cond_1
    if-nez p1, :cond_2

    .line 360
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->parseData()V

    :cond_2
    return-void
.end method

.method public stopPlayer()V
    .locals 3

    .line 485
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->btnPause:Landroid/widget/Button;

    if-eqz v0, :cond_0

    .line 486
    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 489
    sput-boolean v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    .line 490
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->updateUI()V

    .line 491
    invoke-static {}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->changeButton()V

    .line 492
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/app/orsozoxi/Radio/Controls;->pauseControl(Landroid/content/Context;)V

    .line 495
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    .line 498
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 499
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentActivity;->stopService(Landroid/content/Intent;)Z

    return-void

    .line 502
    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 503
    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentActivity;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

.method public updateUI()V
    .locals 4

    .line 547
    :try_start_0
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Radio/MediaItem;

    .line 548
    sget-object v1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->playingSong:Landroid/widget/TextView;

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

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Radio/MediaItem;->getAlbum()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 553
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->imageViewAlbumArt:Landroid/widget/ImageView;

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/app/orsozoxi/Radio/UtilFunctions;->getDefaultAlbumArt(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 555
    sget-object v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->linearLayoutPlayingSong:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
