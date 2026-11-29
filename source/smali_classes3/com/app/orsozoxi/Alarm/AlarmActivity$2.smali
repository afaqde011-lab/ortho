.class Lcom/app/orsozoxi/Alarm/AlarmActivity$2;
.super Ljava/lang/Object;
.source "AlarmActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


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

    .line 81
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    const/4 p1, 0x0

    .line 84
    invoke-virtual {p2, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 85
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/AlarmActivity;->alarmListAdapter:Lcom/app/orsozoxi/Alarm/AlarmListAdapter;

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Alarm/AlarmListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Alarm/Alarm;

    .line 86
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object p3, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-direct {p2, p3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 87
    iget-object p3, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    const p4, 0x7f120062

    invoke-virtual {p3, p4}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 88
    iget-object p3, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    const p4, 0x7f12010d

    invoke-virtual {p3, p4}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 89
    iget-object p3, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    const p4, 0x7f12032c

    invoke-virtual {p3, p4}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$1;

    invoke-direct {p4, p0, p1}, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$1;-><init>(Lcom/app/orsozoxi/Alarm/AlarmActivity$2;Lcom/app/orsozoxi/Alarm/Alarm;)V

    invoke-virtual {p2, p3, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 100
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/AlarmActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/AlarmActivity;

    const p3, 0x7f120080

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Alarm/AlarmActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$2;

    invoke-direct {p3, p0}, Lcom/app/orsozoxi/Alarm/AlarmActivity$2$2;-><init>(Lcom/app/orsozoxi/Alarm/AlarmActivity$2;)V

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 107
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p1, 0x1

    return p1
.end method
