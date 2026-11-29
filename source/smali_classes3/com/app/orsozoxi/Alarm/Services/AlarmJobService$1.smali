.class Lcom/app/orsozoxi/Alarm/Services/AlarmJobService$1;
.super Ljava/lang/Object;
.source "AlarmJobService.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->getNext()Lcom/app/orsozoxi/Alarm/Alarm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/app/orsozoxi/Alarm/Alarm;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService$1;->this$0:Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/app/orsozoxi/Alarm/Alarm;Lcom/app/orsozoxi/Alarm/Alarm;)I
    .locals 2

    .line 40
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTime()Ljava/util/Calendar;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTime()Ljava/util/Calendar;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    sub-long/2addr v0, p1

    const-wide/16 p1, 0x0

    cmp-long p1, v0, p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-gez p1, :cond_1

    const/4 p1, -0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 36
    check-cast p1, Lcom/app/orsozoxi/Alarm/Alarm;

    check-cast p2, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService$1;->compare(Lcom/app/orsozoxi/Alarm/Alarm;Lcom/app/orsozoxi/Alarm/Alarm;)I

    move-result p1

    return p1
.end method
