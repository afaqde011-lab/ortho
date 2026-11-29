.class Lcom/app/orsozoxi/Katamaras$2;
.super Ljava/lang/Object;
.source "Katamaras.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Katamaras;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Katamaras;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Katamaras;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 165
    iput-object p1, p0, Lcom/app/orsozoxi/Katamaras$2;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 170
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$2;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-static {p1}, Lcom/app/orsozoxi/Katamaras;->access$100(Lcom/app/orsozoxi/Katamaras;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_0

    .line 172
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$2;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Katamaras;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f110005

    invoke-static {v0, v1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/Katamaras;->access$102(Lcom/app/orsozoxi/Katamaras;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/Katamaras;->access$102(Lcom/app/orsozoxi/Katamaras;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    .line 173
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$2;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Katamaras;->playSong()V

    .line 174
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$2;->this$0:Lcom/app/orsozoxi/Katamaras;

    iget-object p1, p1, Lcom/app/orsozoxi/Katamaras;->playmusic:Landroid/widget/Button;

    const v0, 0x7f0800ab

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void

    .line 178
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$2;->this$0:Lcom/app/orsozoxi/Katamaras;

    iget-object p1, p1, Lcom/app/orsozoxi/Katamaras;->playmusic:Landroid/widget/Button;

    const v0, 0x7f0800ad

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 179
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$2;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-static {p1}, Lcom/app/orsozoxi/Katamaras;->access$100(Lcom/app/orsozoxi/Katamaras;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    return-void
.end method
