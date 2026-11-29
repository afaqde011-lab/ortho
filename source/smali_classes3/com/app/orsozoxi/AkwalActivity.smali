.class public Lcom/app/orsozoxi/AkwalActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "AkwalActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/AkwalActivity$RssAdapter;,
        Lcom/app/orsozoxi/AkwalActivity$RssHolder;
    }
.end annotation


# static fields
.field private static TOPSTORIES:Ljava/lang/String; = ""


# instance fields
.field alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

.field cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private mNewsFeeder:Lcom/app/orsozoxi/Others/NewsFeedParserothers;

.field private mRssAdap:Lcom/app/orsozoxi/AkwalActivity$RssAdapter;

.field public mRssFeedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation
.end field

.field private mRssListView:Landroid/widget/ListView;

.field options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 60
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 66
    new-instance v0, Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/AlertDialogManager;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 60
    sget-object v0, Lcom/app/orsozoxi/AkwalActivity;->TOPSTORIES:Ljava/lang/String;

    return-object v0
.end method

.method private getData(Ljava/lang/String;)V
    .locals 3

    const v0, 0x7f090384

    .line 320
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 321
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f120034

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 323
    new-instance v0, Lcom/app/orsozoxi/AkwalActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/AkwalActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/AkwalActivity;Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 332
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 333
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/AkwalActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AkwalActivity$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/AkwalActivity;)V

    .line 334
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->doFinally(Lio/reactivex/functions/Action;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/AkwalActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AkwalActivity$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/AkwalActivity;)V

    new-instance v1, Lcom/app/orsozoxi/AkwalActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/app/orsozoxi/AkwalActivity$$ExternalSyntheticLambda3;-><init>()V

    .line 335
    invoke-virtual {p1, v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method static synthetic lambda$getData$3(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 370
    const-string v0, "RSS_ERROR"

    const-string v1, "Feed loading failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public checkinternet()Z
    .locals 2

    .line 442
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

    .line 444
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$getData$0$com-app-orsozoxi-AkwalActivity(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 325
    new-instance v0, Lcom/app/orsozoxi/Others/NewsFeedParserothers;

    invoke-direct {v0, p1}, Lcom/app/orsozoxi/Others/NewsFeedParserothers;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->mNewsFeeder:Lcom/app/orsozoxi/Others/NewsFeedParserothers;

    .line 326
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/NewsFeedParserothers;->parse()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    .line 329
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1
.end method

.method synthetic lambda$getData$1$com-app-orsozoxi-AkwalActivity()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const v0, 0x7f090384

    .line 334
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$getData$2$com-app-orsozoxi-AkwalActivity(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 339
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssAdap:Lcom/app/orsozoxi/AkwalActivity$RssAdapter;

    if-eqz v0, :cond_0

    .line 340
    invoke-virtual {v0}, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;->clear()V

    .line 343
    :cond_0
    new-instance v0, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;

    const v1, 0x7f0c0168

    invoke-direct {v0, p0, p0, v1, p1}, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;-><init>(Lcom/app/orsozoxi/AkwalActivity;Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssAdap:Lcom/app/orsozoxi/AkwalActivity$RssAdapter;

    .line 349
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 351
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssFeedList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 352
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssFeedList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 354
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssListView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssAdap:Lcom/app/orsozoxi/AkwalActivity$RssAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 356
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 359
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/CasheFeeds;

    if-nez v1, :cond_1

    .line 361
    new-instance v1, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/CasheFeeds;-><init>()V

    .line 364
    :cond_1
    invoke-virtual {v1, p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->setAkwalFeeds(Ljava/util/List;)V

    .line 365
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 73
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001e

    .line 74
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalActivity;->setContentView(I)V

    const p1, 0x7f0904be

    .line 75
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 78
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 79
    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/AkwalActivity;->TOPSTORIES:Ljava/lang/String;

    .line 80
    const-string v1, "https://orsozoxi.net/archives/category/taks/feed"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f120484

    .line 82
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 84
    :cond_0
    const-string v0, "https://www.orsozoxi.net/archives/category/cards/feed"

    sget-object v1, Lcom/app/orsozoxi/AkwalActivity;->TOPSTORIES:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f12017b

    .line 86
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    const v0, 0x7f120033

    .line 89
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 91
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 93
    new-instance p1, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    invoke-direct {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;-><init>()V

    new-instance v0, Lcom/nostra13/universalimageloader/core/display/RoundedBitmapDisplayer;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/nostra13/universalimageloader/core/display/RoundedBitmapDisplayer;-><init>(I)V

    .line 94
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->displayer(Lcom/nostra13/universalimageloader/core/display/BitmapDisplayer;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheInMemory()Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object v0, Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;->EXACTLY:Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;

    .line 95
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->imageScaleType(Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheOnDisc()Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    const v0, 0x7f080387

    .line 96
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageForEmptyUri(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 97
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageOnFail(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 98
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showStubImage(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 99
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->build()Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/AkwalActivity;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    .line 101
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 102
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v0, 0x7f080091

    if-eqz p1, :cond_2

    .line 105
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_3

    .line 106
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    goto :goto_1

    .line 109
    :cond_2
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_3
    :goto_1
    const p1, 0x7f0900d4

    .line 111
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 112
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 113
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 114
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 115
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 116
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AkwalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 117
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 119
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 120
    new-instance v1, Lcom/app/orsozoxi/AkwalActivity$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/AkwalActivity$1;-><init>(Lcom/app/orsozoxi/AkwalActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0903c3

    .line 129
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssListView:Landroid/widget/ListView;

    .line 130
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssFeedList:Ljava/util/List;

    .line 132
    sget-object p1, Lcom/app/orsozoxi/AkwalActivity;->TOPSTORIES:Ljava/lang/String;

    const-string v0, "https://www.orsozoxi.net/archives/category/konuz/akwaal/feed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 134
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 135
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/CasheFeeds;

    if-eqz p1, :cond_4

    .line 136
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getAkwalFeeds()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getAkwalFeeds()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 138
    new-instance v0, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;

    .line 139
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getAkwalFeeds()Ljava/util/List;

    move-result-object v1

    const v2, 0x7f0c0168

    invoke-direct {v0, p0, p0, v2, v1}, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;-><init>(Lcom/app/orsozoxi/AkwalActivity;Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssAdap:Lcom/app/orsozoxi/AkwalActivity$RssAdapter;

    .line 140
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssFeedList:Ljava/util/List;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getAkwalFeeds()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 141
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssListView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssAdap:Lcom/app/orsozoxi/AkwalActivity$RssAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 145
    :cond_4
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalActivity;->checkinternet()Z

    move-result p1

    if-nez p1, :cond_5

    .line 147
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f12030a

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_2

    .line 151
    :cond_5
    sget-object p1, Lcom/app/orsozoxi/AkwalActivity;->TOPSTORIES:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/app/orsozoxi/AkwalActivity;->getData(Ljava/lang/String;)V

    .line 153
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssListView:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 154
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalActivity;->mRssListView:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/AkwalActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AkwalActivity$2;-><init>(Lcom/app/orsozoxi/AkwalActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 183
    :catch_0
    const-string p1, "Error"

    const-string v0, "Loading exception"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
