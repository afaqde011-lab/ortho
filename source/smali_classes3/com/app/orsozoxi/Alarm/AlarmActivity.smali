.class public Lcom/app/orsozoxi/Alarm/AlarmActivity;
.super Lcom/app/orsozoxi/Alarm/BaseActivity;
.source "AlarmActivity.java"


# instance fields
.field alarmListAdapter:Lcom/app/orsozoxi/Alarm/AlarmListAdapter;

.field mathAlarmListView:Landroid/widget/ListView;

.field newButton:Landroid/widget/ImageButton;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public addButtonAction(Landroid/view/View;)V
    .locals 2

    .line 154
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 155
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "package:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/16 v0, 0x4d2

    .line 157
    invoke-virtual {p0, p1, v0}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 161
    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 162
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    const/16 p2, 0x4d2

    if-ne p1, p2, :cond_1

    .line 138
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 140
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 141
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 145
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string/jumbo p2, "\u064a\u062c\u0628 \u0627\u0644\u0645\u0648\u0627\u0641\u0642\u0629 \u0639\u0646 \u062a\u0641\u0639\u064a\u0644 \u0638\u0647\u0648\u0631 \u0627\u0644\u0631\u0633\u0627\u0644\u0629. \u0645\u0646 \u0641\u0636\u0644\u0643 \u0627\u0636\u063a\u0637 \u0639\u0644\u0649 \u0627\u0635\u0641 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649 \u062b\u0645 \u0642\u0645 \u0628\u0627\u0644\u0645\u0648\u0627\u0641\u0642\u0629 \u0639\u0644\u0649 \u0627\u0644\u0637\u0644\u0628"

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 206
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0900f3

    if-ne v0, v1, :cond_0

    .line 207
    check-cast p1, Landroid/widget/CheckBox;

    .line 208
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity;->alarmListAdapter:Lcom/app/orsozoxi/Alarm/AlarmListAdapter;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Alarm/Alarm;

    .line 209
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmActive(Ljava/lang/Boolean;)V

    .line 210
    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Database/Database;->update(Lcom/app/orsozoxi/Alarm/Alarm;)I

    .line 211
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->callMathAlarmScheduleService()V

    .line 212
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 213
    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getTimeUntilNextAlarmMessage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 54
    invoke-super {p0, p1}, Lcom/app/orsozoxi/Alarm/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c005d

    .line 56
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->setContentView(I)V

    const p1, 0x7f0904be

    .line 58
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 59
    const-string/jumbo v0, "\u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0627\u0644\u064a\u0648\u0645\u064a\u0629"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0900d4

    .line 61
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 62
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 63
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 64
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 65
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 66
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 67
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 69
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 70
    new-instance v1, Lcom/app/orsozoxi/Alarm/AlarmActivity$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/Alarm/AlarmActivity$1;-><init>(Lcom/app/orsozoxi/Alarm/AlarmActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x102000a

    .line 79
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity;->mathAlarmListView:Landroid/widget/ListView;

    const/4 v0, 0x1

    .line 80
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setLongClickable(Z)V

    .line 81
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity;->mathAlarmListView:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;-><init>(Lcom/app/orsozoxi/Alarm/AlarmActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 113
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->callMathAlarmScheduleService()V

    .line 115
    new-instance p1, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;

    invoke-direct {p1, p0}, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;-><init>(Lcom/app/orsozoxi/Alarm/AlarmActivity;)V

    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity;->alarmListAdapter:Lcom/app/orsozoxi/Alarm/AlarmListAdapter;

    .line 116
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity;->mathAlarmListView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 117
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity;->mathAlarmListView:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/Alarm/AlarmActivity$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/AlarmActivity$3;-><init>(Lcom/app/orsozoxi/Alarm/AlarmActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 176
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->deactivate()V

    .line 177
    invoke-super {p0}, Lcom/app/orsozoxi/Alarm/BaseActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 182
    invoke-super {p0}, Lcom/app/orsozoxi/Alarm/BaseActivity;->onResume()V

    .line 183
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->updateAlarmList()V

    return-void
.end method

.method public updateAlarmList()V
    .locals 2

    .line 187
    invoke-static {p0}, Lcom/app/orsozoxi/Alarm/Database/Database;->init(Landroid/content/Context;)V

    .line 188
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->getAll()Ljava/util/List;

    move-result-object v0

    .line 189
    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity;->alarmListAdapter:Lcom/app/orsozoxi/Alarm/AlarmListAdapter;

    invoke-virtual {v1, v0}, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->setMathAlarms(Ljava/util/List;)V

    .line 191
    new-instance v1, Lcom/app/orsozoxi/Alarm/AlarmActivity$4;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/Alarm/AlarmActivity$4;-><init>(Lcom/app/orsozoxi/Alarm/AlarmActivity;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
