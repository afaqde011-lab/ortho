.class public Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$Builder;
.super Ljava/lang/Object;
.source "BubblesManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private bubblesManager:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->access$400(Landroid/content/Context;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$Builder;->bubblesManager:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    return-void
.end method


# virtual methods
.method public build()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$Builder;->bubblesManager:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    return-object v0
.end method

.method public setInitializationCallback(Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$Builder;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$Builder;->bubblesManager:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    invoke-static {v0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->access$302(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;)Lcom/app/orsozoxi/Alarm/Bubbles/OnInitializedCallback;

    return-object p0
.end method

.method public setTrashLayout(I)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$Builder;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager$Builder;->bubblesManager:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;

    invoke-static {v0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;->access$502(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesManager;I)I

    return-object p0
.end method
