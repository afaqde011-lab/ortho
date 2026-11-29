.class public Lcom/app/orsozoxi/Others/SubINotificationFactory;
.super Ljava/lang/Object;
.source "SubINotificationFactory.java"

# interfaces
.implements Lcom/huawei/hms/audiokit/player/manager/INotificationFactory;


# static fields
.field private static final TAG:Ljava/lang/String; = "SubINotificationFactory"


# instance fields
.field private application:Landroid/app/Application;

.field private hwAudioManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;

.field private playbutton:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/app/Application;Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;Landroid/widget/Button;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    .line 62
    iput-object p2, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->hwAudioManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;

    .line 63
    iput-object p3, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->playbutton:Landroid/widget/Button;

    return-void
.end method

.method private getCancelPendingIntent()Landroid/app/PendingIntent;
    .locals 4

    .line 149
    const-string v0, "SubINotificationFactory"

    const-string v1, "getCancelPendingIntent"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.hms.mediacenter.cancel_notification"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 151
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 152
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    const/4 v2, 0x2

    const/high16 v3, 0x8000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method private getMainIntent()Landroid/app/PendingIntent;
    .locals 3

    .line 161
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 162
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/high16 v1, 0x10200000

    .line 164
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 165
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method private playPause(Lcom/huawei/hms/api/config/NotificationConfig;)Landroid/app/PendingIntent;
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->hwAudioManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->playbutton:Landroid/widget/Button;

    if-eqz v1, :cond_1

    .line 124
    invoke-interface {v0}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getPlayerManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->playbutton:Landroid/widget/Button;

    const v1, 0x7f0800ac

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_0

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->playbutton:Landroid/widget/Button;

    const v1, 0x7f0800b0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 130
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/huawei/hms/api/config/NotificationConfig;->getPlayPendingIntent()Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1
.end method

