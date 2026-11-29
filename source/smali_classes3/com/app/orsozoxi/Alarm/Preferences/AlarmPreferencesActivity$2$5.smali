.class Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;
.super Ljava/lang/Object;
.source "AlarmPreferencesActivity.java"

# interfaces
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

.field final synthetic val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 291
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimeSet(Landroid/widget/TimePicker;II)V
    .locals 1

    .line 295
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/16 v0, 0xb

    .line 296
    invoke-virtual {p1, v0, p2}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xc

    .line 297
    invoke-virtual {p1, p2, p3}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xd

    const/4 p3, 0x0

    .line 298
    invoke-virtual {p1, p2, p3}, Ljava/util/Calendar;->set(II)V

    .line 299
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTime(Ljava/util/Calendar;)V

    .line 300
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p2

    iget-object p3, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p3, p3, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {p1, p2, p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->setMathAlarm(Lcom/app/orsozoxi/Alarm/Alarm;Landroid/content/Context;)V

    .line 301
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->notifyDataSetChanged()V

    return-void
.end method
