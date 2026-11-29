.class Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2$1;
.super Landroid/os/CountDownTimer;
.source "AlarmPreferencesActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 205
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2$1;->this$2:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 214
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2$1;->this$2:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;

    iget-object v0, v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object v0, v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 215
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2$1;->this$2:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;

    iget-object v0, v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object v0, v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method
