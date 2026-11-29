.class public Lcom/app/orsozoxi/SendEmailActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "SendEmailActivity.java"


# instance fields
.field buttonSend:Landroid/widget/Button;

.field private gestureDetector:Landroid/view/GestureDetector;

.field textMessage:Landroid/widget/EditText;

.field textSubject:Landroid/widget/EditText;

.field type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 29
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0160

    .line 30
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivity;->setContentView(I)V

    const p1, 0x7f0904be

    .line 33
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 35
    invoke-virtual {p0}, Lcom/app/orsozoxi/SendEmailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 36
    const-string v1, "email"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/SendEmailActivity;->type:Ljava/lang/String;

    .line 37
    const-string v1, "preact"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 38
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    invoke-virtual {p0}, Lcom/app/orsozoxi/SendEmailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 41
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 44
    invoke-virtual {p0}, Lcom/app/orsozoxi/SendEmailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f080091

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const p1, 0x7f0900d4

    .line 46
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivity;->findViewById(I)Landroid/view/View;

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
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/SendEmailActivity;->findViewById(I)Landroid/view/View;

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
    new-instance v1, Lcom/app/orsozoxi/SendEmailActivity$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/SendEmailActivity$1;-><init>(Lcom/app/orsozoxi/SendEmailActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900de

    .line 64
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/app/orsozoxi/SendEmailActivity;->buttonSend:Landroid/widget/Button;

    const p1, 0x7f090177

    .line 66
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/app/orsozoxi/SendEmailActivity;->textSubject:Landroid/widget/EditText;

    const p1, 0x7f090176

    .line 67
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SendEmailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/app/orsozoxi/SendEmailActivity;->textMessage:Landroid/widget/EditText;

    .line 70
    iget-object p1, p0, Lcom/app/orsozoxi/SendEmailActivity;->buttonSend:Landroid/widget/Button;

    new-instance v0, Lcom/app/orsozoxi/SendEmailActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SendEmailActivity$2;-><init>(Lcom/app/orsozoxi/SendEmailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
