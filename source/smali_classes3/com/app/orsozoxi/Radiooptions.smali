.class public Lcom/app/orsozoxi/Radiooptions;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Radiooptions.java"


# instance fields
.field cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

.field private gestureDetector:Landroid/view/GestureDetector;

.field isInternetPresent:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 21
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Radiooptions;->isInternetPresent:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public checkinternet()Z
    .locals 2

    .line 121
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Radiooptions;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Radiooptions;->cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

    .line 123
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Radiooptions;->isInternetPresent:Ljava/lang/Boolean;

    .line 124
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 27
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c002e

    .line 28
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Radiooptions;->setContentView(I)V

    .line 30
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radiooptions;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 31
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 33
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radiooptions;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f080091

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const p1, 0x7f0904be

    .line 34
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Radiooptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120376

    .line 35
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f0900d4

    .line 37
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Radiooptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 38
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 39
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 40
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 41
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 42
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Radiooptions;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 43
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 45
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 46
    new-instance v1, Lcom/app/orsozoxi/Radiooptions$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/Radiooptions$1;-><init>(Lcom/app/orsozoxi/Radiooptions;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900c9

    .line 55
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Radiooptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Radiooptions$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Radiooptions$2;-><init>(Lcom/app/orsozoxi/Radiooptions;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900c4

    .line 75
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Radiooptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Radiooptions$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Radiooptions$3;-><init>(Lcom/app/orsozoxi/Radiooptions;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900d9

    .line 96
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Radiooptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Radiooptions$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Radiooptions$4;-><init>(Lcom/app/orsozoxi/Radiooptions;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