.method private setBitmap(Landroid/widget/RemoteViews;Landroid/graphics/Bitmap;)V
    .locals 3

    const v0, 0x7f0901eb

    .line 134
    const-string v1, "SubINotificationFactory"

    if-eqz p2, :cond_0

    .line 135
    const-string v2, "Notification bitmap not empty"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    invoke-virtual {p1, v0, p2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    return-void

    .line 138
    :cond_0
    const-string p2, "Notification bitmap is null"

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const p2, 0x7f080287

    .line 139
    invoke-virtual {p1, v0, p2}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    return-void
.end method


# virtual methods
.method public createNotification(Lcom/huawei/hms/api/config/NotificationConfig;)Landroid/app/Notification;
    .locals 10

    .line 68
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const v2, 0x7f0800ae

    const v3, 0x7f0800af

    const/4 v4, 0x0

    const-string v5, "music_notify_channel_id_play"

    const v6, 0x7f080287

    const/4 v7, 0x1

    if-le v0, v1, :cond_2

    .line 69
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v1, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    invoke-direct {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    .line 70
    new-instance v1, Landroid/widget/RemoteViews;

    iget-object v8, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    invoke-virtual {v8}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const v9, 0x7f0c012e

    invoke-direct {v1, v8, v9}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 71
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContent(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;

    .line 72
    invoke-virtual {v0, v6}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    .line 73
    invoke-virtual {v0, v7}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    .line 74
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setCustomBigContentView(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;

    .line 75
    invoke-virtual {v0, v7}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    .line 76
    iget-object v6, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    invoke-static {v6, v5, v0}, Lcom/app/orsozoxi/Others/NotificationUtils;->addChannel(Landroid/app/Application;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;)V

    .line 77
    iget-object v5, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->hwAudioManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;

    invoke-interface {v5}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getQueueManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;->isQueueEmpty()Z

    move-result v5

    .line 79
    invoke-virtual {p1}, Lcom/huawei/hms/api/config/NotificationConfig;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 80
    invoke-direct {p0, v1, v6}, Lcom/app/orsozoxi/Others/SubINotificationFactory;->setBitmap(Landroid/widget/RemoteViews;Landroid/graphics/Bitmap;)V

    .line 81
    iget-object v6, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->hwAudioManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;

    invoke-interface {v6}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getPlayerManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->isPlaying()Z

    move-result v6

    if-eqz v6, :cond_0

    if-nez v5, :cond_0

    move v4, v7

    :cond_0
    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    const v3, 0x7f0901ee

    .line 82
    invoke-virtual {v1, v3, v2}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 83
    iget-object v2, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->hwAudioManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;

    invoke-interface {v2}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getQueueManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;->getCurrentPlayItem()Lcom/huawei/hms/api/bean/HwAudioPlayItem;

    move-result-object v2

    const v4, 0x7f090489

    .line 84
    invoke-virtual {v2}, Lcom/huawei/hms/api/bean/HwAudioPlayItem;->getAudioTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const v4, 0x7f090485

    .line 85
    invoke-virtual {v2}, Lcom/huawei/hms/api/bean/HwAudioPlayItem;->getSinger()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const v2, 0x7f0901ec

    .line 86
    invoke-virtual {p1}, Lcom/huawei/hms/api/config/NotificationConfig;->getPrePendingIntent()Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 87
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Others/SubINotificationFactory;->playPause(Lcom/huawei/hms/api/config/NotificationConfig;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v2, 0x7f0901ed

    .line 88
    invoke-virtual {p1}, Lcom/huawei/hms/api/config/NotificationConfig;->getNextPendingIntent()Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const p1, 0x7f0901ea

    .line 89
    invoke-direct {p0}, Lcom/app/orsozoxi/Others/SubINotificationFactory;->getCancelPendingIntent()Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const p1, 0x7f090221

    .line 90
    invoke-direct {p0}, Lcom/app/orsozoxi/Others/SubINotificationFactory;->getMainIntent()Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 91
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1

    .line 93
    :cond_2
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v1, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    invoke-direct {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    .line 94
    new-instance v1, Landroid/widget/RemoteViews;

    iget-object v8, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    invoke-virtual {v8}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const v9, 0x7f0c0175

    invoke-direct {v1, v8, v9}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 95
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContent(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;

    .line 96
    invoke-virtual {v0, v6}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    .line 97
    invoke-virtual {v0, v7}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    .line 98
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setCustomBigContentView(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;

    .line 99
    invoke-virtual {v0, v7}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    .line 100
    iget-object v6, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->application:Landroid/app/Application;

    invoke-static {v6, v5, v0}, Lcom/app/orsozoxi/Others/NotificationUtils;->addChannel(Landroid/app/Application;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;)V

    .line 101
    iget-object v5, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->hwAudioManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;

    invoke-interface {v5}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getQueueManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;->isQueueEmpty()Z

    move-result v5

    .line 103
    invoke-virtual {p1}, Lcom/huawei/hms/api/config/NotificationConfig;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 104
    invoke-direct {p0, v1, v6}, Lcom/app/orsozoxi/Others/SubINotificationFactory;->setBitmap(Landroid/widget/RemoteViews;Landroid/graphics/Bitmap;)V

    .line 105
    iget-object v6, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->hwAudioManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;

    invoke-interface {v6}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getPlayerManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->isPlaying()Z

    move-result v6

    if-eqz v6, :cond_3

    if-nez v5, :cond_3

    move v4, v7

    :cond_3
    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    move v2, v3

    :goto_1
    const v3, 0x7f090500

    .line 106
    invoke-virtual {v1, v3, v2}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 108
    iget-object v2, p0, Lcom/app/orsozoxi/Others/SubINotificationFactory;->hwAudioManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;

    invoke-interface {v2}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getQueueManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;->getCurrentPlayItem()Lcom/huawei/hms/api/bean/HwAudioPlayItem;

    move-result-object v2

    const v4, 0x7f0904a2

    .line 109
    invoke-virtual {v2}, Lcom/huawei/hms/api/bean/HwAudioPlayItem;->getAudioTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const v4, 0x7f090071

    .line 110
    invoke-virtual {v2}, Lcom/huawei/hms/api/bean/HwAudioPlayItem;->getSinger()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const v2, 0x7f090501

    .line 113
    invoke-direct {p0}, Lcom/app/orsozoxi/Others/SubINotificationFactory;->getCancelPendingIntent()Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 114
    invoke-virtual {p1}, Lcom/huawei/hms/api/config/NotificationConfig;->getPlayPendingIntent()Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v2, 0x7f0904ff

    .line 115
    invoke-virtual {p1}, Lcom/huawei/hms/api/config/NotificationConfig;->getNextPendingIntent()Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const p1, 0x7f09044d

    .line 116
    invoke-direct {p0}, Lcom/app/orsozoxi/Others/SubINotificationFactory;->getMainIntent()Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 117
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method
