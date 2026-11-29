.class Lcom/app/orsozoxi/AgpyaActivity$2;
.super Ljava/lang/Object;
.source "AgpyaActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AgpyaActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/AgpyaActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AgpyaActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 136
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$2;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 141
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$2;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AgpyaActivity;->access$100(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_0

    .line 143
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$2;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/AgpyaActivity;->playSong()V

    .line 144
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$2;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AgpyaActivity;->access$200(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/widget/Button;

    move-result-object p1

    const v0, 0x7f0800ab

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void

    .line 148
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$2;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AgpyaActivity;->access$200(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/widget/Button;

    move-result-object p1

    const v0, 0x7f0800ad

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 149
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$2;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AgpyaActivity;->access$100(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    return-void
.end method
