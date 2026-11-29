.class public Lcom/app/orsozoxi/MainActivitysite_aya3t;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivitysite_aya3t.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;,
        Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;
    }
.end annotation


# static fields
.field private static TOPSTORIES:Ljava/lang/String; = ""


# instance fields
.field alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

.field cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

.field private content:Landroid/view/View;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private mNewsFeeder:Lcom/app/orsozoxi/Others/NewsFeedParserothers;

.field private mRssAdap:Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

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

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 54
    new-instance v0, Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/AlertDialogManager;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 46
    sget-object v0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->TOPSTORIES:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivitysite_aya3t;)Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssAdap:Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    return-object p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/MainActivitysite_aya3t;Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;)Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssAdap:Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    return-object p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/MainActivitysite_aya3t;)Landroid/widget/ListView;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssListView:Landroid/widget/ListView;

    return-object p0
.end method

.method private doRssFeed(Ljava/lang/String;)V
    .locals 3

    const v0, 0x7f090384

    .line 250
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 251
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1204b3

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 252
    new-instance v0, Lcom/app/orsozoxi/MainActivitysite_aya3t$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/MainActivitysite_aya3t$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 256
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 257
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivitysite_aya3t$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivitysite_aya3t$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;)V

    .line 258
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method


# virtual methods
.method public checkinternet()Z
    .locals 2

    .line 367
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

    .line 369
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$doRssFeed$0$com-app-orsozoxi-MainActivitysite_aya3t(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 253
    new-instance v0, Lcom/app/orsozoxi/Others/NewsFeedParserothers;

    invoke-direct {v0, p1}, Lcom/app/orsozoxi/Others/NewsFeedParserothers;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mNewsFeeder:Lcom/app/orsozoxi/Others/NewsFeedParserothers;

    .line 254
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/NewsFeedParserothers;->parse()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$doRssFeed$1$com-app-orsozoxi-MainActivitysite_aya3t(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const v0, 0x7f090384

    .line 260
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 261
    new-instance v0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;-><init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;Ljava/util/List;)V

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 71
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001e

    .line 72
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->setContentView(I)V

    const p1, 0x7f0904be

    .line 74
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120472

    .line 75
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 77
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 78
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 81
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 82
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v0, 0x7f080091

    if-eqz p1, :cond_0

    .line 84
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_1

    .line 85
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    goto :goto_0

    .line 87
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 89
    :cond_1
    :goto_0
    const-string p1, "https://www.orsozoxi.net/archives/category/konuz/trueaya/feed"

    sput-object p1, Lcom/app/orsozoxi/MainActivitysite_aya3t;->TOPSTORIES:Ljava/lang/String;

    const p1, 0x7f0900d4

    .line 91
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 92
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 93
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 94
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 95
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 96
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 97
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 99
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 100
    new-instance v1, Lcom/app/orsozoxi/MainActivitysite_aya3t$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/MainActivitysite_aya3t$1;-><init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0903c3

    .line 110
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssListView:Landroid/widget/ListView;

    .line 111
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssFeedList:Ljava/util/List;

    .line 112
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 113
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/CasheFeeds;

    if-eqz p1, :cond_2

    .line 114
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getTrueAyahFeeds()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getTrueAyahFeeds()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 115
    new-instance v0, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    .line 116
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getTrueAyahFeeds()Ljava/util/List;

    move-result-object v1

    const v2, 0x7f0c0168

    invoke-direct {v0, p0, p0, v2, v1}, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;-><init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssAdap:Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    .line 117
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssFeedList:Ljava/util/List;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->getTrueAyahFeeds()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 118
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssListView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssAdap:Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 122
    :cond_2
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->checkinternet()Z

    move-result p1

    if-nez p1, :cond_3

    .line 123
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f12030a

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 125
    :cond_3
    sget-object p1, Lcom/app/orsozoxi/MainActivitysite_aya3t;->TOPSTORIES:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->doRssFeed(Ljava/lang/String;)V

    .line 127
    :goto_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssListView:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 128
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssListView:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/MainActivitysite_aya3t$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivitysite_aya3t$2;-><init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 148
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

.method public onStart()V
    .locals 0

    .line 154
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStart()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 161
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStop()V

    return-void
.end method
