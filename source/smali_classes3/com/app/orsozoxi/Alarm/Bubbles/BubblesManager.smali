.class public Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;
.super Ljava/lang/Object;
.source "BubblesManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$Builder;
    }
.end annotation


# static fields
.field private static INSTANCE:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;


# instance fields
.field private bounded:Z

.field private bubbleServiceConnection:Landroid/content/ServiceConnection;

.field private bubblesService:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

.field private context:Landroid/content/Context;

.field private listener:Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;

.field private trashLayoutResourceId:I


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$1;-><init>(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bubbleServiceConnection:Landroid/content/ServiceConnection;

    .line 68
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$002(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bubblesService:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    return-object p1
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->configureBubblesService()V

    return-void
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bounded:Z

    return p1
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;)Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->listener:Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;

    return-object p0
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;)Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->listener:Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;

    return-object p1
.end method

.method static synthetic access$400(Landroid/content/Context;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;
    .locals 0

    .line 34
    invoke-static {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->getInstance(Landroid/content/Context;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$502(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;I)I
    .locals 0

    .line 34
    iput p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->trashLayoutResourceId:I

    return p1
.end method

.method private configureBubblesService()V
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bubblesService:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    iget v1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->trashLayoutResourceId:I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->addTrash(I)V

    return-void
.end method

.method private static getInstance(Landroid/content/Context;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;
    .locals 1

    .line 43
    sget-object v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->INSTANCE:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    if-nez v0, :cond_0

    .line 44
    new-instance v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->INSTANCE:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    .line 46
    :cond_0
    sget-object p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->INSTANCE:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    return-object p0
.end method


# virtual methods
.method public addBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;II)V
    .locals 1

    .line 86
    iget-boolean v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bounded:Z

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bubblesService:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->addBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;II)V

    :cond_0
    return-void
.end method

.method public initialize(Landroid/app/Activity;)V
    .locals 3

    .line 76
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    invoke-direct {v1, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bubbleServiceConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method public recycle()V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bubbleServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    return-void
.end method

.method public removeBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 1

    .line 92
    iget-boolean v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bounded:Z

    if-eqz v0, :cond_0

    .line 93
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->bubblesService:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;->removeBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    :cond_0
    return-void
.end method
