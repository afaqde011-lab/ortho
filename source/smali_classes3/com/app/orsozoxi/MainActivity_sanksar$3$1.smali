.class Lcom/app/orsozoxi/MainActivity_sanksar$3$1;
.super Ljava/lang/Object;
.source "MainActivity_sanksar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_sanksar$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 151
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$200(Lcom/app/orsozoxi/MainActivity_sanksar;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_0

    .line 153
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f110005

    invoke-static {v1, v2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$202(Lcom/app/orsozoxi/MainActivity_sanksar;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$202(Lcom/app/orsozoxi/MainActivity_sanksar;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    .line 154
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->playSong()V

    .line 155
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$300(Lcom/app/orsozoxi/MainActivity_sanksar;)Landroid/widget/Button;

    move-result-object p1

    const v0, 0x7f0800ab

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void

    .line 159
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$300(Lcom/app/orsozoxi/MainActivity_sanksar;)Landroid/widget/Button;

    move-result-object p1

    const v0, 0x7f0800ad

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 160
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$200(Lcom/app/orsozoxi/MainActivity_sanksar;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    return-void
.end method
