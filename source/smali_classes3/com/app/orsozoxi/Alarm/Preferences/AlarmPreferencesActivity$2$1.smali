.class Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;
.super Ljava/lang/Object;
.source "AlarmPreferencesActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$alarmPreference:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

.field final synthetic val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;Landroid/widget/EditText;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->val$alarmPreference:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    iput-object p3, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->val$input:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 151
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->val$alarmPreference:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->val$input:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->setValue(Ljava/lang/Object;)V

    .line 153
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->val$alarmPreference:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getKey()Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    move-result-object p1

    sget-object p2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_NAME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    if-ne p1, p2, :cond_0

    .line 154
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->val$alarmPreference:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmName(Ljava/lang/String;)V

    .line 157
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p2

    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object v0, v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {p1, p2, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->setMathAlarm(Lcom/app/orsozoxi/Alarm/Alarm;Landroid/content/Context;)V

    .line 158
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->notifyDataSetChanged()V

    return-void
.end method
