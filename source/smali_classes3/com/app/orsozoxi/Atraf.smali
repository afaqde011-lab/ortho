.class public Lcom/app/orsozoxi/Atraf;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Atraf.java"


# instance fields
.field alarmManager:Landroid/app/AlarmManager;

.field alarmintent:Landroid/content/Intent;

.field b00:Landroid/widget/RadioButton;

.field b2:Landroid/widget/RadioButton;

.field da:Landroid/widget/DatePicker;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private operation1:Landroid/app/PendingIntent;

.field private rad:Landroid/widget/RadioGroup;

.field savee:Landroid/widget/Button;

.field ti:Landroid/widget/TimePicker;

.field type:Ljava/lang/String;

.field update:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 32
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/Atraf;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public cancelalarm()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/app/orsozoxi/Atraf;->alarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/app/orsozoxi/Atraf;->operation1:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 45
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001f

    .line 46
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->setContentView(I)V

    const p1, 0x7f0904be

    .line 47
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120394

    .line 48
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f090396

    .line 49
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->b2:Landroid/widget/RadioButton;

    const p1, 0x7f090397

    .line 50
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->b00:Landroid/widget/RadioButton;

    .line 51
    invoke-virtual {p0}, Lcom/app/orsozoxi/Atraf;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 52
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const p1, 0x7f0900d4

    .line 54
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 55
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 56
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 57
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 58
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 59
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 60
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 62
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 63
    new-instance v1, Lcom/app/orsozoxi/Atraf$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/Atraf$1;-><init>(Lcom/app/orsozoxi/Atraf;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090132

    .line 72
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/DatePicker;

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->da:Landroid/widget/DatePicker;

    const p1, 0x7f090491

    .line 73
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TimePicker;

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->ti:Landroid/widget/TimePicker;

    const p1, 0x7f0903c8

    .line 74
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->savee:Landroid/widget/Button;

    const p1, 0x7f0904d6

    .line 75
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->update:Landroid/widget/Button;

    const p1, 0x7f090394

    .line 77
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Atraf;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->rad:Landroid/widget/RadioGroup;

    .line 78
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Atraf;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/Beans/AlarmReceiver_afr;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->alarmintent:Landroid/content/Intent;

    .line 79
    invoke-virtual {p0}, Lcom/app/orsozoxi/Atraf;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "alarm"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->alarmManager:Landroid/app/AlarmManager;

    .line 80
    invoke-virtual {p0}, Lcom/app/orsozoxi/Atraf;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/Atraf;->alarmintent:Landroid/content/Intent;

    const v1, 0xc000002

    const/16 v2, 0x9

    invoke-static {p1, v2, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Atraf;->operation1:Landroid/app/PendingIntent;

    .line 82
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 83
    iget-object v0, p0, Lcom/app/orsozoxi/Atraf;->da:Landroid/widget/DatePicker;

    const/4 v1, 0x1

    .line 84
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x2

    .line 85
    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x5

    .line 86
    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x0

    .line 83
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/DatePicker;->init(IIILandroid/widget/DatePicker$OnDateChangedListener;)V

    .line 89
    iget-object v0, p0, Lcom/app/orsozoxi/Atraf;->ti:Landroid/widget/TimePicker;

    const/16 v1, 0xb

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TimePicker;->setCurrentHour(Ljava/lang/Integer;)V

    .line 90
    iget-object v0, p0, Lcom/app/orsozoxi/Atraf;->ti:Landroid/widget/TimePicker;

    const/16 v1, 0xc

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TimePicker;->setCurrentMinute(Ljava/lang/Integer;)V

    .line 91
    iget-object p1, p0, Lcom/app/orsozoxi/Atraf;->savee:Landroid/widget/Button;

    new-instance v0, Lcom/app/orsozoxi/Atraf$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Atraf$2;-><init>(Lcom/app/orsozoxi/Atraf;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iget-object p1, p0, Lcom/app/orsozoxi/Atraf;->update:Landroid/widget/Button;

    new-instance v0, Lcom/app/orsozoxi/Atraf$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Atraf$3;-><init>(Lcom/app/orsozoxi/Atraf;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setAlarm(Ljava/util/Calendar;)V
    .locals 4

    .line 129
    iget-object v0, p0, Lcom/app/orsozoxi/Atraf;->alarmManager:Landroid/app/AlarmManager;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    iget-object p1, p0, Lcom/app/orsozoxi/Atraf;->operation1:Landroid/app/PendingIntent;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2, p1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    return-void
.end method
