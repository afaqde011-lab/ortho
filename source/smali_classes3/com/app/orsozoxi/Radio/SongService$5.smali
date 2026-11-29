.class Lcom/app/orsozoxi/Radio/SongService$5;
.super Ljava/lang/Object;
.source "SongService.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

.field final synthetic val$data:Lcom/app/orsozoxi/Radio/MediaItem;

.field final synthetic val$songPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Radio/SongService;Ljava/lang/String;Lcom/app/orsozoxi/Radio/MediaItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 500
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$5;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    iput-object p2, p0, Lcom/app/orsozoxi/Radio/SongService$5;->val$songPath:Ljava/lang/String;

    iput-object p3, p0, Lcom/app/orsozoxi/Radio/SongService$5;->val$data:Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    const/16 p3, 0x64

    const/4 v0, 0x1

    if-ne p2, p3, :cond_0

    .line 505
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    goto :goto_0

    :cond_0
    if-ne p2, v0, :cond_1

    .line 508
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 510
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$5;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    iget-object p2, p0, Lcom/app/orsozoxi/Radio/SongService$5;->val$songPath:Ljava/lang/String;

    iget-object p3, p0, Lcom/app/orsozoxi/Radio/SongService$5;->val$data:Lcom/app/orsozoxi/Radio/MediaItem;

    invoke-static {p1, p2, p3}, Lcom/app/orsozoxi/Radio/SongService;->access$200(Lcom/app/orsozoxi/Radio/SongService;Ljava/lang/String;Lcom/app/orsozoxi/Radio/MediaItem;)V

    return v0
.end method
