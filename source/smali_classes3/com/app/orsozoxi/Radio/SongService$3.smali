.class Lcom/app/orsozoxi/Radio/SongService$3;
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

    .line 173
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$3;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 3

    .line 176
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 177
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$3;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-static {v0}, Lcom/app/orsozoxi/Radio/SongService;->access$300(Lcom/app/orsozoxi/Radio/SongService;)Landroid/media/MediaPlayer;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$3;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Radio/SongService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f120358

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 180
    sput-boolean v1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    .line 181
    invoke-static {}, Lcom/app/orsozoxi/Radio/SongService;->access$400()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 182
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$3;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-static {v0}, Lcom/app/orsozoxi/Radio/SongService;->access$500(Lcom/app/orsozoxi/Radio/SongService;)Landroid/media/RemoteControlClient;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/media/RemoteControlClient;->setPlaybackState(I)V

    .line 184
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$3;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-static {v0}, Lcom/app/orsozoxi/Radio/SongService;->access$300(Lcom/app/orsozoxi/Radio/SongService;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    .line 185
    :cond_2
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$3;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Radio/SongService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f120341

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    .line 186
    sput-boolean v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    .line 187
    invoke-static {}, Lcom/app/orsozoxi/Radio/SongService;->access$400()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 188
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$3;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-static {v0}, Lcom/app/orsozoxi/Radio/SongService;->access$500(Lcom/app/orsozoxi/Radio/SongService;)Landroid/media/RemoteControlClient;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/media/RemoteControlClient;->setPlaybackState(I)V

    .line 190
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$3;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-static {v0}, Lcom/app/orsozoxi/Radio/SongService;->access$300(Lcom/app/orsozoxi/Radio/SongService;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 192
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$3;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-static {v0}, Lcom/app/orsozoxi/Radio/SongService;->access$100(Lcom/app/orsozoxi/Radio/SongService;)V

    .line 194
    :try_start_0
    new-instance v0, Lcom/app/orsozoxi/NewRadioActivity;

    invoke-direct {v0}, Lcom/app/orsozoxi/NewRadioActivity;-><init>()V

    .line 195
    invoke-virtual {v0}, Lcom/app/orsozoxi/NewRadioActivity;->changeButton()V

    .line 196
    invoke-static {}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->changeButton()V

    .line 197
    invoke-static {}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->changeButton()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 199
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "TAG Pressed: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TAG"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method
