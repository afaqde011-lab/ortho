.class Lcom/app/orsozoxi/Alarm/AlarmActivity$2$1;
.super Ljava/lang/Object;
.source "AlarmActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/Alarm/AlarmActivity$2;

.field final synthetic val$alarm:Lcom/app/orsozoxi/Alarm/Alarm;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/AlarmActivity$2;Lcom/app/orsozoxi/Alarm/Alarm;)V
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

    .line 89
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$1;->this$1:Lcom/app/orsozoxi/Alarm/AlarmActivity$2;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$1;->val$alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 93
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$1;->this$1:Lcom/app/orsozoxi/Alarm/AlarmActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Database/Database;->init(Landroid/content/Context;)V

    .line 94
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$1;->val$alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Database/Database;->deleteEntry(Lcom/app/orsozoxi/Alarm/Alarm;)I

    .line 95
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$1;->this$1:Lcom/app/orsozoxi/Alarm/AlarmActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->callMathAlarmScheduleService()V

    .line 97
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$1;->this$1:Lcom/app/orsozoxi/Alarm/AlarmActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->updateAlarmList()V

    return-void
.end method
