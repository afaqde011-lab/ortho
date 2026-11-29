.class public Lcom/app/orsozoxi/Radio/PlayerConstants;
.super Ljava/lang/Object;
.source "PlayerConstants.java"


# static fields
.field public static PLAY_PAUSE_HANDLER:Landroid/os/Handler; = null

.field public static PROGRESSBAR_HANDLER:Landroid/os/Handler; = null

.field public static SONGS_LIST:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Radio/MediaItem;",
            ">;"
        }
    .end annotation
.end field

.field public static SONG_CHANGED:Z = false

.field public static SONG_CHANGE_HANDLER:Landroid/os/Handler; = null

.field public static SONG_NUMBER:I = 0x0

.field public static SONG_PAUSED:Z = false

.field public static final radioUrl:Ljava/lang/String; = "https://radio.orsozoxi.net:5024/stream"

.field public static final radioUrlGetInfo:Ljava/lang/String; = "https://radio.orsozoxi.net:5024"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 21
    sput v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    const/4 v1, 0x1

    .line 23
    sput-boolean v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    .line 25
    sput-boolean v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGED:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
