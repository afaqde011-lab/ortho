.class Lcom/app/orsozoxi/Others/NotificationUtils;
.super Ljava/lang/Object;
.source "SubINotificationFactory.java"


# static fields
.field public static final NOTIFY_CHANNEL_ID_PLAY:Ljava/lang/String; = "music_notify_channel_id_play"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addChannel(Landroid/app/Application;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;)V
    .locals 2

    .line 185
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    .line 188
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/app/orsozoxi/Others/NotificationUtils;->createNotificationChannel(Landroid/app/Application;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;)V

    return-void
.end method

.method private static createNotificationChannel(Landroid/app/Application;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;)V
    .locals 2

    .line 195
    const-string v0, "Play"

    const/4 v1, 0x3

    invoke-static {p1, v0, v1}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Ljava/lang/CharSequence;I)Landroid/app/NotificationChannel;

    move-result-object v0

    const/4 v1, 0x0

    .line 197
    invoke-static {v0, v1}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/app/NotificationChannel;Z)V

    const/4 v1, 0x0

    .line 198
    invoke-static {v0, v1, v1}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 199
    const-string v1, "notification"

    .line 200
    invoke-virtual {p0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    .line 202
    invoke-static {p0, v0}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Landroid/app/NotificationChannel;)V

    .line 205
    :cond_0
    invoke-virtual {p2, p1}, Landroidx/core/app/NotificationCompat$Builder;->setGroup(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    .line 206
    invoke-virtual {p2, p1}, Landroidx/core/app/NotificationCompat$Builder;->setChannelId(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    return-void
.end method
