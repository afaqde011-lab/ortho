.class Lcom/app/orsozoxi/Daily_bible$4;
.super Ljava/lang/Object;
.source "Daily_bible.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Daily_bible;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Daily_bible;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Daily_bible;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 311
    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible$4;->this$0:Lcom/app/orsozoxi/Daily_bible;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 316
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible$4;->this$0:Lcom/app/orsozoxi/Daily_bible;

    iget-object p1, p1, Lcom/app/orsozoxi/Daily_bible;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_0

    .line 318
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible$4;->this$0:Lcom/app/orsozoxi/Daily_bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Daily_bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f110005

    invoke-static {v0, v1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p1, Lcom/app/orsozoxi/Daily_bible;->mp:Landroid/media/MediaPlayer;

    iput-object v0, p1, Lcom/app/orsozoxi/Daily_bible;->mp:Landroid/media/MediaPlayer;

    .line 319
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible$4;->this$0:Lcom/app/orsozoxi/Daily_bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Daily_bible;->playSong()V

    .line 320
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible$4;->this$0:Lcom/app/orsozoxi/Daily_bible;

    iget-object p1, p1, Lcom/app/orsozoxi/Daily_bible;->playmusic:Landroid/widget/Button;

    const v0, 0x7f0800ab

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void

    .line 324
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible$4;->this$0:Lcom/app/orsozoxi/Daily_bible;

    iget-object p1, p1, Lcom/app/orsozoxi/Daily_bible;->playmusic:Landroid/widget/Button;

    const v0, 0x7f0800ad

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 325
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible$4;->this$0:Lcom/app/orsozoxi/Daily_bible;

    iget-object p1, p1, Lcom/app/orsozoxi/Daily_bible;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    return-void
.end method
