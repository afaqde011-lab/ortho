.class Lcom/app/orsozoxi/gawhara_options$1;
.super Ljava/lang/Object;
.source "gawhara_options.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/gawhara_options;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/gawhara_options;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/gawhara_options;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 22
    iput-object p1, p0, Lcom/app/orsozoxi/gawhara_options$1;->this$0:Lcom/app/orsozoxi/gawhara_options;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 27
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 28
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/gawhara_options$1;->this$0:Lcom/app/orsozoxi/gawhara_options;

    const-class v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 29
    const-string v0, "isHistory"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 30
    iget-object v0, p0, Lcom/app/orsozoxi/gawhara_options$1;->this$0:Lcom/app/orsozoxi/gawhara_options;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/gawhara_options;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 34
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/gawhara_options$1;->this$0:Lcom/app/orsozoxi/gawhara_options;

    const-class v1, Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 35
    const-string/jumbo v0, "url"

    const-string v1, "https://www.youtube.com/channel/UCAga3fiKOaUy0xVAl2f856Q"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 36
    const-string v0, "preact"

    const-string/jumbo v1, "\u0628\u0631\u0646\u0627\u0645\u062c H120"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 37
    const-string/jumbo v0, "type"

    const-string v1, "new"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 38
    iget-object v0, p0, Lcom/app/orsozoxi/gawhara_options$1;->this$0:Lcom/app/orsozoxi/gawhara_options;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/gawhara_options;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
