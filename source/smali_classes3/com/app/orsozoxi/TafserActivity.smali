.class public Lcom/app/orsozoxi/TafserActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "TafserActivity.java"


# instance fields
.field private ctx:Landroid/content/Context;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private text:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 24
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/TafserActivity;->text:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/app/orsozoxi/TafserActivity;->title:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/TafserActivity;)Ljava/lang/String;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/app/orsozoxi/TafserActivity;->title:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/TafserActivity;)Ljava/lang/String;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/app/orsozoxi/TafserActivity;->text:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 34
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c005a

    .line 35
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TafserActivity;->setContentView(I)V

    const p1, 0x7f0904be

    .line 37
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TafserActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 38
    invoke-virtual {p0}, Lcom/app/orsozoxi/TafserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const v1, 0x7f0904c7

    .line 39
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/TafserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 40
    const-string/jumbo v2, "title"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/app/orsozoxi/TafserActivity;->title:Ljava/lang/String;

    .line 41
    new-instance v3, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v3}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 42
    const-string/jumbo v4, "tafser"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/app/orsozoxi/TafserActivity;->text:Ljava/lang/String;

    .line 43
    invoke-virtual {v3, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 44
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    invoke-virtual {p0}, Lcom/app/orsozoxi/TafserActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 49
    new-instance p1, Lcom/app/orsozoxi/TafserActivity$1;

    invoke-direct {p1, p0}, Lcom/app/orsozoxi/TafserActivity$1;-><init>(Lcom/app/orsozoxi/TafserActivity;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 58
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v0, 0x7f080091

    if-eqz p1, :cond_1

    .line 61
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/app/orsozoxi/TafserActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    goto :goto_0

    :cond_0
    const/high16 p1, -0x1000000

    .line 66
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 69
    :cond_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/TafserActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 72
    :goto_0
    iput-object p0, p0, Lcom/app/orsozoxi/TafserActivity;->ctx:Landroid/content/Context;

    const p1, 0x7f0900d4

    .line 73
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TafserActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 74
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 75
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 76
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 77
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 78
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/TafserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 79
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 81
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 82
    new-instance v1, Lcom/app/orsozoxi/TafserActivity$2;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/TafserActivity$2;-><init>(Lcom/app/orsozoxi/TafserActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
