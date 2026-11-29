.class Lcom/app/orsozoxi/Alarm/AlarmActivity$4;
.super Ljava/lang/Object;
.source "AlarmActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/AlarmActivity;->updateAlarmList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

.field final synthetic val$alarms:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/AlarmActivity;Ljava/util/List;)V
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

    .line 191
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$4;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$4;->val$alarms:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 194
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$4;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/Alarm/AlarmActivity;->alarmListAdapter:Lcom/app/orsozoxi/Alarm/AlarmListAdapter;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->notifyDataSetChanged()V

    .line 195
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$4;->val$alarms:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const v1, 0x1020004

    if-lez v0, :cond_0

    .line 196
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$4;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$4;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
