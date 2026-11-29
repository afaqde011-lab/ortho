.class public Lcom/app/orsozoxi/Sagda_menu;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Sagda_menu.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 44
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 45
    invoke-virtual {p0}, Lcom/app/orsozoxi/Sagda_menu;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0c0052

    .line 47
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Sagda_menu;->setContentView(I)V

    const p1, 0x7f0904be

    .line 49
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Sagda_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120398

    .line 50
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f0900d4

    .line 52
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Sagda_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 53
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 54
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 55
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 56
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 57
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Sagda_menu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 58
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 60
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 61
    new-instance v1, Lcom/app/orsozoxi/Sagda_menu$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/Sagda_menu$1;-><init>(Lcom/app/orsozoxi/Sagda_menu;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900d6

    .line 70
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Sagda_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Sagda_menu$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Sagda_menu$2;-><init>(Lcom/app/orsozoxi/Sagda_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900bb

    .line 80
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Sagda_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Sagda_menu$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Sagda_menu$3;-><init>(Lcom/app/orsozoxi/Sagda_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900cf

    .line 90
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Sagda_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Sagda_menu$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Sagda_menu$4;-><init>(Lcom/app/orsozoxi/Sagda_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900d7

    .line 100
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Sagda_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Sagda_menu$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Sagda_menu$5;-><init>(Lcom/app/orsozoxi/Sagda_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900d8

    .line 110
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Sagda_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Sagda_menu$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Sagda_menu$6;-><init>(Lcom/app/orsozoxi/Sagda_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
