.class Lcom/app/orsozoxi/MainActivityRadio$5;
.super Ljava/lang/Object;
.source "MainActivityRadio.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivityRadio;->setListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivityRadio;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivityRadio;)V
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
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 147
    const-string p1, "TAG"

    const-string v0, "TAG Tapped INOUT(IN)"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    const v0, 0x7f0904ba

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 149
    sput-boolean v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    .line 150
    sput v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_NUMBER:I

    .line 153
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    const-string v1, "quality"

    if-lt p1, v0, :cond_1

    .line 156
    const-class p1, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 164
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v2, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 165
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivityRadio;->access$000(Lcom/app/orsozoxi/MainActivityRadio;)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 166
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_0

    .line 169
    :cond_0
    sget-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 173
    :cond_1
    const-class p1, Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/Radio/UtilFunctions;->isServiceRunning(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 176
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v2, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 177
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivityRadio;->access$000(Lcom/app/orsozoxi/MainActivityRadio;)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 178
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivityRadio;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 180
    :cond_2
    sget-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    sget-object v0, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_CHANGE_HANDLER:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 185
    :goto_0
    invoke-static {}, Lcom/app/orsozoxi/MainActivityRadio;->updateUI()V

    .line 186
    invoke-static {}, Lcom/app/orsozoxi/MainActivityRadio;->changeButton()V

    .line 187
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$5;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/Radio/Controls;->playControl(Landroid/content/Context;)V

    return-void
.end method
