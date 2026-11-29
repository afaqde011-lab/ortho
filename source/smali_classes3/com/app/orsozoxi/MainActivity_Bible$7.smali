.class Lcom/app/orsozoxi/MainActivity_Bible$7;
.super Ljava/lang/Object;
.source "MainActivity_Bible.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_Bible;->getLink()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_Bible;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_Bible;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1982
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$7;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 1986
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$7;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->backPressed:Z

    if-nez p1, :cond_0

    .line 1987
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$7;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1700(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 1988
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$7;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v0, 0x7f09037d

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
