.class public Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;
.super Ljava/lang/Object;
.source "BubblesLayoutCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)V
    .locals 1

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->access$000()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    .line 127
    invoke-static {v0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->access$102(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;Landroid/app/Service;)Landroid/app/Service;

    return-void
.end method

.method public constructor <init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)V
    .locals 1

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->access$000()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    .line 132
    invoke-static {v0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->access$102(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;Landroid/app/Service;)Landroid/app/Service;

    return-void
.end method


# virtual methods
.method public build()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    return-object v0
.end method

.method public setTrashView(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    invoke-static {v0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->access$202(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;)Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    return-object p0
.end method

.method public setWindowManager(Landroid/view/WindowManager;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    invoke-static {v0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->access$302(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;Landroid/view/WindowManager;)Landroid/view/WindowManager;

    return-object p0
.end method
