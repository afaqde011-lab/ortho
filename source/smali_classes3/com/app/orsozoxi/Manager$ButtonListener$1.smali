.class Lcom/app/orsozoxi/Manager$ButtonListener$1;
.super Ljava/util/TimerTask;
.source "Manager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Manager$ButtonListener;->turnCard(Landroid/widget/Button;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/Manager$ButtonListener;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Manager$ButtonListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 273
    iput-object p1, p0, Lcom/app/orsozoxi/Manager$ButtonListener$1;->this$1:Lcom/app/orsozoxi/Manager$ButtonListener;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 278
    :try_start_0
    invoke-static {}, Lcom/app/orsozoxi/Manager;->access$100()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 279
    :try_start_1
    iget-object v1, p0, Lcom/app/orsozoxi/Manager$ButtonListener$1;->this$1:Lcom/app/orsozoxi/Manager$ButtonListener;

    iget-object v1, v1, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v1}, Lcom/app/orsozoxi/Manager;->access$600(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Manager$UpdateCardsHandler;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->sendEmptyMessage(I)Z

    .line 280
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    .line 283
    const-string v1, "E1"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
