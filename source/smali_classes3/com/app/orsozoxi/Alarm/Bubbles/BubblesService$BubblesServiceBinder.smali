.class public Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;
.super Landroid/os/Binder;
.source "BubblesService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BubblesServiceBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 154
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService$BubblesServiceBinder;->this$0:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesService;

    return-object v0
.end method
