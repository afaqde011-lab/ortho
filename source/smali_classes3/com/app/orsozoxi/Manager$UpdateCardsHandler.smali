.class Lcom/app/orsozoxi/Manager$UpdateCardsHandler;
.super Landroid/os/Handler;
.source "Manager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Manager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "UpdateCardsHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Manager;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Manager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 297
    iput-object p1, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public checkCards()V
    .locals 3

    .line 307
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$300(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$400(Lcom/app/orsozoxi/Manager;)[[I

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v1}, Lcom/app/orsozoxi/Manager;->access$300(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v1

    iget v1, v1, Lcom/app/orsozoxi/Beans/Card;->x:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v1}, Lcom/app/orsozoxi/Manager;->access$300(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v1

    iget v1, v1, Lcom/app/orsozoxi/Beans/Card;->y:I

    aget v0, v0, v1

    iget-object v1, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v1}, Lcom/app/orsozoxi/Manager;->access$400(Lcom/app/orsozoxi/Manager;)[[I

    move-result-object v1

    iget-object v2, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v2}, Lcom/app/orsozoxi/Manager;->access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v2

    iget v2, v2, Lcom/app/orsozoxi/Beans/Card;->x:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v2}, Lcom/app/orsozoxi/Manager;->access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v2

    iget v2, v2, Lcom/app/orsozoxi/Beans/Card;->y:I

    aget v1, v1, v2

    if-ne v0, v1, :cond_1

    .line 313
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v0

    iget-object v0, v0, Lcom/app/orsozoxi/Beans/Card;->button:Landroid/widget/Button;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 314
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$300(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v0

    iget-object v0, v0, Lcom/app/orsozoxi/Beans/Card;->button:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 317
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$300(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v0

    iget-object v0, v0, Lcom/app/orsozoxi/Beans/Card;->button:Landroid/widget/Button;

    iget-object v1, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v1}, Lcom/app/orsozoxi/Manager;->access$700(Lcom/app/orsozoxi/Manager;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 318
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v0

    iget-object v0, v0, Lcom/app/orsozoxi/Beans/Card;->button:Landroid/widget/Button;

    iget-object v1, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v1}, Lcom/app/orsozoxi/Manager;->access$700(Lcom/app/orsozoxi/Manager;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 321
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Manager;->access$202(Lcom/app/orsozoxi/Manager;Lcom/app/orsozoxi/Beans/Card;)Lcom/app/orsozoxi/Beans/Card;

    .line 322
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Manager;->access$302(Lcom/app/orsozoxi/Manager;Lcom/app/orsozoxi/Beans/Card;)Lcom/app/orsozoxi/Beans/Card;

    :cond_2
    :goto_1
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 301
    invoke-static {}, Lcom/app/orsozoxi/Manager;->access$100()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 302
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;->checkCards()V

    .line 303
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
