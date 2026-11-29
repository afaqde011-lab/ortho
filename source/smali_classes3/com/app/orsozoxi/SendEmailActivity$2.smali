.class Lcom/app/orsozoxi/SendEmailActivity$2;
.super Ljava/lang/Object;
.source "SendEmailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SendEmailActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/SendEmailActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SendEmailActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 70
    iput-object p1, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 75
    iget-object p1, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    iget-object p1, p1, Lcom/app/orsozoxi/SendEmailActivity;->type:Ljava/lang/String;

    .line 76
    iget-object v0, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/SendEmailActivity;->textSubject:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 77
    iget-object v1, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    iget-object v1, v1, Lcom/app/orsozoxi/SendEmailActivity;->textMessage:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 79
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 80
    const-string v3, "android.intent.extra.EMAIL"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 83
    const-string p1, "android.intent.extra.SUBJECT"

    invoke-virtual {v2, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 84
    const-string p1, "android.intent.extra.TEXT"

    invoke-virtual {v2, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 87
    const-string p1, "message/rfc822"

    invoke-virtual {v2, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 89
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 93
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    iget-object v1, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    invoke-virtual {v1}, Lcom/app/orsozoxi/SendEmailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 98
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v0, :cond_0

    .line 100
    iget-object p1, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    const-string v0, "Choose an Email client :"

    invoke-static {v2, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/SendEmailActivity;->startActivity(Landroid/content/Intent;)V

    .line 101
    iget-object p1, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/SendEmailActivity;->finish()V

    return-void

    .line 105
    :cond_0
    new-instance v0, Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/AlertDialogManager;-><init>()V

    .line 106
    iget-object v1, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    const-string v2, "You don\'t have internet connection."

    .line 107
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 106
    const-string v3, "No Internet Connection"

    invoke-virtual {v0, v1, v3, v2, p1}, Lcom/app/orsozoxi/Others/AlertDialogManager;->showAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 108
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    const-class v1, Lcom/app/orsozoxi/MainActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 109
    iget-object v0, p0, Lcom/app/orsozoxi/SendEmailActivity$2;->this$0:Lcom/app/orsozoxi/SendEmailActivity;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/SendEmailActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
