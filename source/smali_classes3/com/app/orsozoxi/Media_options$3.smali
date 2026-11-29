.class Lcom/app/orsozoxi/Media_options$3;
.super Ljava/lang/Object;
.source "Media_options.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Media_options;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Media_options;

.field final synthetic val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Media_options;Lcom/app/orsozoxi/Others/AlertDialogManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lcom/app/orsozoxi/Media_options$3;->this$0:Lcom/app/orsozoxi/Media_options;

    iput-object p2, p0, Lcom/app/orsozoxi/Media_options$3;->val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 61
    iget-object p1, p0, Lcom/app/orsozoxi/Media_options$3;->this$0:Lcom/app/orsozoxi/Media_options;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Media_options;->checkinternet()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 63
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 64
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Media_options$3;->this$0:Lcom/app/orsozoxi/Media_options;

    const-class v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 65
    iget-object v0, p0, Lcom/app/orsozoxi/Media_options$3;->this$0:Lcom/app/orsozoxi/Media_options;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Media_options;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 69
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Media_options$3;->this$0:Lcom/app/orsozoxi/Media_options;

    const-class v1, Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 70
    const-string/jumbo v0, "url"

    const-string v1, "https://www.youtube.com/channel/UCU6j31zEB-Bo-1vDWlQOF2g"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 71
    const-string v0, "preact"

    const-string/jumbo v1, "\u0642\u0646\u0627\u0629 \u0627\u0644\u064a\u0648\u062a\u064a\u0648\u0628"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 72
    const-string/jumbo v0, "type"

    const-string v1, "new"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 73
    iget-object v0, p0, Lcom/app/orsozoxi/Media_options$3;->this$0:Lcom/app/orsozoxi/Media_options;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Media_options;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 79
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/Media_options$3;->val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    iget-object v0, p0, Lcom/app/orsozoxi/Media_options$3;->this$0:Lcom/app/orsozoxi/Media_options;

    const v1, 0x7f1200df

    .line 80
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Media_options;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 79
    const-string v3, "No Internet Connection"

    invoke-virtual {p1, v0, v3, v1, v2}, Lcom/app/orsozoxi/Others/AlertDialogManager;->showAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method
