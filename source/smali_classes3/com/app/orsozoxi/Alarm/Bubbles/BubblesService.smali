.class public Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;
.super Landroid/app/Service;
.source "BubblesService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;
    }
.end annotation


# instance fields
.field private binder:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;

.field private bubbles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;",
            ">;"
        }
    .end annotation
.end field

.field private bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

.field private layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 43
    new-instance v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;-><init>(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->binder:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubbles:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)Landroid/view/WindowManager;
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubbles:Ljava/util/List;

    return-object p0
.end method

.method private addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V
    .locals 2

    .line 115
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$2;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$2;-><init>(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private buildLayoutParamsForBubble(II)Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 124
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x8

    const/4 v5, -0x2

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0x7d2

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v1, 0x800033

    .line 130
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 131
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 132
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object v0
.end method

.method private buildLayoutParamsForTrash()Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 139
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x8

    const/4 v5, -0x2

    const/4 v1, -0x1

    const/4 v2, -0x1

    const/16 v3, 0x7d6

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/4 v1, 0x0

    .line 145
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 146
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object v0
.end method

.method private getWindowManager()Landroid/view/WindowManager;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->windowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    .line 81
    const-string/jumbo v0, "window"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->windowManager:Landroid/view/WindowManager;

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->windowManager:Landroid/view/WindowManager;

    return-object v0
.end method

.method private initializeLayoutCoordinator()V
    .locals 0

    return-void
.end method

.method private recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 2

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$1;-><init>(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public addBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;II)V
    .locals 0

    .line 87
    invoke-direct {p0, p2, p3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->buildLayoutParamsForBubble(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    .line 88
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setWindowManager(Landroid/view/WindowManager;)V

    .line 89
    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setViewParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 90
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setLayoutCoordinator(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;)V

    .line 91
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubbles:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V

    return-void
.end method

.method addTrash(I)V
    .locals 3

    if-eqz p1, :cond_0

    .line 97
    new-instance v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    .line 98
    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->windowManager:Landroid/view/WindowManager;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setWindowManager(Landroid/view/WindowManager;)V

    .line 99
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->buildLayoutParamsForTrash()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setViewParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 100
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setVisibility(I)V

    .line 101
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 102
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V

    .line 103
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->initializeLayoutCoordinator()V

    :cond_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 51
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->binder:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;

    return-object p1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubbles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    .line 57
    invoke-direct {p0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    goto :goto_0

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->bubbles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 60
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public removeBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 0

    .line 151
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    return-void
.end method
