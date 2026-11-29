.class Lcom/app/orsozoxi/Radio/SongService$MainTask;
.super Ljava/util/TimerTask;
.source "SongService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Radio/SongService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Radio/SongService;


# direct methods
.method private constructor <init>(Lcom/app/orsozoxi/Radio/SongService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 96
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$MainTask;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$MainTask;->this$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-static {v0}, Lcom/app/orsozoxi/Radio/SongService;->access$000(Lcom/app/orsozoxi/Radio/SongService;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
