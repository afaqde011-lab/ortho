.class public Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "ExpandableListAdapter.java"


# instance fields
.field private _context:Landroid/content/Context;

.field private _listDataChild:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private _listDataHeader:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private activity:Landroid/app/Activity;

.field private def:I

.field private text:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 73
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 74
    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_context:Landroid/content/Context;

    .line 75
    iput-object p3, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_listDataHeader:Ljava/util/List;

    .line 76
    iput-object p4, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_listDataChild:Ljava/util/HashMap;

    .line 77
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->closeMenu()V

    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/widget/TextView;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->text:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)I
    .locals 0

    .line 61
    iget p0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->def:I

    return p0
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;I)I
    .locals 0

    .line 61
    iput p1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->def:I

    return p1
.end method

.method private closeMenu()V
    .locals 1

    .line 589
    invoke-static {}, Lcom/app/orsozoxi/AppLeftSlider;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 590
    invoke-static {}, Lcom/app/orsozoxi/AppLeftSlider;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->openOptionsMenu()V

    :cond_0
    return-void
.end method


# virtual methods
.method public checkinternet()Z
    .locals 2

    .line 384
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    .line 386
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getChild(II)Ljava/lang/Object;
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_listDataChild:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_listDataHeader:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 83
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getChildId(II)J
    .locals 0

    int-to-long p1, p2

    return-wide p1
.end method

