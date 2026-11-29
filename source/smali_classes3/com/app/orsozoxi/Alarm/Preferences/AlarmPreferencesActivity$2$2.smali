.class Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;
.super Ljava/lang/Object;
.source "AlarmPreferencesActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

.field final synthetic val$alarmPreference:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

.field final synthetic val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->val$alarmPreference:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    iput-object p3, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 177
    sget-object p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$5;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->val$alarmPreference:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getKey()Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v0

    aget p1, p1, v0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_5

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    :cond_0
    move-object v1, p0

    goto/16 :goto_1

    .line 183
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->getAlarmTonePaths()[Ljava/lang/String;

    move-result-object v1

    aget-object p2, v1, p2

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTonePath(Ljava/lang/String;)V

    .line 184
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 185
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    if-nez p1, :cond_2

    .line 186
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    new-instance p2, Landroid/media/MediaPlayer;

    invoke-direct {p2}, Landroid/media/MediaPlayer;-><init>()V

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$102(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    goto :goto_0

    .line 188
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 189
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->stop()V

    .line 190
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 194
    :goto_0
    :try_start_0
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    const p2, 0x3e4ccccd    # 0.2f

    invoke-virtual {p1, p2, p2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 195
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object v1, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1, p2, v1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 196
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 197
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 198
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    .line 199
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 203
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$200(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/os/CountDownTimer;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 204
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$200(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/os/CountDownTimer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/CountDownTimer;->cancel()V

    .line 205
    :cond_4
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2$1;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/16 v2, 0xbb8

    const-wide/16 v4, 0xbb8

    move-object v1, p0

    :try_start_1
    invoke-direct/range {v0 .. v5}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2$1;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;JJ)V

    invoke-static {p1, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$202(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;Landroid/os/CountDownTimer;)Landroid/os/CountDownTimer;

    .line 221
    iget-object p1, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$200(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/os/CountDownTimer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move-object v1, p0

    .line 224
    :catch_1
    :try_start_2
    iget-object p1, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 225
    iget-object p1, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$100(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->stop()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :cond_5
    move-object v1, p0

    .line 179
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->values()[Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    move-result-object p1

    aget-object p1, p1, p2

    .line 180
    iget-object p2, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->setDifficulty(Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;)V

    .line 235
    :catch_2
    :cond_6
    :goto_1
    iget-object p1, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    iget-object p2, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p2

    iget-object v0, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->this$1:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;

    iget-object v0, v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {p1, p2, v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->setMathAlarm(Lcom/app/orsozoxi/Alarm/Alarm;Landroid/content/Context;)V

    .line 236
    iget-object p1, v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;->val$alarmPreferenceListAdapter:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->notifyDataSetChanged()V

    return-void
.end method
