.class Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;
.super Ljava/lang/Object;
.source "FlyBitch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

.field final synthetic val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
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

    .line 373
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 376
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$200(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 377
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$500(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Ljava/util/List;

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

    .line 378
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    if-ne v1, v2, :cond_0

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getId()I

    move-result v2

    iget-object v3, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-virtual {v3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getId()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 379
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->notifyBubbleRemoved()V

    .line 380
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$500(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 382
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$400(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/os/Vibrator;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 383
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$400(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 387
    :catch_0
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 390
    :try_start_1
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 395
    :catch_1
    :try_start_2
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_2
    return-void
.end method
