.class public Lcom/app/orsozoxi/SendEmailActivityOptions;
.super Lcom/app/orsozoxi/BaseActivity;
.source "SendEmailActivityOptions.java"


# instance fields
.field buttonSend:Landroid/widget/Button;

.field private gestureDetector:Landroid/view/GestureDetector;

.field textMessage:Landroid/widget/EditText;

.field textSubject:Landroid/widget/EditText;

.field textTo:Landroid/widget/EditText;

.field type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 31
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0161

    .line 32
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivityOptions;->setContentView(I)V

    const p1, 0x7f0904be

    .line 35
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivityOptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 36
    invoke-virtual {p0}, Lcom/app/orsozoxi/SendEmailActivityOptions;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 37
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 40
    invoke-virtual {p0}, Lcom/app/orsozoxi/SendEmailActivityOptions;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x7f080091

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 41
    invoke-virtual {p0}, Lcom/app/orsozoxi/SendEmailActivityOptions;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 42
    const-string v1, "email"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 43
    const-string v1, "report@orsozoxi.net"

    iput-object v1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions;->type:Ljava/lang/String;

    .line 44
    const-string v1, "preact"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 45
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0900d4

    .line 46
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivityOptions;->findViewById(I)Landroid/view/View;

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

    const v1, 0x7f090245

    .line 51
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/SendEmailActivityOptions;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 52
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 54
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 55
    new-instance v1, Lcom/app/orsozoxi/SendEmailActivityOptions$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/SendEmailActivityOptions$1;-><init>(Lcom/app/orsozoxi/SendEmailActivityOptions;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090398

    .line 63
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivityOptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    .line 65
    new-instance v0, Lcom/app/orsozoxi/SendEmailActivityOptions$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SendEmailActivityOptions$2;-><init>(Lcom/app/orsozoxi/SendEmailActivityOptions;)V

    invoke-virtual {p1, v0}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    const p1, 0x7f0900de

    .line 92
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivityOptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions;->buttonSend:Landroid/widget/Button;

    const p1, 0x7f090177

    .line 94
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivityOptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions;->textSubject:Landroid/widget/EditText;

    const p1, 0x7f090176

    .line 95
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivityOptions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions;->textMessage:Landroid/widget/EditText;

    .line 98
    iget-object p1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions;->buttonSend:Landroid/widget/Button;

    new-instance v0, Lcom/app/orsozoxi/SendEmailActivityOptions$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SendEmailActivityOptions$3;-><init>(Lcom/app/orsozoxi/SendEmailActivityOptions;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
