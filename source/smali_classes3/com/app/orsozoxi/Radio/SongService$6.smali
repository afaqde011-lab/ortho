.class Lcom/app/orsozoxi/Radio/SongService$6;
.super Landroid/telephony/PhoneStateListener;
.source "SongService.java"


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

    .line 554
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$6;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 0

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 560
    iget-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$6;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/SongService;->stopSelf()V

    :cond_0
    return-void
.end method
