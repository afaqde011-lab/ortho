.class Lcom/app/orsozoxi/Radio/AudioPlayerActivity$1;
.super Landroid/os/Handler;
.source "AudioPlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Radio/AudioPlayerActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Radio/AudioPlayerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 48
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$1;->this$0:Lcom/app/orsozoxi/Radio/AudioPlayerActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 51
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Integer;

    .line 52
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$1;->this$0:Lcom/app/orsozoxi/Radio/AudioPlayerActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textBufferDuration:Landroid/widget/TextView;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lcom/app/orsozoxi/Radio/UtilFunctions;->getDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$1;->this$0:Lcom/app/orsozoxi/Radio/AudioPlayerActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->textDuration:Landroid/widget/TextView;

    const/4 v1, 0x1

    aget-object v1, p1, v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lcom/app/orsozoxi/Radio/UtilFunctions;->getDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$1;->this$0:Lcom/app/orsozoxi/Radio/AudioPlayerActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x2

    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
