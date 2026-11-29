.class public Lcom/app/orsozoxi/ShowHighlightsActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "ShowHighlightsActivity.java"


# instance fields
.field private final CONTEXT_MENU_ID:I

.field actionsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field adapterglav:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field arabibleglaves:[Ljava/lang/String;

.field bibleAdapter:Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;

.field bookin:I

.field bookmarked:Z

.field books:[Ljava/lang/String;

.field chapterin:I

.field chaptersnumbers:I

.field private content:Landroid/view/View;

.field counterr:I

.field private ctx:Landroid/content/Context;

.field private current_book_number:I

.field private current_chapter_number:I

.field d:Ljava/util/Dictionary;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Dictionary<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field def:I

.field private firsttime:I

.field info:Landroid/widget/AdapterView$AdapterContextMenuInfo;

.field legendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation
.end field

.field levels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field levelsMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private listViewFootballLegend:Landroid/widget/ListView;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field private message:Ljava/lang/String;

.field pos:I

.field private searchResultBeans:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private selectedToShare:I

.field t:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 56
    iput v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->current_book_number:I

    .line 57
    iput v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->current_chapter_number:I

    .line 60
    iput-boolean v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->bookmarked:Z

    .line 61
    iput v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->firsttime:I

    .line 62
    iput v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->pos:I

    const/4 v1, 0x1

    .line 73
    iput v1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->CONTEXT_MENU_ID:I

    .line 74
    const-string v1, ""

    iput-object v1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->message:Ljava/lang/String;

    .line 75
    iput v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->selectedToShare:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/ShowHighlightsActivity;)Landroid/widget/ListView;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->listViewFootballLegend:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$002(Lcom/app/orsozoxi/ShowHighlightsActivity;Landroid/widget/ListView;)Landroid/widget/ListView;
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->listViewFootballLegend:Landroid/widget/ListView;

    return-object p1
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/ShowHighlightsActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->getData()V

    return-void
.end method

.method private getData()V
    .locals 3

    const v0, 0x7f09037f

    .line 148
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    .line 149
    new-instance v1, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/ShowHighlightsActivity;)V

    invoke-static {v1}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v1

    .line 159
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v1

    .line 160
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/ShowHighlightsActivity;Landroid/widget/ProgressBar;)V

    .line 161
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method


# virtual methods
.method synthetic lambda$getData$0$com-app-orsozoxi-ShowHighlightsActivity()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 151
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 152
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz v0, :cond_0

    .line 155
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/highlightAyat;->getAyat()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->searchResultBeans:Ljava/util/ArrayList;

    .line 157
    :cond_0
    const-string v0, "Executed"

    return-object v0
.end method

.method synthetic lambda$getData$1$com-app-orsozoxi-ShowHighlightsActivity(Landroid/widget/ProgressBar;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const/16 p2, 0x8

    .line 163
    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 164
    new-instance p1, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;

    iget-object p2, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->ctx:Landroid/content/Context;

    const v0, 0x7f0c00af

    iget-object v1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->searchResultBeans:Ljava/util/ArrayList;

    invoke-direct {p1, p2, v0, v1}, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;-><init>(Landroid/content/Context;ILjava/util/ArrayList;)V

    iput-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->bibleAdapter:Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;

    .line 166
    iget-object p2, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 167
    iget-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->searchResultBeans:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 169
    invoke-virtual {p0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f120309

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 170
    invoke-virtual {p0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->finish()V

    .line 172
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->bibleAdapter:Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 81
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0050

    .line 82
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ShowHighlightsActivity;->setContentView(I)V

    .line 84
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->searchResultBeans:Ljava/util/ArrayList;

    .line 85
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 86
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v0, 0x7f080091

    if-eqz p1, :cond_0

    .line 89
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_1

    .line 90
    invoke-virtual {p0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    goto :goto_0

    .line 93
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_1
    :goto_0
    const p1, 0x7f0900d4

    .line 96
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ShowHighlightsActivity;->findViewById(I)Landroid/view/View;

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
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/ShowHighlightsActivity;->findViewById(I)Landroid/view/View;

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
    new-instance v1, Lcom/app/orsozoxi/ShowHighlightsActivity$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/ShowHighlightsActivity$1;-><init>(Lcom/app/orsozoxi/ShowHighlightsActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    iput-object p0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity;->ctx:Landroid/content/Context;

    .line 114
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/ShowHighlightsActivity$2;-><init>(Lcom/app/orsozoxi/ShowHighlightsActivity;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 217
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 225
    invoke-static {p0}, Lcom/app/orsozoxi/AppLeftSlider;->setCurrentActivity(Landroid/app/Activity;)V

    .line 226
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method
