.class Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;
.super Ljava/lang/Object;
.source "FlyBitchJobService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

.field final synthetic val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 399
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 402
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->access$100(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 403
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->access$500(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    .line 404
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    if-ne v1, v2, :cond_0

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getId()I

    move-result v2

    iget-object v3, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-virtual {v3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getId()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 405
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->notifyBubbleRemoved()V

    .line 406
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->access$500(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 408
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->access$300(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/os/Vibrator;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 409
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->access$300(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 413
    :catch_0
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->access$400(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 416
    :try_start_1
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->access$400(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 421
    :catch_1
    :try_start_2
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->access$400(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_2
    return-void
.end method
