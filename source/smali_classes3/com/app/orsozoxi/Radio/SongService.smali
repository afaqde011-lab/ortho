.class public Lcom/app/orsozoxi/Radio/SongService;
.super Landroid/app/Service;
.source "SongService.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Radio/SongService$MainTask;
    }
.end annotation


# static fields
.field public static final NOTIFY_DELETE:Ljava/lang/String; = "com.orsozoxi.audioplayer.delete"

.field public static final NOTIFY_OPEN_APP:Ljava/lang/String; = "com.orsozoxi.audioplayer.openapp"

.field public static final NOTIFY_PAUSE:Ljava/lang/String; = "com.orsozoxi.audioplayer.pause"

.field public static final NOTIFY_PLAY:Ljava/lang/String; = "com.orsozoxi.audioplayer.play"

.field private static currentVersionSupportBigNotification:Z = false

.field private static currentVersionSupportLockScreenControls:Z = false

.field private static timer:Ljava/util/Timer;


# instance fields
.field LOG_CLASS:Ljava/lang/String;

.field NOTIFICATION_ID:I

.field audioManager:Landroid/media/AudioManager;

.field private final handler:Landroid/os/Handler;

.field mDummyAlbumArt:Landroid/graphics/Bitmap;

.field private mp:Landroid/media/MediaPlayer;

.field private remoteComponentName:Landroid/content/ComponentName;

.field private remoteControlClient:Landroid/media/RemoteControlClient;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 56
    const-string v0, "SongService"

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->LOG_CLASS:Ljava/lang/String;

    const/16 v0, 0x457

    .line 58
    iput v0, p0, Lcom/app/orsozoxi/Radio/SongService;->NOTIFICATION_ID:I

    .line 102
    new-instance v0, Lcom/app/orsozoxi/Radio/SongService$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Radio/SongService$1;-><init>(Lcom/app/orsozoxi/Radio/SongService;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->handler:Landroid/os/Handler;

    return-void
.end method

.method private RegisterRemoteClient()V
    .locals 3

    .line 573
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/Radio/NotificationBroadcast;

    invoke-direct {v2}, Lcom/app/orsozoxi/Radio/NotificationBroadcast;-><init>()V

    invoke-virtual {v2}, Lcom/app/orsozoxi/Radio/NotificationBroadcast;->ComponentName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->remoteComponentName:Landroid/content/ComponentName;

    .line 575
    :try_start_0
    iget-object v1, p0, Lcom/app/orsozoxi/Radio/SongService;->remoteControlClient:Landroid/media/RemoteControlClient;

    if-nez v1, :cond_0

    .line 576
    iget-object v1, p0, Lcom/app/orsozoxi/Radio/SongService;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v1, v0}, Landroid/media/AudioManager;->registerMediaButtonEventReceiver(Landroid/content/ComponentName;)V

    .line 577
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MEDIA_BUTTON"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 578
    iget-object v1, p0, Lcom/app/orsozoxi/Radio/SongService;->remoteComponentName:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/4 v1, 0x0

    const/high16 v2, 0x4000000

    .line 579
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 580
    new-instance v1, Landroid/media/RemoteControlClient;

    invoke-direct {v1, v0}, Landroid/media/RemoteControlClient;-><init>(Landroid/app/PendingIntent;)V

    iput-object v1, p0, Lcom/app/orsozoxi/Radio/SongService;->remoteControlClient:Landroid/media/RemoteControlClient;

    .line 581
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->registerRemoteControlClient(Landroid/media/RemoteControlClient;)V

    .line 583
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->remoteControlClient:Landroid/media/RemoteControlClient;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Landroid/media/RemoteControlClient;->setTransportControlFlags(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private UpdateMetadata(Lcom/app/orsozoxi/Radio/MediaItem;)V
    .locals 4

    .line 597
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->remoteControlClient:Landroid/media/RemoteControlClient;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 599
    invoke-virtual {v0, v1}, Landroid/media/RemoteControlClient;->editMetadata(Z)Landroid/media/RemoteControlClient$MetadataEditor;

    move-result-object v0

    .line 600
    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getAlbum()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/media/RemoteControlClient$MetadataEditor;->putString(ILjava/lang/String;)Landroid/media/RemoteControlClient$MetadataEditor;

    const/4 v2, 0x2

    .line 601
    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getArtist()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/media/RemoteControlClient$MetadataEditor;->putString(ILjava/lang/String;)Landroid/media/RemoteControlClient$MetadataEditor;

    const/4 v2, 0x7

    .line 602
    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/media/RemoteControlClient$MetadataEditor;->putString(ILjava/lang/String;)Landroid/media/RemoteControlClient$MetadataEditor;

    const/4 p1, 0x0

    .line 604
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService;->mDummyAlbumArt:Landroid/graphics/Bitmap;

    .line 606
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v2, 0x7f08010a

    invoke-static {p1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService;->mDummyAlbumArt:Landroid/graphics/Bitmap;

    const/16 p1, 0x64

    .line 608
    iget-object v2, p0, Lcom/app/orsozoxi/Radio/SongService;->mDummyAlbumArt:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1, v2}, Landroid/media/RemoteControlClient$MetadataEditor;->putBitmap(ILandroid/graphics/Bitmap;)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 609
    invoke-virtual {v0}, Landroid/media/RemoteControlClient$MetadataEditor;->apply()V

    .line 610
    iget-object p1, p0, Lcom/app/orsozoxi/Radio/SongService;->audioManager:Landroid/media/AudioManager;

    const/4 v0, 0x3

    invoke-virtual {p1, p0, v0, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Radio/SongService;)Landroid/os/Handler;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/app/orsozoxi/Radio/SongService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Radio/SongService;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/app/orsozoxi/Radio/SongService;->newNotification()V

    return-void
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Radio/SongService;Ljava/lang/String;Lcom/app/orsozoxi/Radio/MediaItem;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Radio/SongService;->playSong(Ljava/lang/String;Lcom/app/orsozoxi/Radio/MediaItem;)V

    return-void
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Radio/SongService;)Landroid/media/MediaPlayer;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$400()Z
    .locals 1

    .line 55
    sget-boolean v0, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportLockScreenControls:Z

    return v0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Radio/SongService;)Landroid/media/RemoteControlClient;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/app/orsozoxi/Radio/SongService;->remoteControlClient:Landroid/media/RemoteControlClient;

    return-object p0
