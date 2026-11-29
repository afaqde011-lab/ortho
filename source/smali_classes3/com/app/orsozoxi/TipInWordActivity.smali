.class public Lcom/app/orsozoxi/TipInWordActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "TipInWordActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;,
        Lcom/app/orsozoxi/TipInWordActivity$RssHolder;
    }
.end annotation


# static fields
.field private static final TOPSTORIES:Ljava/lang/String; = "https://www.orsozoxi.net/archives/category/media/audio_library/fr_marcos_zaky/info-in-word/feed"


# instance fields
.field alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

.field cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private mNewsFeeder:Lcom/app/orsozoxi/Others/NewsFeedParserothers;

.field private mRssAdap:Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;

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
.method public constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 63
    new-instance v0, Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/AlertDialogManager;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    return-void
.end method

.method private getData(Ljava/lang/String;)V
    .locals 3

    const v0, 0x7f090384

    .line 289
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 290
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1201b3

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 292
    new-instance v0, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/TipInWordActivity;Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 301
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 302
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/TipInWordActivity;)V

    .line 303
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->doFinally(Lio/reactivex/functions/Action;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/TipInWordActivity;)V

    new-instance v1, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda3;-><init>()V

    .line 304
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

    .line 340
    const-string v0, "RSS_ERROR"

    const-string v1, "TipInWord feed loading failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public checkinternet()Z
    .locals 2

    .line 416
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

    .line 418
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$getData$0$com-app-orsozoxi-TipInWordActivity(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 294
    new-instance v0, Lcom/app/orsozoxi/Others/NewsFeedParserothers;

    invoke-direct {v0, p1}, Lcom/app/orsozoxi/Others/NewsFeedParserothers;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->mNewsFeeder:Lcom/app/orsozoxi/Others/NewsFeedParserothers;

    .line 295
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/NewsFeedParserothers;->parse()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    .line 298
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1
.end method

.method synthetic lambda$getData$1$com-app-orsozoxi-TipInWordActivity()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const v0, 0x7f090384

    .line 303
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$getData$2$com-app-orsozoxi-TipInWordActivity(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 308
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssAdap:Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;

    if-eqz v0, :cond_0

    .line 309
    invoke-virtual {v0}, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;->clear()V

    .line 312
    :cond_0
    new-instance v0, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;

    const v1, 0x7f0c0168

    invoke-direct {v0, p0, p0, v1, p1}, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;-><init>(Lcom/app/orsozoxi/TipInWordActivity;Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssAdap:Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;

    .line 318
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 320
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssFeedList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 321
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssFeedList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 323
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssListView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssAdap:Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 325
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 328
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/CasheFeeds;

    if-nez v1, :cond_1

    .line 330
    new-instance v1, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/CasheFeeds;-><init>()V

    .line 333
    :cond_1
    invoke-virtual {v1, p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->setTipInWordFeeds(Ljava/util/List;)V

    .line 334
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 70
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001e

    .line 71
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordActivity;->setContentView(I)V

    const p1, 0x7f0904be

    .line 72
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f12048e

    .line 73
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 76
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 78
    new-instance p1, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    invoke-direct {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;-><init>()V

    new-instance v0, Lcom/nostra13/universalimageloader/core/display/RoundedBitmapDisplayer;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/nostra13/universalimageloader/core/display/RoundedBitmapDisplayer;-><init>(I)V

    .line 79
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->displayer(Lcom/nostra13/universalimageloader/core/display/BitmapDisplayer;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheInMemory()Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object v0, Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;->EXACTLY:Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;

    .line 80
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->imageScaleType(Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheOnDisc()Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    const v0, 0x7f080387

    .line 81
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageForEmptyUri(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 82
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageOnFail(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 83
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showStubImage(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 84
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->build()Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordActivity;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    .line 86
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 87
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v0, 0x7f080091

    if-eqz p1, :cond_0

    .line 90
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_1

    .line 91
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_1
    :goto_0
    const p1, 0x7f0900d4

    .line 96
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 97
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 98
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 99
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 100
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 101
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/TipInWordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 102
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 104
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 105
    new-instance v1, Lcom/app/orsozoxi/TipInWordActivity$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/TipInWordActivity$1;-><init>(Lcom/app/orsozoxi/TipInWordActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0903c3

    .line 114
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssListView:Landroid/widget/ListView;

    .line 115
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssFeedList:Ljava/util/List;

    .line 116
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 117
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/CasheFeeds;

    if-eqz p1, :cond_2

    .line 118
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getTipInWordFeeds()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getTipInWordFeeds()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 120
    new-instance v0, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;

    .line 121
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getTipInWordFeeds()Ljava/util/List;

    move-result-object v1

    const v2, 0x7f0c0168

    invoke-direct {v0, p0, p0, v2, v1}, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;-><init>(Lcom/app/orsozoxi/TipInWordActivity;Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssAdap:Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;

    .line 122
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssFeedList:Ljava/util/List;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getTipInWordFeeds()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 123
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssListView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssAdap:Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 128
    :cond_2
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordActivity;->checkinternet()Z

    move-result p1

    if-nez p1, :cond_3

    .line 130
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f12030a

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 133
    :cond_3
    const-string p1, "https://www.orsozoxi.net/archives/category/media/audio_library/fr_marcos_zaky/info-in-word/feed"

    invoke-direct {p0, p1}, Lcom/app/orsozoxi/TipInWordActivity;->getData(Ljava/lang/String;)V

    .line 135
    :goto_1
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssListView:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 136
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordActivity;->mRssListView:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/TipInWordActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/TipInWordActivity$2;-><init>(Lcom/app/orsozoxi/TipInWordActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 159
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
