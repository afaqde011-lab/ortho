.class public Lcom/app/orsozoxi/Alarm/AlarmListAdapter;
.super Landroid/widget/BaseAdapter;
.source "AlarmListAdapter.java"


# static fields
.field public static final ALARM_FIELDS:[Ljava/lang/String;


# instance fields
.field private alarmActivity:Lcom/app/orsozoxi/Alarm/AlarmActivity;

.field private alarms:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Alarm/Alarm;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 33
    const-string v0, "alarm_time"

    const-string v1, "alarm_days"

    const-string v2, "alarm_active"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->ALARM_FIELDS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/app/orsozoxi/Alarm/AlarmActivity;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->alarms:Ljava/util/List;

    .line 37
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->alarmActivity:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->alarms:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->alarms:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getMathAlarms()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Alarm/Alarm;",
            ">;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->alarms:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 60
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->alarmActivity:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c005e

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 63
    :cond_0
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/app/orsozoxi/Alarm/Alarm;

    const v0, 0x7f0900f3

    .line 65
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 66
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmActive()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 67
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 68
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->alarmActivity:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090484

    .line 71
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 72
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTimeString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090483

    .line 76
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 77
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->alarmActivity:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->getRepeatDaysString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setMathAlarms(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Alarm/Alarm;",
            ">;)V"
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->alarms:Ljava/util/List;

    return-void
.end method
