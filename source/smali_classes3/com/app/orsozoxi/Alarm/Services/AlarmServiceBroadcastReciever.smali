.class public Lcom/app/orsozoxi/Alarm/Services/AlarmServiceBroadcastReciever;
.super Landroid/content/BroadcastReceiver;
.source "AlarmServiceBroadcastReciever.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 27
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_0

    .line 28
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Alarm/Services/AlarmJobService;->enqueueWork(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    .line 30
    :cond_0
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/Alarm/Services/AlarmService;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method
