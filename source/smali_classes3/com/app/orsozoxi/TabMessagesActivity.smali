.class public Lcom/app/orsozoxi/TabMessagesActivity;
.super Landroid/app/TabActivity;
.source "TabMessagesActivity.java"


# instance fields
.field private tabHost:Landroid/widget/TabHost;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/app/TabActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/TabMessagesActivity;)Landroid/widget/TabHost;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    return-object p0
.end method

.method private static createTabView(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 126
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const v0, 0x7f0c016a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    const v0, 0x7f0903f6

    .line 127
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 128
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 28
    invoke-super {p0, p1}, Landroid/app/TabActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0059

    .line 29
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TabMessagesActivity;->setContentView(I)V

    .line 31
    invoke-virtual {p0}, Lcom/app/orsozoxi/TabMessagesActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0904be

    .line 33
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TabMessagesActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120393

    .line 34
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 35
    invoke-virtual {p0}, Lcom/app/orsozoxi/TabMessagesActivity;->getTabHost()Landroid/widget/TabHost;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    const p1, 0x7f0900d4

    .line 39
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TabMessagesActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 40
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 41
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 42
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 43
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v2, 0x7f090245

    .line 44
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/TabMessagesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ExpandableListView;

    .line 45
    new-instance v3, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v3, p0, p0, v4, v5}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 47
    invoke-virtual {v2, v3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 48
    new-instance v2, Lcom/app/orsozoxi/TabMessagesActivity$1;

    invoke-direct {v2, p0, v0}, Lcom/app/orsozoxi/TabMessagesActivity$1;-><init>(Lcom/app/orsozoxi/TabMessagesActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    iget-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    const v0, 0x7f12005b

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TabMessagesActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object p1

    .line 63
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TabMessagesActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    .line 64
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/app/orsozoxi/Messages;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 65
    const-string/jumbo v2, "type"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 66
    invoke-virtual {p1, v0}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/content/Intent;)Landroid/widget/TabHost$TabSpec;

    .line 69
    iget-object v0, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    const v3, 0x7f120336

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/TabMessagesActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v0

    .line 72
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/TabMessagesActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    .line 73
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/app/orsozoxi/Messages;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v4, 0x1

    .line 74
    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 75
    invoke-virtual {v0, v3}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/content/Intent;)Landroid/widget/TabHost$TabSpec;

    .line 78
    iget-object v3, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    const v4, 0x7f1200a6

    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/TabMessagesActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v3

    .line 81
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/TabMessagesActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    .line 82
    new-instance v4, Landroid/content/Intent;

    const-class v5, Lcom/app/orsozoxi/Messages;

    invoke-direct {v4, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v5, 0x2

    .line 83
    invoke-virtual {v4, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 84
    invoke-virtual {v3, v4}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/content/Intent;)Landroid/widget/TabHost$TabSpec;

    .line 88
    iget-object v2, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v2, v3}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 89
    iget-object v2, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v2, v0}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 90
    iget-object v0, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v0, p1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 92
    iget-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {p1, v5}, Landroid/widget/TabHost;->setCurrentTab(I)V

    .line 94
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {p1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TabWidget;->getChildCount()I

    move-result p1

    if-ge v1, p1, :cond_0

    .line 95
    iget-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {p1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0800b8

    .line 96
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 97
    iget-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {p1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TabWidget;->getChildTabViewAt(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x1020016

    .line 98
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 99
    invoke-virtual {p0}, Lcom/app/orsozoxi/TabMessagesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0604e7

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 102
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {p1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/widget/TabWidget;->setCurrentTab(I)V

    .line 103
    iget-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {p1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0800bb

    .line 104
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 107
    iget-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity;->tabHost:Landroid/widget/TabHost;

    new-instance v0, Lcom/app/orsozoxi/TabMessagesActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/TabMessagesActivity$2;-><init>(Lcom/app/orsozoxi/TabMessagesActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    return-void
.end method
