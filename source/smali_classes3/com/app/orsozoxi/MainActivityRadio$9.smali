.class Lcom/app/orsozoxi/MainActivityRadio$9;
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

    .line 210
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$9;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 213
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$9;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    const v0, 0x7f0904ba

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivityRadio;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 214
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p1, v0, :cond_0

    .line 217
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$9;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 218
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$9;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivityRadio;->stopService(Landroid/content/Intent;)Z

    return-void

    .line 221
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$9;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 222
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityRadio$9;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivityRadio;->stopService(Landroid/content/Intent;)Z

    return-void
.end method
