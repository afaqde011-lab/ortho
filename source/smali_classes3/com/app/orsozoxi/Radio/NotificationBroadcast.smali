.class public Lcom/app/orsozoxi/Radio/NotificationBroadcast;
.super Landroid/content/BroadcastReceiver;
.source "NotificationBroadcast.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public ComponentName()Ljava/lang/String;
    .locals 1

    .line 59
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    if-nez p2, :cond_0

    goto/16 :goto_0

    .line 20
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 23
    :cond_1
    const-string v1, "android.intent.action.MEDIA_BUTTON"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 25
    const-string v0, "android.intent.extra.KEY_EVENT"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/view/KeyEvent;

    if-eqz p2, :cond_9

    .line 26
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 29
    :cond_2
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    const/16 v0, 0x4f

    if-eq p2, v0, :cond_3

    const/16 v0, 0x55

    if-eq p2, v0, :cond_3

    goto :goto_0

    .line 32
    :cond_3
    sget-boolean p2, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    if-nez p2, :cond_4

    .line 33
    invoke-static {p1}, Lcom/app/orsozoxi/Radio/Controls;->pauseControl(Landroid/content/Context;)V

    return-void

    .line 35
    :cond_4
    invoke-static {p1}, Lcom/app/orsozoxi/Radio/Controls;->playControl(Landroid/content/Context;)V

    return-void

    .line 42
    :cond_5
    const-string p2, "com.orsozoxi.audioplayer.play"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 43
    invoke-static {p1}, Lcom/app/orsozoxi/Radio/Controls;->playControl(Landroid/content/Context;)V

    return-void

    .line 45
    :cond_6
    const-string p2, "com.orsozoxi.audioplayer.pause"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 46
    invoke-static {p1}, Lcom/app/orsozoxi/Radio/Controls;->pauseControl(Landroid/content/Context;)V

    return-void

    .line 48
    :cond_7
    const-string p2, "com.orsozoxi.audioplayer.delete"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 49
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "STOP_ACTION"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void

    .line 51
    :cond_8
    const-string p2, "com.orsozoxi.audioplayer.openapp"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    .line 52
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/NewRadioActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x14000000

    .line 53
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 54
    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_9
    :goto_0
    return-void
.end method
