.class Lcom/app/orsozoxi/Alarm/Services/FlyBitch$1;
.super Landroid/telephony/PhoneStateListener;
.source "FlyBitch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 144
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$1;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 149
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Incoming call: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$1;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 154
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$1;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 160
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Call State Idle"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$1;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 164
    :try_start_1
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$1;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    .line 171
    :catch_0
    :cond_2
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/telephony/PhoneStateListener;->onCallStateChanged(ILjava/lang/String;)V

    return-void
.end method
