.class public Lcom/app/orsozoxi/Alarm/Services/FlyBitch$BubblesServiceBinder;
.super Landroid/os/Binder;
.source "FlyBitch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Services/FlyBitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BubblesServiceBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 492
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$BubblesServiceBinder;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lcom/app/orsozoxi/Alarm/Services/FlyBitch;
    .locals 1

    .line 494
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$BubblesServiceBinder;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    return-object v0
.end method
