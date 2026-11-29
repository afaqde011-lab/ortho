.class Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$4;
.super Ljava/lang/Object;
.source "AlarmPreferencesActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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

    .line 280
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$4;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$4;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    .line 283
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$4;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$4;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object v0, v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$4;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object v1, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {p1, v0, v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->setMathAlarm(Lcom/app/orsozoxi/Alarm/Alarm;Landroid/content/Context;)V

    .line 284
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$4;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->notifyDataSetChanged()V

    return-void
.end method
