.class public Lcom/app/orsozoxi/Beans/AlarmReceiver_afr;
.super Landroid/content/BroadcastReceiver;
.source "AlarmReceiver_afr.java"


# static fields
.field private static NOTIFICATION_ID:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    .line 24
    const-string v0, "notification"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 26
    new-instance v1, Landroid/app/Notification;

    const-string/jumbo v2, "\u0627\u0644\u0623\u0639\u062a\u0631\u0627\u0641"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const v5, 0x7f080287

    invoke-direct {v1, v5, v2, v3, v4}, Landroid/app/Notification;-><init>(ILjava/lang/CharSequence;J)V

    .line 27
    sget v2, Lcom/app/orsozoxi/Beans/AlarmReceiver_afr;->NOTIFICATION_ID:I

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/app/orsozoxi/Beans/AlarmReceiver_afr;

    invoke-direct {v3, p1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v4, 0x0

    invoke-static {p1, v2, v3, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 28
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    const/16 v3, 0xb

    .line 29
    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    .line 32
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    .line 33
    const-string/jumbo v2, "title"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 34
    const-string v2, "note"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    const/4 p2, 0x4

    .line 36
    iput p2, v1, Landroid/app/Notification;->flags:I

    .line 37
    iget p2, v1, Landroid/app/Notification;->flags:I

    or-int/lit8 p2, p2, 0x10

    iput p2, v1, Landroid/app/Notification;->flags:I

    const/4 p2, 0x6

    .line 38
    iput p2, v1, Landroid/app/Notification;->defaults:I

    .line 39
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "android.resource://"

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/2131820548"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, v1, Landroid/app/Notification;->sound:Landroid/net/Uri;

    .line 42
    sget p1, Lcom/app/orsozoxi/Beans/AlarmReceiver_afr;->NOTIFICATION_ID:I

    add-int/lit8 p2, p1, 0x1

    sput p2, Lcom/app/orsozoxi/Beans/AlarmReceiver_afr;->NOTIFICATION_ID:I

    invoke-virtual {v0, p1, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method
