.class public Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_kholagy_baker_menu.java"


# instance fields
.field private mTodayCalendar:Ljava/util/Calendar;

.field private mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method

.method private dayOfWeek(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 105
    const-string p1, "Sun"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 109
    const-string p1, "Mon"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 113
    const-string p1, "Tue"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 117
    const-string p1, "Wed"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 121
    const-string p1, "Thu"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 125
    const-string p1, "Fri"

    return-object p1

    .line 129
    :cond_5
    const-string p1, "Sat"

    return-object p1
.end method

.method private dayOfWeekArabic(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 134
    const-string v0, "Sun"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p1, 0x7f12044f

    .line 135
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 136
    :cond_0
    const-string v0, "Mon"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p1, 0x7f1202a0

    .line 137
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 138
    :cond_1
    const-string v0, "Tue"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const p1, 0x7f1204b4

    .line 139
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 140
    :cond_2
    const-string v0, "Wed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const p1, 0x7f1204c3

    .line 141
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 142
    :cond_3
    const-string v0, "Thu"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const p1, 0x7f12048c

    .line 143
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 144
    :cond_4
    const-string v0, "Fri"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const p1, 0x7f1201c3

    .line 145
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const p1, 0x7f12039a

    .line 147
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getCalendarForCurrentDay(Z)V
    .locals 4

    .line 156
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    .line 157
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 158
    new-instance v2, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v2}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    if-eqz p1, :cond_0

    .line 160
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    const/16 v3, 0x11

    if-lt p1, v3, :cond_0

    .line 162
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 163
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 164
    new-instance v0, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v0}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v1, 0x6

    .line 167
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 166
    invoke-virtual {p1, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 170
    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 169
    invoke-virtual {v0, v1, v2}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 172
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->mTodayCalendar:Ljava/util/Calendar;

    .line 173
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    return-void

    .line 177
    :cond_0
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->mTodayCalendar:Ljava/util/Calendar;

    .line 178
    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 23
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0c0020

    .line 26
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->setContentView(I)V

    const p1, 0x7f0904be

    .line 28
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120052

    .line 29
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f0900d4

    .line 31
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 32
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 33
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 34
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 35
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 36
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 37
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 39
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 40
    new-instance v1, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$1;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x1

    .line 49
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->getCalendarForCurrentDay(Z)V

    const p1, 0x7f0900da

    .line 52
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 54
    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$2;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900cc

    .line 65
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$3;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900b1

    .line 76
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$4;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900b0

    .line 88
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu$5;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 191
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStart()V

    return-void
.end method
