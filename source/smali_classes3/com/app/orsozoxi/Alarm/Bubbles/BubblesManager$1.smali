.class Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;
.super Ljava/lang/Object;
.source "BubblesManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 52
    check-cast p2, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;

    .line 53
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;->getService()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->access$002(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    .line 54
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->access$100(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;)V

    .line 55
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->access$202(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;Z)Z

    .line 56
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->access$300(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;)Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 57
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->access$300(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;)Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;->onInitialized()V

    :cond_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 63
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->access$202(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;Z)Z

    return-void
.end method
