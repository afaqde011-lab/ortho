.class public Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$BubblesServiceBinder;
.super Landroid/os/Binder;
.source "FlyBitchJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BubblesServiceBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$BubblesServiceBinder;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$BubblesServiceBinder;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    return-object v0
.end method
