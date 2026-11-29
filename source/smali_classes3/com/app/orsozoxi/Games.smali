.class public Lcom/app/orsozoxi/Games;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Games.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 19
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0030

    .line 20
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Games;->setContentView(I)V

    const p1, 0x7f0904be

    .line 22
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Games;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f12045f

    .line 23
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f0900d4

    .line 26
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Games;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 27
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 28
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 29
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 30
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 31
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Games;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 32
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 34
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 35
    new-instance v1, Lcom/app/orsozoxi/Games$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/Games$1;-><init>(Lcom/app/orsozoxi/Games;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09038e

    .line 44
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Games;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Games$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Games$2;-><init>(Lcom/app/orsozoxi/Games;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090292

    .line 53
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Games;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Games$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Games$3;-><init>(Lcom/app/orsozoxi/Games;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
