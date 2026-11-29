.class Lcom/app/orsozoxi/Radio/AudioPlayerActivity$2;
.super Ljava/lang/Object;
.source "AudioPlayerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->setListeners()V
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

    .line 60
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$2;->this$0:Lcom/app/orsozoxi/Radio/AudioPlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 63
    iget-object p1, p0, Lcom/app/orsozoxi/Radio/AudioPlayerActivity$2;->this$0:Lcom/app/orsozoxi/Radio/AudioPlayerActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/AudioPlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/Radio/Controls;->previousControl(Landroid/content/Context;)V

    return-void
.end method
