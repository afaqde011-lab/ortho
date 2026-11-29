.class public Lcom/app/orsozoxi/MainActivity_PsalList;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_PsalList.java"


# instance fields
.field private content:Landroid/view/View;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private listViewFootballLegend:Landroid/widget/ListView;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field private psalomdyListAdapter:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 38
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c003c

    .line 39
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_PsalList;->setContentView(I)V

    .line 41
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_PsalList;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0904be

    .line 44
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_PsalList;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120455

    .line 45
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f0900d4

    .line 46
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_PsalList;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 47
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 48
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 49
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 50
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v2, 0x7f090245

    .line 51
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity_PsalList;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ExpandableListView;

    .line 52
    new-instance v3, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v3, p0, p0, v4, v5}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 54
    invoke-virtual {v2, v3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 55
    new-instance v2, Lcom/app/orsozoxi/MainActivity_PsalList$1;

    invoke-direct {v2, p0, v0}, Lcom/app/orsozoxi/MainActivity_PsalList$1;-><init>(Lcom/app/orsozoxi/MainActivity_PsalList;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090246

    .line 63
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_PsalList;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_PsalList;->listViewFootballLegend:Landroid/widget/ListView;

    .line 64
    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 65
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_PsalList;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setCacheColorHint(I)V

    .line 67
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_PsalList;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setClickable(Z)V

    .line 68
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_PsalList;->listViewFootballLegend:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_PsalList$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_PsalList$2;-><init>(Lcom/app/orsozoxi/MainActivity_PsalList;)V

    .line 69
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const p1, 0x7f0900ae

    .line 81
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_PsalList;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_PsalList$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_PsalList$3;-><init>(Lcom/app/orsozoxi/MainActivity_PsalList;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onResume()V
    .locals 7

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const v1, 0x7f120368

    .line 97
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_PsalList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v1, 0x7f120366

    .line 98
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_PsalList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v1, 0x7f12036a

    .line 99
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_PsalList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v1, 0x7f12036b

    .line 100
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_PsalList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v1, 0x7f120369

    .line 101
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_PsalList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v1, 0x7f120365

    .line 102
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_PsalList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v1, 0x7f120367

    .line 103
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_PsalList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v1, 0x7f120455

    .line 104
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_PsalList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {v1, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 107
    invoke-virtual {v1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    .line 109
    new-instance v2, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v3, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {v2, p0, v3}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 110
    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    if-eqz v1, :cond_1

    .line 111
    invoke-virtual {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_1

    const/4 v3, 0x0

    .line 113
    :goto_0
    invoke-virtual {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    if-eqz v2, :cond_0

    .line 117
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->getFavouriteListsNames()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v3, 0x1

    .line 122
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const v6, 0x7f12036d

    invoke-virtual {p0, v6}, Lcom/app/orsozoxi/MainActivity_PsalList;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    .line 128
    new-instance v1, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_PsalList;->psalomdyListAdapter:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    .line 129
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_PsalList;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_2

    .line 133
    :cond_2
    new-instance v2, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v2, p0, v0, v1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_PsalList;->psalomdyListAdapter:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    .line 134
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_PsalList;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 137
    :goto_2
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method
