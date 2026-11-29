.class public Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "PlayListItemsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;
    }
.end annotation


# instance fields
.field private mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

.field private max:I

.field private noConent_tv:Landroid/widget/TextView;

.field private noContent_tv:Landroid/widget/TextView;

.field private playlistId:Ljava/lang/String;

.field private playlistItemsAdapter:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

.field private playlistItemsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;",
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
    .locals 1

    .line 51
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->start:I

    const/16 v0, 0x32

    .line 61
    iput v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->max:I

    .line 63
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->playlistId:Ljava/lang/String;

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->token:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->reloadImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->getBBImages()V

    return-void
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Ljava/lang/String;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->url:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)I
    .locals 0

    .line 51
    iget p0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->start:I

    return p0
.end method

.method static synthetic access$312(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;I)I
    .locals 1

    .line 51
    iget v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->start:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->start:I

    return v0
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)I
    .locals 0

    .line 51
    iget p0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->total:I

    return p0
.end method

.method static synthetic access$402(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;I)I
    .locals 0

    .line 51
    iput p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->total:I

    return p1
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->playlistItemsList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$602(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->token:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->setAdapter()V

    return-void
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->playlistItemsAdapter:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    return-object p0
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    return-object p0
.end method

.method private getBBImages()V
    .locals 5

    .line 167
    invoke-static {p0}, Lcom/app/orsozoxi/Others/Util;->hasConnection(Landroid/app/Activity;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const v0, 0x7f120308

    .line 169
    invoke-static {p0, v0}, Lcom/app/orsozoxi/Others/Util;->showToast(Landroid/app/Activity;I)V

    .line 170
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->reloadImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_0
    const v0, 0x7f090211

    .line 173
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09037d

    .line 174
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "http://www.googleapis.com/youtube/v3/playlistItems?part=snippet&playlistId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "playlistId"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&key=AIzaSyDwG5e0laBuPvmeVjjL6L84JaSUWVtjeIA&maxResults="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->max:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->url:Ljava/lang/String;

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "https://www.googleapis.com/youtube/v3/playlistItems?part=snippet&playlistId="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->max:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->url:Ljava/lang/String;

    .line 178
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->token:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&pageToken="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->token:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->url:Ljava/lang/String;

    .line 187
    :cond_1
    new-instance v0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;-><init>(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private initView()V
    .locals 1

    const v0, 0x7f0904e2

    .line 154
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    .line 155
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->playlistItemsList:Ljava/util/ArrayList;

    const v0, 0x7f09031c

    .line 156
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->noContent_tv:Landroid/widget/TextView;

    const/4 v0, 0x0

    .line 159
    iput v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->total:I

    .line 161
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->getBBImages()V

    return-void
.end method

.method private setAdapter()V
    .locals 3

    .line 417
    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->playlistItemsList:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;-><init>(Landroid/app/Activity;Ljava/util/ArrayList;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->playlistItemsAdapter:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    .line 418
    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    invoke-virtual {v1, v0}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->setAdapter(Lcom/marshalchen/ultimaterecyclerview/UltimateViewAdapter;)V

    .line 421
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 423
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->setHasFixedSize(Z)V

    .line 429
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->mTonesUltimateRecyclerView:Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    new-instance v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$3;-><init>(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V

    invoke-virtual {v0, v1}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->setOnLoadMoreListener(Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView$OnLoadMoreListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 70
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c004c

    .line 71
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->setContentView(I)V

    .line 73
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->initView()V

    const p1, 0x7f0904be

    .line 75
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f0900d4

    .line 77
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 78
    new-instance v1, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v1, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v2, 0x7f0c00bd

    .line 79
    invoke-virtual {v1, v2}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v2, 0x0

    .line 80
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 81
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v2, 0x7f090245

    .line 82
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ExpandableListView;

    .line 83
    new-instance v3, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v3, p0, p0, v4, v5}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 85
    invoke-virtual {v2, v3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 86
    new-instance v2, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$1;

    invoke-direct {v2, p0, v1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$1;-><init>(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    invoke-virtual {p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string/jumbo v1, "title"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    invoke-virtual {p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "playlistId"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->playlistId:Ljava/lang/String;

    const p1, 0x7f090211

    .line 99
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->reloadImageView:Landroid/widget/ImageView;

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "playlistId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->playlistId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "val"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$2;-><init>(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
