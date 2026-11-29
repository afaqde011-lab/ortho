.class Lcom/app/orsozoxi/Radio/SongService$4;
.super Ljava/lang/Object;
.source "SongService.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Radio/SongService;->playSong(Ljava/lang/String;Lcom/app/orsozoxi/Radio/MediaItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Radio/SongService;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Radio/SongService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 491
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$4;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 494
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 495
    invoke-static {}, Lcom/app/orsozoxi/NewRadioActivity;->dismissProgress()V

    return-void
.end method
