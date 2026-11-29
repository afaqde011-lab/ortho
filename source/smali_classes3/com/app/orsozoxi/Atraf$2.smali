.class Lcom/app/orsozoxi/Atraf$2;
.super Ljava/lang/Object;
.source "Atraf.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Atraf;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Atraf;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Atraf;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 96
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 97
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 98
    iget-object v1, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    iget-object v1, v1, Lcom/app/orsozoxi/Atraf;->da:Landroid/widget/DatePicker;

    invoke-virtual {v1}, Landroid/widget/DatePicker;->getYear()I

    move-result v1

    iget-object v2, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    iget-object v2, v2, Lcom/app/orsozoxi/Atraf;->da:Landroid/widget/DatePicker;

    .line 99
    invoke-virtual {v2}, Landroid/widget/DatePicker;->getMonth()I

    move-result v2

    iget-object v3, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    iget-object v3, v3, Lcom/app/orsozoxi/Atraf;->da:Landroid/widget/DatePicker;

    .line 100
    invoke-virtual {v3}, Landroid/widget/DatePicker;->getDayOfMonth()I

    move-result v3

    iget-object v4, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    iget-object v4, v4, Lcom/app/orsozoxi/Atraf;->ti:Landroid/widget/TimePicker;

    .line 101
    invoke-virtual {v4}, Landroid/widget/TimePicker;->getCurrentHour()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    iget-object v5, v5, Lcom/app/orsozoxi/Atraf;->ti:Landroid/widget/TimePicker;

    .line 102
    invoke-virtual {v5}, Landroid/widget/TimePicker;->getCurrentMinute()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x0

    .line 98
    invoke-virtual/range {v0 .. v6}, Ljava/util/Calendar;->set(IIIIII)V

    .line 104
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result p1

    const/4 v1, 0x1

    if-gtz p1, :cond_0

    .line 106
    iget-object p1, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Atraf;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "Invalid Date/Time"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 108
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 110
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Atraf;->setAlarm(Ljava/util/Calendar;)V

    .line 111
    iget-object p1, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Atraf;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f120035

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 112
    iget-object p1, p0, Lcom/app/orsozoxi/Atraf$2;->this$0:Lcom/app/orsozoxi/Atraf;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Atraf;->finish()V

    return-void
.end method
