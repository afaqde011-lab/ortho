.class public Lcom/app/orsozoxi/Radio/Controls;
.super Ljava/lang/Object;
.source "Controls.java"


# static fields
.field static LOG_CLASS:Ljava/lang/String; = "Controls"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static nextControl(Landroid/content/Context;)V
    .locals 2

    .line 21
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 24
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    goto :goto_0

    .line 26
    :cond_0
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    :goto_0
    if-nez p0, :cond_1

    return-void

    .line 31
    :cond_1
    sget-object p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v0, 0x0

    if-lez p0, :cond_3

    .line 32
    sget p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    sget-object v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge p0, v1, :cond_2

    .line 33
    sget p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    .line 34
    sget-object p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 36
    :cond_2
    sput v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    .line 37
    sget-object p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 40
    :cond_3
    :goto_1
    sput-boolean v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    return-void
.end method

.method public static pauseControl(Landroid/content/Context;)V
    .locals 1

    .line 15
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f120341

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/app/orsozoxi/Radio/Controls;->sendMessage(Ljava/lang/String;)V

    return-void
.end method

.method public static playControl(Landroid/content/Context;)V
    .locals 1

    .line 11
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f120358

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/app/orsozoxi/Radio/Controls;->sendMessage(Ljava/lang/String;)V

    return-void
.end method

.method public static previousControl(Landroid/content/Context;)V
    .locals 2

    .line 46
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 49
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    goto :goto_0

    .line 51
    :cond_0
    const-class v0, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    :goto_0
    if-nez p0, :cond_1

    return-void

    .line 56
    :cond_1
    sget-object p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_3

    .line 57
    sget p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    if-lez p0, :cond_2

    .line 58
    sget p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    add-int/lit8 p0, p0, -0x1

    sput p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    .line 59
    sget-object p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 61
    :cond_2
    sget-object p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    sput p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    .line 62
    sget-object p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    :goto_1
    const/4 p0, 0x0

    .line 65
    sput-boolean p0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    return-void
.end method

.method private static sendMessage(Ljava/lang/String;)V
    .locals 3

    .line 70
    :try_start_0
    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->PLAY_PAUSE_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->PLAY_PAUSE_HANDLER:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
