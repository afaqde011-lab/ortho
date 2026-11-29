.class public Lcom/app/orsozoxi/Youtube/MainActivityYoutube;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivityYoutube.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;
    }
.end annotation


# instance fields
.field private isHistoryH120:Z

.field private mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

.field private max:I

.field private noConent_tv:Landroid/widget/TextView;

.field private playlistsAdapter:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

.field private playlistsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;",
            ">;"
        }
    .end annotation
.end field

.field private reloadImageView:Landroid/widget/ImageView;

.field private start:I

.field private token:Ljava/lang/String;

.field private total:I

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 50
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->start:I

    const/16 v1, 0x32

    .line 61
    iput v1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->max:I

    const/4 v1, 0x0

    .line 62
    iput-object v1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->token:Ljava/lang/String;

    .line 65
    iput-boolean v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->isHistoryH120:Z

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Landroid/widget/ImageView;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->reloadImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->getComedyVideos()V

    return-void
.end method

.method static synthetic access$1000(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->url:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)I
    .locals 0

    .line 50
    iget p0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->start:I

    return p0
.end method

.method static synthetic access$312(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;I)I
    .locals 1

    .line 50
    iget v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->start:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->start:I

    return v0
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)I
    .locals 0

    .line 50
    iget p0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->total:I

    return p0
.end method

.method static synthetic access$402(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;I)I
    .locals 0

    .line 50
    iput p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->total:I

    return p1
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Ljava/util/ArrayList;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->playlistsList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$602(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->token:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->setAdapter()V

    return-void
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->playlistsAdapter:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    return-object p0
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Landroid/widget/TextView;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->noConent_tv:Landroid/widget/TextView;

    return-object p0
.end method

.method private getComedyVideos()V
    .locals 3

    .line 180
    invoke-static {p0}, Lcom/app/orsozoxi/Others/Util;->hasConnection(Landroid/app/Activity;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const v0, 0x7f120308

    .line 183
    invoke-static {p0, v0}, Lcom/app/orsozoxi/Others/Util;->showToast(Landroid/app/Activity;I)V

    .line 184
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->reloadImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_0
    const v0, 0x7f090211

    .line 186
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09037d

    .line 187
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 191
    iget-boolean v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->isHistoryH120:Z

    if-eqz v0, :cond_1

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "https://www.googleapis.com/youtube/v3/playlists?part=snippet&channelId=UCAga3fiKOaUy0xVAl2f856Q&key=AIzaSyDwG5e0laBuPvmeVjjL6L84JaSUWVtjeIA&maxResults="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->max:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->url:Ljava/lang/String;

    goto :goto_0

    .line 194
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "https://www.googleapis.com/youtube/v3/playlists?part=snippet&channelId=UCU6j31zEB-Bo-1vDWlQOF2g&key=AIzaSyDwG5e0laBuPvmeVjjL6L84JaSUWVtjeIA&maxResults="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->max:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->url:Ljava/lang/String;

    .line 195
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->token:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&pageToken="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->token:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->url:Ljava/lang/String;

    .line 199
    :cond_2
    new-instance v0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;-><init>(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private initView()V
    .locals 1

    const v0, 0x7f0904e2

    .line 162
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->playlistsList:Ljava/util/ArrayList;

    const v0, 0x7f09031c

    .line 172
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->noConent_tv:Landroid/widget/TextView;

    const/4 v0, 0x0

    .line 173
    iput v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->total:I

    .line 175
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->getComedyVideos()V

    return-void
.end method

.method private setAdapter()V
    .locals 3

    .line 419
    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->playlistsList:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;-><init>(Landroid/app/Activity;Ljava/util/ArrayList;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->playlistsAdapter:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    .line 420
    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    invoke-virtual {v1, v0}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->setAdapter(Lcom/marshalchen/ultimaterecyclerview/UltimateViewAdapter;)V

    .line 423
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 425
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->setHasFixedSize(Z)V

    .line 431
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    new-instance v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$3;-><init>(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V

    invoke-virtual {v0, v1}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->setOnLoadMoreListener(Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView$OnLoadMoreListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 69
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c003e

    .line 70
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->setContentView(I)V

    .line 72
    new-instance p1, Landroid/os/StrictMode$ThreadPolicy$Builder;

    invoke-direct {p1}, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>()V

    invoke-virtual {p1}, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitAll()Landroid/os/StrictMode$ThreadPolicy$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object p1

    .line 73
    invoke-static {p1}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    const p1, 0x7f090211

    .line 76
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->reloadImageView:Landroid/widget/ImageView;

    const v0, 0x7f0904be

    .line 78
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 80
    invoke-virtual {p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "isHistory"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 81
    invoke-virtual {p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->isHistoryH120:Z

    .line 83
    :cond_0
    iget-boolean v1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->isHistoryH120:Z

    if-eqz v1, :cond_1

    .line 84
    const-string/jumbo v1, "\u0628\u0631\u0646\u0627\u0645\u062c H120"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 86
    :cond_1
    const-string/jumbo v1, "\u0642\u0646\u0627\u0629 \u0627\u0644\u064a\u0648\u062a\u064a\u0648\u0628"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    :goto_0
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->initView()V

    const v0, 0x7f0900d4

    .line 89
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 90
    new-instance v1, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v1, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v3, 0x7f0c00bd

    .line 91
    invoke-virtual {v1, v3}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    .line 92
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 93
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v2, 0x7f090245

    .line 94
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ExpandableListView;

    .line 95
    new-instance v3, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v3, p0, p0, v4, v5}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 97
    invoke-virtual {v2, v3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 98
    new-instance v2, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$1;

    invoke-direct {v2, p0, v1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$1;-><init>(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$2;-><init>(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
