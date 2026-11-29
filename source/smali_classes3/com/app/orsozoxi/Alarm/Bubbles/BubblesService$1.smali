.class Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;
.super Ljava/lang/Object;
.source "BubblesService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

.field final synthetic val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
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

    .line 64
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 67
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->access$000(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 68
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->access$100(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    .line 69
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;->val$bubble:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    if-ne v1, v2, :cond_0

    .line 70
    invoke-virtual {v2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->notifyBubbleRemoved()V

    .line 71
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->access$100(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method
