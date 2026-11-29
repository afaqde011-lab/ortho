.class Lcom/app/orsozoxi/Radio/SongService$2;
.super Ljava/lang/Object;
.source "SongService.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Radio/SongService;->onStartCommand(Landroid/content/Intent;II)I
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

    .line 156
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$2;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 159
    sget-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    sget v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Radio/MediaItem;

    .line 160
    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 161
    iget-object v1, p0, Lcom/app/orsozoxi/Radio/SongService$2;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-static {v1}, Lcom/app/orsozoxi/Radio/SongService;->access$100(Lcom/app/orsozoxi/Radio/SongService;)V

    .line 163
    :try_start_0
    iget-object v1, p0, Lcom/app/orsozoxi/Radio/SongService$2;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-static {v1, v0, p1}, Lcom/app/orsozoxi/Radio/SongService;->access$200(Lcom/app/orsozoxi/Radio/SongService;Ljava/lang/String;Lcom/app/orsozoxi/Radio/MediaItem;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 167
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method
