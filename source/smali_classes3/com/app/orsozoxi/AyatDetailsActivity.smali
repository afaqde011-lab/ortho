.class public Lcom/app/orsozoxi/AyatDetailsActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "AyatDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final CONTEXT_MENU_ID:I

.field private content:Landroid/view/View;

.field desc:Ljava/lang/String;

.field feedburner:Landroid/widget/TextView;

.field private gestureDetector:Landroid/view/GestureDetector;

.field gui:Ljava/lang/String;

.field link:Landroid/widget/TextView;

.field link2:Ljava/lang/String;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field pubDate:Landroid/widget/TextView;

.field pubda:Ljava/lang/String;

.field tit:Ljava/lang/String;

.field title:Landroid/widget/TextView;

.field url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 29
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->tit:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->desc:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->pubda:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->gui:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->url:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->link2:Ljava/lang/String;

    const/4 v0, 0x1

    .line 41
    iput v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->CONTEXT_MENU_ID:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/AyatDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 186
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 187
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 188
    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 189
    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/AyatDetailsActivity$5;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/AyatDetailsActivity$5;-><init>(Lcom/app/orsozoxi/AyatDetailsActivity;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019d

    .line 197
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 198
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 207
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09019d

    const-string v1, "\n"

    const/4 v2, 0x0

    if-eq p1, v0, :cond_1

    const v0, 0x7f0901a6

    if-eq p1, v0, :cond_0

    return-void

    .line 218
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v2}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 219
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 220
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 210
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v2}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 212
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 213
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 49
    const-string v0, "<<------------- Before SetAdapter11-------------->>"

    const-string v1, "BEFORE"

    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c002a

    .line 50
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AyatDetailsActivity;->setContentView(I)V

    const p1, 0x7f0904be

    .line 51
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v2, 0x7f120472

    .line 52
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 54
    invoke-virtual {p0}, Lcom/app/orsozoxi/AyatDetailsActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v2, Lcom/app/orsozoxi/AyatDetailsActivity$1;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/app/orsozoxi/AyatDetailsActivity$1;-><init>(Lcom/app/orsozoxi/AyatDetailsActivity;Z)V

    invoke-virtual {p1, p0, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 70
    invoke-direct {p0}, Lcom/app/orsozoxi/AyatDetailsActivity;->initFloating()V

    .line 72
    :try_start_0
    const-string p1, "<<------------- Before SetAdapter-------------->>"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f090499

    .line 77
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->title:Landroid/widget/TextView;

    .line 79
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f09013a

    .line 80
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->pubDate:Landroid/widget/TextView;

    .line 82
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f090121

    .line 83
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->feedburner:Landroid/widget/TextView;

    const p1, 0x7f09001d

    .line 85
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->link:Landroid/widget/TextView;

    .line 87
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    invoke-virtual {p0}, Lcom/app/orsozoxi/AyatDetailsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 90
    const-string v0, "<<------------- Before SetAdapter111-------------->>"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    const-string/jumbo v0, "title"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->tit:Ljava/lang/String;

    .line 92
    const-string v0, "pubDate"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->pubda:Ljava/lang/String;

    .line 93
    const-string v0, "feedburner"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->desc:Ljava/lang/String;

    .line 95
    const-string/jumbo v0, "url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->url:Ljava/lang/String;

    .line 96
    const-string v0, "linkk"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->link2:Ljava/lang/String;

    .line 97
    const-string p1, "<<------------- Before SetAdapter1111-------------->>"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->title:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->tit:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->link:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->link2:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    invoke-virtual {p0}, Lcom/app/orsozoxi/AyatDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 103
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 105
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 106
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    const-string v0, "#FF6600"

    const/4 v2, -0x1

    const v3, 0x7f080091

    const/16 v4, -0x100

    if-eqz p1, :cond_1

    .line 109
    :try_start_1
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/app/orsozoxi/AyatDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 112
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 113
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->title:Landroid/widget/TextView;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 114
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 120
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->feedburner:Landroid/widget/TextView;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 121
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 122
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->pubDate:Landroid/widget/TextView;

    const v0, -0xffff01

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 129
    :cond_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/AyatDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 130
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 131
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->title:Landroid/widget/TextView;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 133
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    const p1, 0x7f0900d4

    .line 136
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 137
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v2, 0x7f0c00bd

    .line 138
    invoke-virtual {v0, v2}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v2, 0x0

    .line 139
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 140
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v3, 0x7f090245

    .line 141
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/AyatDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView;

    .line 142
    new-instance v4, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v6, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v4, p0, p0, v5, v6}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 144
    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 145
    new-instance v3, Lcom/app/orsozoxi/AyatDetailsActivity$2;

    invoke-direct {v3, p0, v0}, Lcom/app/orsozoxi/AyatDetailsActivity$2;-><init>(Lcom/app/orsozoxi/AyatDetailsActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->link:Landroid/widget/TextView;

    new-instance v0, Lcom/app/orsozoxi/AyatDetailsActivity$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AyatDetailsActivity$3;-><init>(Lcom/app/orsozoxi/AyatDetailsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->pubda:Ljava/lang/String;

    const/16 v0, 0x10

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 162
    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->feedburner:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->desc:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity;->feedburner:Landroid/widget/TextView;

    new-instance v0, Lcom/app/orsozoxi/AyatDetailsActivity$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AyatDetailsActivity$4;-><init>(Lcom/app/orsozoxi/AyatDetailsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 173
    const-string p1, "<<------------- Before SetAdapter1-------------->>"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    .line 177
    :catch_0
    const-string p1, "<<------------- Before SetAdapter2-------------->>"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    const-string p1, "Error"

    const-string v0, "Loading exception"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
