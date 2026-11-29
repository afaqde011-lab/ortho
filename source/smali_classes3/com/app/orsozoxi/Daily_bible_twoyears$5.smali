.class Lcom/app/orsozoxi/Daily_bible_twoyears$5;
.super Ljava/lang/Object;
.source "Daily_bible_twoyears.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Daily_bible_twoyears;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 327
    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$5;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 332
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$5;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    iget-object p1, p1, Lcom/app/orsozoxi/Daily_bible_twoyears;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_0

    .line 334
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$5;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f110005

    invoke-static {v0, v1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p1, Lcom/app/orsozoxi/Daily_bible_twoyears;->mp:Landroid/media/MediaPlayer;

    iput-object v0, p1, Lcom/app/orsozoxi/Daily_bible_twoyears;->mp:Landroid/media/MediaPlayer;

    .line 335
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$5;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->playSong()V

    .line 336
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$5;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    iget-object p1, p1, Lcom/app/orsozoxi/Daily_bible_twoyears;->playmusic:Landroid/widget/Button;

    const v0, 0x7f0800ab

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void

    .line 340
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$5;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    iget-object p1, p1, Lcom/app/orsozoxi/Daily_bible_twoyears;->playmusic:Landroid/widget/Button;

    const v0, 0x7f0800ad

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 341
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$5;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    iget-object p1, p1, Lcom/app/orsozoxi/Daily_bible_twoyears;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->stop()V

    return-void
.end method
