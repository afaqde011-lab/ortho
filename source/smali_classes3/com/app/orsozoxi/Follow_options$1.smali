.class Lcom/app/orsozoxi/Follow_options$1;
.super Ljava/lang/Object;
.source "Follow_options.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Follow_options;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Follow_options;

.field final synthetic val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Follow_options;Lcom/app/orsozoxi/Others/AlertDialogManager;)V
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

    .line 27
    iput-object p1, p0, Lcom/app/orsozoxi/Follow_options$1;->this$0:Lcom/app/orsozoxi/Follow_options;

    iput-object p2, p0, Lcom/app/orsozoxi/Follow_options$1;->val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 32
    iget-object p1, p0, Lcom/app/orsozoxi/Follow_options$1;->this$0:Lcom/app/orsozoxi/Follow_options;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Follow_options;->checkinternet()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 34
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Follow_options$1;->this$0:Lcom/app/orsozoxi/Follow_options;

    const-class v1, Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 35
    const-string/jumbo v0, "url"

    const-string v1, "https://www.facebook.com/orsozoxi"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 36
    iget-object v0, p0, Lcom/app/orsozoxi/Follow_options$1;->this$0:Lcom/app/orsozoxi/Follow_options;

    const v1, 0x7f12045e

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Follow_options;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "preact"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 37
    const-string/jumbo v0, "type"

    const-string v1, "new"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 38
    iget-object v0, p0, Lcom/app/orsozoxi/Follow_options$1;->this$0:Lcom/app/orsozoxi/Follow_options;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Follow_options;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 43
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Follow_options$1;->val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    iget-object v0, p0, Lcom/app/orsozoxi/Follow_options$1;->this$0:Lcom/app/orsozoxi/Follow_options;

    const v1, 0x7f12030a

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Follow_options;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/app/orsozoxi/Follow_options$1;->this$0:Lcom/app/orsozoxi/Follow_options;

    const v3, 0x7f12019e

    .line 44
    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Follow_options;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 43
    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/app/orsozoxi/Others/AlertDialogManager;->showAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method