.end method

.method private getRadioDetails()Ljava/lang/String;
    .locals 2

    .line 212
    new-instance v0, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 237
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 238
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/Radio/SongService;)V

    .line 239
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 260
    const-string v0, ""

    return-object v0
.end method

.method static synthetic lambda$getRadioDetails$1()Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 216
    const-string v0, "Currently playing:"

    const-string v1, "https://radio.orsozoxi.net:5024"

    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-static {v2, v3, v1}, Lorg/jsoup/Jsoup;->parse(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    const/4 v2, 0x0

    .line 218
    :goto_0
    invoke-virtual {v1}, Lorg/jsoup/nodes/Document;->getAllElements()Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->size()I

    move-result v3
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, ""

    if-ge v2, v3, :cond_1

    .line 220
    :try_start_1
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Song Title: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->getElementsByIndexEquals(I)Lorg/jsoup/select/Elements;

    move-result-object v6

    invoke-virtual {v6}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 221
    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->getElementsByIndexEquals(I)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 223
    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->getElementsByIndexEquals(I)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Unknown"

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v4

    :catch_0
    move-exception v0

    .line 232
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v0

    .line 230
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 235
    :goto_1
    const-string v0, "Executed"

    return-object v0
.end method

.method private newNotification()V
    .locals 12

    .line 321
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Radio/MediaItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 322
    sget-object v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v2, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Radio/MediaItem;->getAlbum()Ljava/lang/String;

    move-result-object v1

    .line 323
    new-instance v2, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f0c0081

    invoke-direct {v2, v3, v4}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 324
    new-instance v3, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0c0067

    invoke-direct {v3, v4, v5}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 329
    const-string v4, "notification"

    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Radio/SongService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationManager;

    .line 332
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1a

    const-wide/16 v7, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    const-string v11, "orso_id_01"

    if-lt v5, v6, :cond_0

    .line 333
    const-string v5, "My Notifications"

    const/4 v6, 0x2

    invoke-static {v11, v5, v6}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Ljava/lang/CharSequence;I)Landroid/app/NotificationChannel;

    move-result-object v5

    .line 336
    const-string v6, "Channel"

    invoke-static {v5, v6}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Ljava/lang/String;)V

    .line 337
    invoke-static {v5, v9}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Z)V

    const/high16 v6, -0x10000

    .line 338
    invoke-static {v5, v6}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;I)V

    .line 339
    new-array v6, v9, [J

    aput-wide v7, v6, v10

    invoke-static {v5, v6}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;[J)V

    .line 340
    invoke-static {v5, v10}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/app/NotificationChannel;Z)V

    const/4 v6, 0x0

    .line 341
    invoke-static {v5, v6, v6}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 342
    invoke-static {v4, v5}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Landroid/app/NotificationChannel;)V

    .line 345
    :cond_0
    new-instance v5, Landroidx/core/app/NotificationCompat$Builder;

    invoke-direct {v5, p0, v11}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 346
    new-array v6, v9, [J

    aput-wide v7, v6, v10

    invoke-virtual {v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setVibrate([J)Landroidx/core/app/NotificationCompat$Builder;

    const v6, 0x7f080321

    .line 347
    invoke-virtual {v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 349
    invoke-virtual {v7, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    .line 351
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Radio/SongService;->setListeners(Landroid/widget/RemoteViews;)V

    .line 352
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/Radio/SongService;->setListeners(Landroid/widget/RemoteViews;)V

    .line 354
    invoke-virtual {v5}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v5

    .line 355
    iput-object v2, v5, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 357
    sget-boolean v2, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportBigNotification:Z

    if-eqz v2, :cond_1

    .line 358
    iput-object v3, v5, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    .line 362
    :cond_1
    :try_start_0
    sget-object v2, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v3, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Radio/MediaItem;->getAlbumId()J

    .line 370
    iget-object v2, v5, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    const v3, 0x7f0901e9

    invoke-virtual {v2, v3, v6}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 371
    sget-boolean v2, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportBigNotification:Z

    if-eqz v2, :cond_2

    .line 372
    iget-object v2, v5, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v3, v6}, Landroid/widget/RemoteViews;->setImageViewResource(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 376
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 378
    :cond_2
    :goto_0
    sget-boolean v2, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    const/16 v3, 0x8

    const v6, 0x7f0900aa

    const v7, 0x7f0900a9

    if-eqz v2, :cond_3

    .line 379
    iget-object v2, v5, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v7, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 380
    iget-object v2, v5, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v6, v10}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 382
    sget-boolean v2, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportBigNotification:Z

    if-eqz v2, :cond_4

    .line 383
    iget-object v2, v5, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v7, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 384
    iget-object v2, v5, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v6, v10}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    goto :goto_1

    .line 387
    :cond_3
    iget-object v2, v5, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v7, v10}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 388
    iget-object v2, v5, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v6, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 390
    sget-boolean v2, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportBigNotification:Z

    if-eqz v2, :cond_4

    .line 391
    iget-object v2, v5, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v7, v10}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 392
    iget-object v2, v5, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v6, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 396
    :cond_4
    :goto_1
    iget-object v2, v5, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    const v3, 0x7f090478

    invoke-virtual {v2, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 397
    iget-object v2, v5, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    const v6, 0x7f090472

    invoke-virtual {v2, v6, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 398
    sget-boolean v2, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportBigNotification:Z

    if-eqz v2, :cond_5

    .line 399
    iget-object v2, v5, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    invoke-virtual {v2, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 400
    iget-object v0, v5, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    invoke-virtual {v0, v6, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 404
    :cond_5
    iget v0, p0, Lcom/app/orsozoxi/Radio/SongService;->NOTIFICATION_ID:I

    invoke-virtual {v4, v0, v5}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 405
    iget v0, p0, Lcom/app/orsozoxi/Radio/SongService;->NOTIFICATION_ID:I

    invoke-virtual {p0, v0, v5}, Lcom/app/orsozoxi/Radio/SongService;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method private playSong(Ljava/lang/String;Lcom/app/orsozoxi/Radio/MediaItem;)V
    .locals 4

    .line 465
    :try_start_0
    sget-boolean v0, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportLockScreenControls:Z

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    .line 466
    invoke-direct {p0, p2}, Lcom/app/orsozoxi/Radio/SongService;->UpdateMetadata(Lcom/app/orsozoxi/Radio/MediaItem;)V

    .line 467
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->remoteControlClient:Landroid/media/RemoteControlClient;

    invoke-virtual {v0, v1}, Landroid/media/RemoteControlClient;->setPlaybackState(I)V

    .line 469
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_1

    .line 470
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    goto :goto_0

    .line 472
    :cond_1
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 475
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 477
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 478
    const-string v1, "Content-Type"

    const-string v2, "audio/mp3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 479
    const-string v1, "Accept-Ranges"

    const-string v2, "bytes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    const-string v1, "Status"

    const-string v2, "206"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    const-string v1, "Cache-control"

    const-string v2, "no-cache"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 483
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 484
    iget-object v2, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3, v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    .line 487
    invoke-static {}, Lcom/app/orsozoxi/NewRadioActivity;->startProgress()V

    .line 489
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 491
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/app/orsozoxi/Radio/SongService$4;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Radio/SongService$4;-><init>(Lcom/app/orsozoxi/Radio/SongService;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 500
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/app/orsozoxi/Radio/SongService$5;

    invoke-direct {v1, p0, p1, p2}, Lcom/app/orsozoxi/Radio/SongService$5;-><init>(Lcom/app/orsozoxi/Radio/SongService;Ljava/lang/String;Lcom/app/orsozoxi/Radio/MediaItem;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 517
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 534
    :goto_1
    const-string p1, "phone"

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Radio/SongService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    .line 536
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    if-lt p2, v0, :cond_2

    goto :goto_2

    .line 554
    :cond_2
    new-instance p2, Lcom/app/orsozoxi/Radio/SongService$6;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/Radio/SongService$6;-><init>(Lcom/app/orsozoxi/Radio/SongService;)V

    const/16 v0, 0x20

    invoke-virtual {p1, p2, v0}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    :goto_2
    return-void
.end method


# virtual methods
.method synthetic lambda$getRadioDetails$2$com-app-orsozoxi-Radio-SongService(Ljava/lang/Long;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 253
    invoke-direct {p0}, Lcom/app/orsozoxi/Radio/SongService;->getRadioDetails()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$getRadioDetails$3$com-app-orsozoxi-Radio-SongService(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 241
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Song Current: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 242
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Radio/MediaItem;->setAlbum(Ljava/lang/String;)V

    .line 243
    sget-boolean p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    if-nez p1, :cond_1

    .line 245
    invoke-direct {p0}, Lcom/app/orsozoxi/Radio/SongService;->newNotification()V

    .line 246
    sget-boolean p1, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportLockScreenControls:Z

    if-eqz p1, :cond_0

    .line 247
    sget-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Radio/MediaItem;

    .line 248
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Radio/SongService;->UpdateMetadata(Lcom/app/orsozoxi/Radio/MediaItem;)V

    .line 249
    iget-object p1, p0, Lcom/app/orsozoxi/Radio/SongService;->remoteControlClient:Landroid/media/RemoteControlClient;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/media/RemoteControlClient;->setPlaybackState(I)V

    :cond_0
    const-wide/16 v0, 0x2d

    .line 251
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v0, v1, p1}, Lio/reactivex/Observable;->timer(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/Radio/SongService;)V

    .line 252
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 255
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 256
    invoke-virtual {p1}, Lio/reactivex/Observable;->subscribe()Lio/reactivex/disposables/Disposable;

    :cond_1
    return-void
.end method

.method synthetic lambda$onCreate$0$com-app-orsozoxi-Radio-SongService(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/Radio/Controls;->nextControl(Landroid/content/Context;)V

    return-void
.end method

.method public onAudioFocusChange(I)V
    .locals 0

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 82
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    .line 83
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/SongService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->audioManager:Landroid/media/AudioManager;

    .line 85
    invoke-static {}, Lcom/app/orsozoxi/Radio/UtilFunctions;->currentVersionSupportBigNotification()Z

    move-result v0

    sput-boolean v0, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportBigNotification:Z

    .line 86
    invoke-static {}, Lcom/app/orsozoxi/Radio/UtilFunctions;->currentVersionSupportLockScreenControls()Z

    move-result v0

    sput-boolean v0, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportLockScreenControls:Z

    .line 87
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    sput-object v0, Lcom/app/orsozoxi/Radio/SongService;->timer:Ljava/util/Timer;

    .line 88
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda3;-><init>(Lcom/app/orsozoxi/Radio/SongService;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 89
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 449
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 450
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    const/4 v0, 0x0

    .line 451
    iput-object v0, p0, Lcom/app/orsozoxi/Radio/SongService;->mp:Landroid/media/MediaPlayer;

    :cond_0
    const/4 v0, 0x1

    .line 453
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Radio/SongService;->stopForeground(Z)V

    .line 454
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .line 113
    const-string p2, "quality"

    const/4 p3, 0x1

    if-nez p1, :cond_0

    return p3

    .line 118
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "STOP_ACTION"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_1

    .line 119
    invoke-virtual {p0, p3}, Lcom/app/orsozoxi/Radio/SongService;->stopForeground(Z)V

    .line 120
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->stopSelf()V

    return v2

    .line 124
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 125
    invoke-virtual {p0, p3}, Lcom/app/orsozoxi/Radio/SongService;->stopForeground(Z)V

    .line 126
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->stopSelf()V

    return v2

    :cond_2
    if-eqz p1, :cond_3

    .line 133
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 135
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_4

    .line 136
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0x40

    invoke-virtual {p1, p2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {v0, p1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->listOfSongs(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object p1

    sput-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    goto :goto_0

    .line 141
    :cond_3
    sget-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gtz p1, :cond_4

    .line 142
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/16 p2, 0x18

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Radio/UtilFunctions;->listOfSongs(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object p1

    sput-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    .line 146
    :cond_4
    :goto_0
    sget-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget p2, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Radio/MediaItem;

    .line 147
    sget-boolean p2, Lcom/app/orsozoxi/Radio/SongService;->currentVersionSupportLockScreenControls:Z

    if-eqz p2, :cond_5

    .line 148
    invoke-direct {p0}, Lcom/app/orsozoxi/Radio/SongService;->RegisterRemoteClient()V

    .line 150
    :cond_5
    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getPath()Ljava/lang/String;

    move-result-object p2

    .line 151
    invoke-direct {p0, p2, p1}, Lcom/app/orsozoxi/Radio/SongService;->playSong(Ljava/lang/String;Lcom/app/orsozoxi/Radio/MediaItem;)V

    .line 152
    invoke-direct {p0}, Lcom/app/orsozoxi/Radio/SongService;->newNotification()V

    .line 154
    invoke-direct {p0}, Lcom/app/orsozoxi/Radio/SongService;->getRadioDetails()Ljava/lang/String;

    .line 156
    new-instance p1, Landroid/os/Handler;

    new-instance p2, Lcom/app/orsozoxi/Radio/SongService$2;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/Radio/SongService$2;-><init>(Lcom/app/orsozoxi/Radio/SongService;)V

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    sput-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    .line 173
    new-instance p1, Landroid/os/Handler;

    new-instance p2, Lcom/app/orsozoxi/Radio/SongService$3;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/Radio/SongService$3;-><init>(Lcom/app/orsozoxi/Radio/SongService;)V

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    sput-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->PLAY_PAUSE_HANDLER:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 204
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return p3
.end method

.method public setListeners(Landroid/widget/RemoteViews;)V
    .locals 7

    .line 414
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.orsozoxi.audioplayer.delete"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 415
    const-class v1, Lcom/app/orsozoxi/Radio/NotificationBroadcast;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 416
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.orsozoxi.audioplayer.pause"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 417
    const-class v2, Lcom/app/orsozoxi/Radio/NotificationBroadcast;

    invoke-virtual {v1, p0, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 419
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.orsozoxi.audioplayer.play"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 420
    const-class v3, Lcom/app/orsozoxi/Radio/NotificationBroadcast;

    invoke-virtual {v2, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 422
    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.orsozoxi.audioplayer.openapp"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 423
    const-class v4, Lcom/app/orsozoxi/Radio/NotificationBroadcast;

    invoke-virtual {v3, p0, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 429
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x0

    const/high16 v6, 0xc000000

    invoke-static {v4, v5, v0, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const v4, 0x7f0900a6

    .line 430
    invoke-virtual {p1, v4, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 432
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v5, v1, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const v1, 0x7f0900a9

    .line 433
    invoke-virtual {p1, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 438
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v5, v2, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const v1, 0x7f0900aa

    .line 439
    invoke-virtual {p1, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 441
    invoke-virtual {p0}, Lcom/app/orsozoxi/Radio/SongService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v5, v3, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const v1, 0x7f0901e9

    .line 442
    invoke-virtual {p1, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    return-void
.end method
