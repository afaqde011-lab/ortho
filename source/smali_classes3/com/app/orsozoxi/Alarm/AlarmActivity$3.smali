.class Lcom/app/orsozoxi/Alarm/AlarmActivity$3;
.super Ljava/lang/Object;
.source "AlarmActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/AlarmActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/AlarmActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$3;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const/4 p1, 0x1

    .line 121
    invoke-virtual {p2, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 122
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$3;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/AlarmActivity;->alarmListAdapter:Lcom/app/orsozoxi/Alarm/AlarmListAdapter;

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Alarm/Alarm;

    .line 123
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$3;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    const-class p4, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 124
    const-string p3, "alarm"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 125
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$3;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
