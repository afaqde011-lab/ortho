.class public Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;
.super Landroidx/core/app/JobIntentService;
.source "AlarmJobService.java"


# static fields
.field static final JOB_ID:I = 0x3ec


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Landroidx/core/app/JobIntentService;-><init>()V

    return-void
.end method

.method static enqueueWork(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 83
    const-class v0, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;

    const/16 v1, 0x3ec

    invoke-static {p0, v0, v1, p1}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->enqueueWork(Landroid/content/Context;Ljava/lang/Class;ILandroid/content/Intent;)V

    return-void
.end method

.method private getNext()Lcom/app/orsozoxi/Alarm/Alarm;
    .locals 4

    .line 36
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService$1;-><init>(Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;)V

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 50
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/app/orsozoxi/Alarm/Database/Database;->init(Landroid/content/Context;)V

    .line 51
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->getAll()Ljava/util/List;

    move-result-object v1

    .line 53
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Alarm/Alarm;

    .line 54
    invoke-virtual {v2}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmActive()Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 55
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 57
    :cond_1
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 58
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Alarm/Alarm;

    return-object v0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public onCreate()V
    .locals 0

    .line 93
    invoke-super {p0}, Landroidx/core/app/JobIntentService;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 70
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->deactivate()V

    .line 71
    invoke-super {p0}, Landroidx/core/app/JobIntentService;->onDestroy()V

    return-void
.end method

.method protected onHandleWork(Landroid/content/Intent;)V
    .locals 4

    .line 100
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->getNext()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 102
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->schedule(Landroid/content/Context;)V

    .line 103
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->getTimeUntilNextAlarmMessage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 106
    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/Alarm/Alert/AlarmAlertBroadcastReciever;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 107
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-direct {v0}, Lcom/app/orsozoxi/Alarm/Alarm;-><init>()V

    const-string v1, "alarm"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 112
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x0

    const/high16 v3, 0x14000000

    invoke-static {v0, v2, p1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 118
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 120
    invoke-virtual {v0, p1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 88
    invoke-super {p0, p1, p2, p3}, Landroidx/core/app/JobIntentService;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method
