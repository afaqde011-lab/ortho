.class public Lcom/app/orsozoxi/BackgroundActivationActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "BackgroundActivationActivity.java"


# instance fields
.field private alamSettings:Lcom/app/orsozoxi/Beans/AlamSettings;

.field private news:Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/BackgroundActivationActivity;)Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/app/orsozoxi/BackgroundActivationActivity;->news:Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    return-object p0
.end method


# virtual methods
.method public cancelButtonAction(Landroid/view/View;)V
    .locals 0

    .line 89
    invoke-virtual {p0}, Lcom/app/orsozoxi/BackgroundActivationActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 24
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0065

    .line 25
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/BackgroundActivationActivity;->setContentView(I)V

    const p1, 0x7f0904be

    .line 27
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/BackgroundActivationActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120392

    .line 28
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f0900d4

    .line 30
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/BackgroundActivationActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 31
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 32
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 33
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 34
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v2, 0x7f090245

    .line 35
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/BackgroundActivationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ExpandableListView;

    .line 36
    new-instance v3, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v3, p0, p0, v4, v5}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 38
    invoke-virtual {v2, v3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 39
    new-instance v2, Lcom/app/orsozoxi/BackgroundActivationActivity$1;

    invoke-direct {v2, p0, v0}, Lcom/app/orsozoxi/BackgroundActivationActivity$1;-><init>(Lcom/app/orsozoxi/BackgroundActivationActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    new-instance p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/BackgroundActivationActivity;->news:Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const p1, 0x7f090394

    .line 49
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/BackgroundActivationActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    .line 50
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 52
    new-instance v2, Lcom/app/orsozoxi/BackgroundActivationActivity$2;

    invoke-direct {v2, p0, v0}, Lcom/app/orsozoxi/BackgroundActivationActivity$2;-><init>(Lcom/app/orsozoxi/BackgroundActivationActivity;Lcom/app/orsozoxi/Others/SavePrefs;)V

    invoke-virtual {p1, v2}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 70
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v3, 0x7f090319

    if-eqz v2, :cond_1

    .line 73
    invoke-virtual {v2}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f09050f

    .line 74
    invoke-virtual {p1, v0}, Landroid/widget/RadioGroup;->check(I)V

    return-void

    .line 76
    :cond_0
    invoke-virtual {p1, v3}, Landroid/widget/RadioGroup;->check(I)V

    return-void

    .line 80
    :cond_1
    invoke-virtual {p1, v3}, Landroid/widget/RadioGroup;->check(I)V

    .line 81
    new-instance p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;-><init>()V

    .line 82
    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->setWhiteBackground(Z)V

    .line 83
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    return-void
.end method
