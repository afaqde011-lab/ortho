.class Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$2;
.super Ljava/lang/Object;
.source "BubblesService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

.field final synthetic val$view:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V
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

    .line 115
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$2;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$2;->val$view:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$2;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->access$000(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$2;->val$view:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
