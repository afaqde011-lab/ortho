.class public Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;
.super Landroid/app/Activity;
.source "AlarmPreferencesActivity.java"


# instance fields
.field private alarm:Lcom/app/orsozoxi/Alarm/Alarm;

.field private alarmToneTimer:Landroid/os/CountDownTimer;

.field cancelButton:Landroid/widget/TextView;

.field deleteButton:Landroid/widget/ImageButton;

.field private listAdapter:Landroid/widget/ListAdapter;

.field private listView:Landroid/widget/ListView;

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field okButton:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/os/CountDownTimer;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->alarmToneTimer:Landroid/os/CountDownTimer;

    return-object p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;Landroid/os/CountDownTimer;)Landroid/os/CountDownTimer;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->alarmToneTimer:Landroid/os/CountDownTimer;

    return-object p1
.end method


# virtual methods
.method protected callMathAlarmScheduleService()V
    .locals 2

    .line 355
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/app/orsozoxi/Alarm/Services/AlarmServiceBroadcastReciever;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x0

    .line 356
    invoke-virtual {p0, v0, v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public deleteButtonAction(Landroid/view/View;)V
    .locals 2

    .line 326
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f120062

    .line 327
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v0, 0x7f12010d

    .line 328
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v0, 0x7f12032c

    .line 329
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$3;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v0, 0x7f120080

    .line 344
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$4;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$4;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 351
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public getListAdapter()Landroid/widget/ListAdapter;
    .locals 1

    .line 392
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->listAdapter:Landroid/widget/ListAdapter;

    return-object v0
.end method

.method public getListView()Landroid/widget/ListView;
    .locals 1

    .line 402
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->listView:Landroid/widget/ListView;

    if-nez v0, :cond_0

    const v0, 0x102000a

    .line 403
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->listView:Landroid/widget/ListView;

    .line 404
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->listView:Landroid/widget/ListView;

    return-object v0
.end method

.method public getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;
    .locals 1

    .line 384
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 67
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c005f

    .line 71
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->setContentView(I)V

    const p1, 0x7f0904be

    .line 73
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 74
    const-string/jumbo v0, "\u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0627\u0644\u064a\u0648\u0645\u064a\u0629"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0900d4

    .line 76
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 77
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 78
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 79
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 80
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 81
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 82
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 84
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 85
    new-instance v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$1;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 96
    const-string v0, "alarm"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 97
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->setMathAlarm(Lcom/app/orsozoxi/Alarm/Alarm;)V

    goto :goto_0

    .line 99
    :cond_0
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-direct {v0}, Lcom/app/orsozoxi/Alarm/Alarm;-><init>()V

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->setMathAlarm(Lcom/app/orsozoxi/Alarm/Alarm;)V

    :goto_0
    if-eqz p1, :cond_1

    .line 101
    const-string v0, "adapter"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 102
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_1

    .line 104
    :cond_1
    new-instance p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;-><init>(Landroid/content/Context;Lcom/app/orsozoxi/Alarm/Alarm;)V

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    .line 107
    :goto_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getListView()Landroid/widget/ListView;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 369
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 371
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 372
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 380
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public saveButtonAction(Landroid/view/View;)V
    .locals 1

    .line 314
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Database/Database;->init(Landroid/content/Context;)V

    .line 315
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getId()I

    move-result p1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    .line 316
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Database/Database;->create(Lcom/app/orsozoxi/Alarm/Alarm;)J

    goto :goto_0

    .line 318
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Database/Database;->update(Lcom/app/orsozoxi/Alarm/Alarm;)I

    .line 320
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->callMathAlarmScheduleService()V

    .line 321
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getTimeUntilNextAlarmMessage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 322
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->finish()V

    return-void
.end method

.method public setListAdapter(Landroid/widget/ListAdapter;)V
    .locals 1

    .line 396
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->listAdapter:Landroid/widget/ListAdapter;

    .line 397
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setListView(Landroid/widget/ListView;)V
    .locals 0

    .line 408
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->listView:Landroid/widget/ListView;

    return-void
.end method

.method public setMathAlarm(Lcom/app/orsozoxi/Alarm/Alarm;)V
    .locals 0

    .line 388
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    return-void
.end method
