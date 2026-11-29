.class public Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "NewSaintsSelectionActivity.java"


# instance fields
.field private headerScroll:Landroid/widget/HorizontalScrollView;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-app-orsozoxi-saints-NewSaintsSelectionActivity(Ljava/util/ArrayList;Landroid/view/View;)V
    .locals 0

    .line 52
    invoke-static {p0, p1}, Lcom/app/orsozoxi/saints/SaintsHelper;->saveFavoriteSaints(Landroid/app/Activity;Ljava/util/ArrayList;)V

    .line 53
    invoke-virtual {p0}, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 22
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0046

    .line 23
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->setContentView(I)V

    const p1, 0x7f09024d

    .line 25
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const p1, 0x7f0901d3

    .line 26
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/HorizontalScrollView;

    iput-object p1, p0, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->headerScroll:Landroid/widget/HorizontalScrollView;

    .line 29
    const-string p1, "psalmodySanawy/Saints_Doxology.xls"

    .line 30
    invoke-static {p0, p1}, Lcom/app/orsozoxi/saints/SaintsHelper;->readSaintsSheetAndReturnSaintsSelectionsList(Landroid/app/Activity;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 35
    iget-object v0, p0, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    .line 36
    iget-object v0, p0, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 38
    iget-object v0, p0, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 41
    new-instance v0, Lcom/app/orsozoxi/saints/ScrollSyncManager;

    invoke-direct {v0}, Lcom/app/orsozoxi/saints/ScrollSyncManager;-><init>()V

    .line 44
    iget-object v1, p0, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->headerScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/saints/ScrollSyncManager;->registerScrollView(Landroid/widget/HorizontalScrollView;)V

    .line 47
    new-instance v1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;

    invoke-direct {v1, p1, v0}, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;-><init>(Ljava/util/List;Lcom/app/orsozoxi/saints/ScrollSyncManager;)V

    .line 48
    iget-object v0, p0, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const v0, 0x7f0900ae

    .line 51
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/saints/NewSaintsSelectionActivity;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
