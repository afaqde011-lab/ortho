.class Lcom/app/orsozoxi/MainActivity_Bible$8;
.super Ljava/lang/Object;
.source "MainActivity_Bible.java"

# interfaces
.implements Lcom/huawei/hms/audiokit/player/callback/HwAudioConfigCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_Bible;->createHwAudioManager()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_Bible;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_Bible;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2060
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$8;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 2

    .line 2081
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "init err:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Orso"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSuccess(Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;)V
    .locals 6

    .line 2065
    const-string v0, "Orso"

    :try_start_0
    const-string v1, "createHwAudioManager onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2067
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$8;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-interface {p1}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getPlayerManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$2202(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;)Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    .line 2069
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$8;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-interface {p1}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getConfigManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$2302(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;)Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;

    .line 2071
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$8;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-interface {p1}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;->getQueueManager()Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$2402(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;)Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;

    .line 2073
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$8;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$2300(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/Others/SubINotificationFactory;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$8;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Landroid/app/Application;

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$8;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v5, 0x7f0900c5

    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    invoke-direct {v2, v3, p1, v4}, Lcom/app/orsozoxi/Others/SubINotificationFactory;-><init>(Landroid/app/Application;Lcom/huawei/hms/audiokit/player/manager/HwAudioManager;Landroid/widget/Button;)V

    invoke-virtual {v1, v2}, Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;->setNotificationFactory(Lcom/huawei/hms/audiokit/player/manager/INotificationFactory;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 2076
    :catch_0
    const-string p1, "player init fail"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
