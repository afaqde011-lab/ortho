.class public Lcom/app/orsozoxi/NewRadioActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "NewRadioActivity.java"


# static fields
.field private static activity:Landroid/app/Activity;

.field private static fragmentHome:Ljava/lang/String;


# instance fields
.field fragment:Landroidx/fragment/app/Fragment;

.field private fragmentTitle:Ljava/lang/String;

.field private mLoadingView:Landroid/widget/RelativeLayout;

.field private titleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 195
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lcom/app/orsozoxi/NewRadioActivity;->fragment:Landroidx/fragment/app/Fragment;

    .line 27
    iput-object v0, p0, Lcom/app/orsozoxi/NewRadioActivity;->fragmentTitle:Ljava/lang/String;

    return-void
.end method

.method public static dismissProgress()V
    .locals 2

    .line 227
    sget-object v0, Lcom/app/orsozoxi/NewRadioActivity;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    const v1, 0x7f0904e0

    .line 229
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private initFooter()V
    .locals 7

    const v0, 0x7f090091

    .line 135
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/NewRadioActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;

    .line 138
    new-instance v1, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;

    const v2, 0x7f120376

    const v3, 0x7f080130

    const v4, 0x7f0604e7

    invoke-direct {v1, v2, v3, v4}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;-><init>(III)V

    .line 139
    new-instance v2, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;

    const v3, 0x7f12047a

    const v5, 0x7f080139

    invoke-direct {v2, v3, v5, v4}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;-><init>(III)V

    .line 140
    new-instance v3, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;

    const v5, 0x7f12047b

    const v6, 0x7f08013b

    invoke-direct {v3, v5, v6, v4}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;-><init>(III)V

    .line 143
    invoke-virtual {v0, v3}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->addItem(Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;)V

    .line 144
    invoke-virtual {v0, v2}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->addItem(Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;)V

    .line 145
    invoke-virtual {v0, v1}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->addItem(Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;)V

    .line 148
    const-string v1, "#33479f"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setDefaultBackgroundColor(I)V

    const/4 v1, 0x0

    .line 151
    invoke-virtual {v0, v1}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setBehaviorTranslationEnabled(Z)V

    .line 154
    const-string v2, "#EE7429"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setAccentColor(I)V

    .line 155
    const-string v2, "#FFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setInactiveColor(I)V

    const/4 v2, 0x1

    .line 158
    invoke-virtual {v0, v2}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setForceTint(Z)V

    .line 161
    invoke-virtual {v0, v2}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setForceTitlesDisplay(Z)V

    .line 164
    invoke-virtual {v0, v1}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setColored(Z)V

    const/4 v1, 0x2

    .line 167
    invoke-virtual {v0, v1}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setCurrentItem(I)V

    .line 170
    const-string v1, "#F58220"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setNotificationBackgroundColor(I)V

    .line 177
    new-instance v1, Lcom/app/orsozoxi/NewRadioActivity$2;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/NewRadioActivity$2;-><init>(Lcom/app/orsozoxi/NewRadioActivity;)V

    invoke-virtual {v0, v1}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setOnTabSelectedListener(Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation$OnTabSelectedListener;)V

    .line 185
    new-instance v1, Lcom/app/orsozoxi/NewRadioActivity$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/NewRadioActivity$3;-><init>(Lcom/app/orsozoxi/NewRadioActivity;)V

    invoke-virtual {v0, v1}, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation;->setOnNavigationPositionListener(Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation$OnNavigationPositionListener;)V

    return-void
.end method

.method private initView()V
    .locals 1

    const v0, 0x7f0904be

    .line 80
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/NewRadioActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/NewRadioActivity;->titleTextView:Landroid/widget/TextView;

    const/4 v0, 0x2

    .line 81
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/NewRadioActivity;->displayView(I)V

    const v0, 0x7f120376

    .line 83
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/NewRadioActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/NewRadioActivity;->fragmentHome:Ljava/lang/String;

    .line 84
    sput-object p0, Lcom/app/orsozoxi/NewRadioActivity;->activity:Landroid/app/Activity;

    return-void