.method public getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 95
    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    if-nez p4, :cond_0

    .line 98
    iget-object p4, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_context:Landroid/content/Context;

    const-string p5, "layout_inflater"

    .line 99
    invoke-virtual {p4, p5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/view/LayoutInflater;

    const p5, 0x7f0c009e

    const/4 v0, 0x0

    .line 100
    invoke-virtual {p4, p5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    :cond_0
    const p5, 0x7f090227

    .line 104
    invoke-virtual {p4, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/TextView;

    .line 106
    invoke-virtual {p5, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    new-instance p3, Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {p3}, Lcom/app/orsozoxi/Others/AlertDialogManager;-><init>()V

    .line 110
    new-instance p5, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;

    invoke-direct {p5, p0, p1, p2, p3}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;-><init>(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;IILcom/app/orsozoxi/Others/AlertDialogManager;)V

    invoke-virtual {p4, p5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 2

    .line 540
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_listDataChild:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_listDataHeader:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 541
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 546
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_listDataHeader:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 551
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_listDataHeader:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getGroupId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getGroupView(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 562
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getGroup(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 p2, 0x0

    if-nez p3, :cond_0

    .line 564
    iget-object p3, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->_context:Landroid/content/Context;

    const-string p4, "layout_inflater"

    .line 565
    invoke-virtual {p3, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/LayoutInflater;

    const p4, 0x7f0c009d

    .line 567
    invoke-virtual {p3, p4, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    :cond_0
    const p4, 0x7f090226

    .line 571
    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/TextView;

    const/4 v0, 0x1

    .line 572
    invoke-virtual {p4, p2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 573
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p3
.end method

.method public getUrl(I)V
    .locals 6

    .line 394
    new-instance v0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x19

    .line 396
    iput v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->def:I

    if-eqz p1, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    return-void

    .line 501
    :pswitch_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    const-class v1, Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 502
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 510
    :pswitch_1
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    const-class v1, Lcom/app/orsozoxi/BackgroundActivationActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 512
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 522
    :pswitch_2
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 523
    const-string v0, "android.intent.action.SEND"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 524
    const-string v0, "android.intent.extra.TEXT"

    const-string/jumbo v1, "\u062d\u0645\u0644 \u062a\u0637\u0628\u064a\u0642 \u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649+\u0627\u0644\u0642\u0637\u0645\u0627\u0631\u0633 \u0639\u0644\u0649 \u0623\u062c\u0647\u0632\u0629 \u0627\u0644\u0623\u0646\u062f\u0631\u0648\u064a\u062f \u0648\u0642\u0631\u064a\u0628\u0627 \u0639\u0644\u0649 \u0623\u062c\u0647\u0632\u0629 \u0627\u0644\u0623\u064a\u0641\u0648\u0646 \u0648\u062a\u0627\u0628\u0639 \u0645\u0639\u0646\u0627 \u0627\u0644\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u0643\u064a\u0647\u0643\u064a\u0629 (\u0642\u0628\u0637\u0649 - \u0639\u0631\u0628\u0649 - \u0642\u0628\u0637\u0649 \u0645\u0639\u0631\u0628 )\u060c\u0648\u0623\u064a\u0636\u0627  \u0648\u064a\u062d\u062a\u0648\u0649 \u0639\u0644\u0649 \u0627\u0644\u0643\u062a\u0627\u0628 \u0627\u0644\u0645\u0642\u062f\u0633 \u0643\u0627\u0645\u0644\u060c \u0627\u0644\u0623\u062c\u0628\u064a\u0629\u060c \u0627\u0644\u0633\u0646\u0643\u0633\u0627\u0631\u060c \u0642\u0637\u0645\u0627\u0631\u0633 \u0623\u0633\u0628\u0648\u0639 \u0627\u0644\u0625\u0644\u0627\u0645 (\u0642\u0628\u0637\u0649 - \u0639\u0631\u0628\u0649 - \u0642\u0628\u0637\u0649 \u0645\u0639\u0631\u0628 )\u060c \u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0637\u0642\u0633\u064a\u0629 \u0648\u0623\u0642\u0648\u0627\u0644 \u0622\u0628\u0627\u0621 \u0625\u0644\u0649 \u062c\u0627\u0646\u0628 \u0623\u062e\u0628\u0627\u0631 \u0627\u0644\u0643\u0646\u064a\u0633\u0629 \u0648\u0631\u0633\u0627\u0626\u0644 \u0627\u0644\u0623\u0646\u0628\u0627 \u0631\u0627\u0641\u0627\u0626\u064a\u0644 \u0627\u0644\u064a\u0648\u0645\u064a\u0629\nhttps://play.google.com/store/apps/details?id=com.app.orsozoxi&hl=en"

    .line 525
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 530
    const-string/jumbo v0, "text/plain"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 531
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    const-string/jumbo v1, "\u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649+\u0627\u0644\u0642\u0637\u0645\u0627\u0631\u0633"

    invoke-static {p1, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 505
    :pswitch_3
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    const-class v1, Lcom/app/orsozoxi/NewsActivationActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 507
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 515
    :pswitch_4
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    const-class v1, Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 516
    const-string/jumbo v0, "url"

    const-string v1, "file:///android_asset/Agenda/2014.htm"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 517
    const-string/jumbo v0, "type"

    const-string v1, "agenda"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 518
    const-string v0, "preact"

    const-string/jumbo v1, "\u0623\u062c\u0646\u062f\u0629 \u0627\u0644\u0623\u0639\u064a\u0627\u062f"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 519
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 497
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    const-class v1, Lcom/app/orsozoxi/Atraf;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 498
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 399
    :cond_1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 401
    const-string/jumbo v0, "\u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u062e\u0637"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 403
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 404
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    const-class v3, Lcom/app/orsozoxi/Beans/FontPrefs;

    invoke-direct {v1, v2, v3}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 405
    invoke-virtual {v1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/FontPrefs;

    .line 407
    const-string v2, ""

    if-eqz v1, :cond_2

    .line 409
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/FontPrefs;->getFontSize()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 413
    :cond_2
    new-instance v1, Lcom/app/orsozoxi/Beans/FontPrefs;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/FontPrefs;-><init>()V

    const/16 v3, 0x14

    .line 414
    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/FontPrefs;->setFontSize(I)V

    .line 415
    new-instance v3, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    const-class v5, Lcom/app/orsozoxi/Beans/FontPrefs;

    invoke-direct {v3, v4, v5}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 416
    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 417
    const-string v1, "20"

    :goto_0
    const/4 v3, 0x1

    .line 419
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 420
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->text:Landroid/widget/TextView;

    .line 421
    const-string/jumbo v4, "\u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 422
    iget-object v3, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->text:Landroid/widget/TextView;

    const/16 v4, 0xa

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 423
    iget-object v3, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->text:Landroid/widget/TextView;

    const/high16 v4, -0x10000

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 424
    new-instance v3, Landroid/widget/SeekBar;

    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 425
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 426
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 428
    :cond_3
    new-instance v1, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$2;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$2;-><init>(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    invoke-virtual {v3, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 448
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 449
    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->text:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 451
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 453
    new-instance v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$3;-><init>(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    const-string v1, "Ok"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 478
    new-instance v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$4;-><init>(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    const-string v1, "Cancel"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 486
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public hasStableIds()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isChildSelectable(II)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
