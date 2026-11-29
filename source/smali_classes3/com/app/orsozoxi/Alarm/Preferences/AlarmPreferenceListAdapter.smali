.class public Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;
.super Landroid/widget/BaseAdapter;
.source "AlarmPreferenceListAdapter.java"


# instance fields
.field private alarm:Lcom/app/orsozoxi/Alarm/Alarm;

.field private final alarmDifficulties:[Ljava/lang/String;

.field private alarmTonePaths:[Ljava/lang/String;

.field private alarmTones:[Ljava/lang/String;

.field private context:Landroid/content/Context;

.field private preferences:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;",
            ">;"
        }
    .end annotation
.end field

.field private final repeatDays:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/app/orsozoxi/Alarm/Alarm;)V
    .locals 8

    .line 34
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    const/4 v0, 0x7

    .line 28
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->repeatDays:[Ljava/lang/String;

    const/4 v1, 0x3

    .line 29
    new-array v2, v1, [Ljava/lang/String;

    iput-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmDifficulties:[Ljava/lang/String;

    .line 35
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->setContext(Landroid/content/Context;)V

    const v3, 0x7f12044f

    .line 37
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v0, v4

    const v3, 0x7f1202a0

    .line 38
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v0, v5

    const v3, 0x7f1204b4

    .line 39
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v0, v6

    const v3, 0x7f1204c3

    .line 40
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const v1, 0x7f12048c

    .line 41
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x4

    aput-object v1, v0, v3

    const v1, 0x7f1201c3

    .line 42
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x5

    aput-object v1, v0, v7

    const v1, 0x7f12039a

    .line 43
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x6

    aput-object v1, v0, v7

    const v0, 0x7f120178

    .line 45
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v4

    const v0, 0x7f120315

    .line 46
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v5

    const v0, 0x7f1201db

    .line 47
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v6

    .line 53
    new-instance v0, Landroid/media/RingtoneManager;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/media/RingtoneManager;-><init>(Landroid/content/Context;)V

    .line 55
    invoke-virtual {v0, v3}, Landroid/media/RingtoneManager;->setType(I)V

    .line 57
    invoke-virtual {v0}, Landroid/media/RingtoneManager;->getCursor()Landroid/database/Cursor;

    move-result-object v1

    .line 59
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    add-int/2addr v2, v5

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmTones:[Ljava/lang/String;

    const v3, 0x7f120422

    .line 60
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    .line 61
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    add-int/2addr v2, v5

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmTonePaths:[Ljava/lang/String;

    .line 62
    const-string v3, ""

    aput-object v3, v2, v4

    .line 64
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 66
    :cond_0
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmTones:[Ljava/lang/String;

    invoke-interface {v1}, Landroid/database/Cursor;->getPosition()I

    move-result v3

    add-int/2addr v3, v5

    invoke-interface {v1}, Landroid/database/Cursor;->getPosition()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/media/RingtoneManager;->getRingtone(I)Landroid/media/Ringtone;

    move-result-object v4

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/media/Ringtone;->getTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 67
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmTonePaths:[Ljava/lang/String;

    invoke-interface {v1}, Landroid/database/Cursor;->getPosition()I

    move-result v3

    add-int/2addr v3, v5

    invoke-interface {v1}, Landroid/database/Cursor;->getPosition()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/media/RingtoneManager;->getRingtoneUri(I)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 68
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 71
    :cond_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 77
    invoke-virtual {p0, p2, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->setMathAlarm(Lcom/app/orsozoxi/Alarm/Alarm;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public getAlarmDifficulties()[Ljava/lang/String;
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmDifficulties:[Ljava/lang/String;

    return-object v0
.end method

.method public getAlarmTonePaths()[Ljava/lang/String;
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmTonePaths:[Ljava/lang/String;

    return-object v0
.end method

.method public getAlarmTones()[Ljava/lang/String;
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmTones:[Ljava/lang/String;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getCount()I
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;
    .locals 4

    .line 130
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    .line 131
    sget-object v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getKey()Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    move-result-object v3

    invoke-virtual {v3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 151
    :pswitch_0
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setDays([Lcom/app/orsozoxi/Alarm/Alarm$Day;)V

    goto :goto_0

    .line 148
    :pswitch_1
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setVibrate(Ljava/lang/Boolean;)V

    goto :goto_0

    .line 145
    :pswitch_2
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTonePath(Ljava/lang/String;)V

    goto :goto_0

    .line 142
    :pswitch_3
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->valueOf(Ljava/lang/String;)Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setDifficulty(Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;)V

    goto :goto_0

    .line 139
    :pswitch_4
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTime(Ljava/lang/String;)V

    goto :goto_0

    .line 136
    :pswitch_5
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmName(Ljava/lang/String;)V

    goto :goto_0

    .line 133
    :pswitch_6
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmActive(Ljava/lang/Boolean;)V

    goto :goto_0

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getRepeatDays()[Ljava/lang/String;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->repeatDays:[Ljava/lang/String;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 97
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    .line 98
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    .line 99
    sget-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Type:[I

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getType()Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    const v3, 0x1020014

    if-eq v0, v1, :cond_1

    if-nez p2, :cond_0

    const p2, 0x1090004

    .line 115
    invoke-virtual {p3, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 117
    :cond_0
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const/high16 v0, 0x41900000    # 18.0f

    .line 118
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 119
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p3, 0x1020015

    .line 121
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 122
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getSummary()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2

    :cond_1
    if-nez p2, :cond_2

    const p2, 0x1090005

    .line 102
    invoke-virtual {p3, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 104
    :cond_2
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/CheckedTextView;

    .line 105
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/CheckedTextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    return-object p2
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->context:Landroid/content/Context;

    return-void
.end method

.method public setMathAlarm(Lcom/app/orsozoxi/Alarm/Alarm;Landroid/content/Context;)V
    .locals 10

    .line 160
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    .line 161
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 162
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    new-instance v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    sget-object v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_ACTIVE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const v3, 0x7f120027

    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmActive()Ljava/lang/Boolean;

    move-result-object v6

    sget-object v7, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->BOOLEAN:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Alarm Clock"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v1, 0x7f1201fb

    if-eqz v0, :cond_0

    .line 166
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    new-instance v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    sget-object v3, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_NAME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmName()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->STRING:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 169
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    new-instance v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    sget-object v3, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_NAME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmName()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->STRING:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    new-instance v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    sget-object v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const v3, 0x7f1203b7

    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTimeString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTime()Ljava/util/Calendar;

    move-result-object v6

    sget-object v7, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    new-instance v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    sget-object v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_REPEAT:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const v3, 0x7f120389

    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Alarm;->getRepeatDaysString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->repeatDays:[Ljava/lang/String;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v6

    sget-object v7, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->MULTIPLE_LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-direct/range {v1 .. v7}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 175
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object v0

    .line 177
    instance-of v1, v0, Landroid/media/Ringtone;

    const v2, 0x7f12038b

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 178
    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    new-instance v3, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    sget-object v4, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_TONE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {p2, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/Ringtone;->getTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmTones:[Ljava/lang/String;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-direct/range {v3 .. v9}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 180
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    new-instance v3, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    sget-object v4, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_TONE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {p2, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->getAlarmTones()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v6, v1, v2

    iget-object v7, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->alarmTones:[Ljava/lang/String;

    const/4 v8, 0x0

    sget-object v9, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-direct/range {v3 .. v9}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    :goto_1
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->preferences:Ljava/util/List;

    new-instance v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    sget-object v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_VIBRATE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const v3, 0x7f1204c1

    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getVibrate()Ljava/lang/Boolean;

    move-result-object v6

    sget-object v7, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->BOOLEAN:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