.end method

.method public static startProgress()V
    .locals 0

    return-void
.end method


# virtual methods
.method public changeButton()V
    .locals 2

    .line 212
    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const v1, 0x7f120376

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/NewRadioActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    .line 213
    invoke-virtual {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->changeUI()V

    return-void
.end method

.method public changeUI()V
    .locals 2

    .line 202
    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const v1, 0x7f120376

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/NewRadioActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    .line 203
    invoke-virtual {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->changeUI()V

    return-void
.end method

.method public dismissProgress2()V
    .locals 2

    const v0, 0x7f0904e0

    .line 221
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/NewRadioActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public displayView(I)V
    .locals 3

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 95
    :cond_0
    new-instance p1, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-direct {p1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity;->fragment:Landroidx/fragment/app/Fragment;

    const p1, 0x7f120376

    .line 96
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->setFragmentTitle(Ljava/lang/String;)V

    goto :goto_0

    .line 99
    :cond_1
    new-instance p1, Lcom/app/orsozoxi/Fragments/ScheduleFragment;

    invoke-direct {p1}, Lcom/app/orsozoxi/Fragments/ScheduleFragment;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity;->fragment:Landroidx/fragment/app/Fragment;

    const p1, 0x7f12047a

    .line 100
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->setFragmentTitle(Ljava/lang/String;)V

    goto :goto_0

    .line 103
    :cond_2
    new-instance p1, Lcom/app/orsozoxi/Fragments/SuggestFragment;

    invoke-direct {p1}, Lcom/app/orsozoxi/Fragments/SuggestFragment;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity;->fragment:Landroidx/fragment/app/Fragment;

    const p1, 0x7f12047b

    .line 104
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->setFragmentTitle(Ljava/lang/String;)V

    .line 109
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity;->fragment:Landroidx/fragment/app/Fragment;

    if-eqz p1, :cond_3

    .line 110
    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 111
    iget-object v0, p0, Lcom/app/orsozoxi/NewRadioActivity;->fragment:Landroidx/fragment/app/Fragment;

    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getFragmentTitle()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f09011d

    invoke-virtual {p1, v2, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 112
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 117
    :cond_3
    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 119
    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 120
    iget-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getFragmentTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    return-void
.end method

.method public getFragmentTitle()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/app/orsozoxi/NewRadioActivity;->fragmentTitle:Ljava/lang/String;

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 34
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0033

    .line 35
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->setContentView(I)V

    .line 37
    const-string p1, "en"

    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->updateLanguage(Landroid/content/Context;Ljava/lang/String;)V

    .line 39
    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f09049b

    .line 41
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    .line 42
    const-string v0, ""

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    .line 43
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 45
    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/NewRadioActivity$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/NewRadioActivity$1;-><init>(Lcom/app/orsozoxi/NewRadioActivity;Z)V

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 72
    invoke-direct {p0}, Lcom/app/orsozoxi/NewRadioActivity;->initView()V

    .line 73
    invoke-direct {p0}, Lcom/app/orsozoxi/NewRadioActivity;->initFooter()V

    const p1, 0x7f0904e0

    .line 75
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity;->mLoadingView:Landroid/widget/RelativeLayout;

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 245
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onPause()V

    const v0, 0x7f0904e0

    .line 247
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/NewRadioActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 249
    invoke-virtual {p0}, Lcom/app/orsozoxi/NewRadioActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const v1, 0x7f120376

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/NewRadioActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    if-eqz v0, :cond_0

    .line 252
    invoke-virtual {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->stopPlayer()V

    .line 254
    :cond_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 255
    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_1
    return-void
.end method

.method public setFragmentTitle(Ljava/lang/String;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity;->fragmentTitle:Ljava/lang/String;

    return-void
.end method
