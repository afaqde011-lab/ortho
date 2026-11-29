.class Lcom/app/orsozoxi/Radiooptions$2;
.super Ljava/lang/Object;
.source "Radiooptions.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Radiooptions;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Radiooptions;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Radiooptions;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/app/orsozoxi/Radiooptions$2;->this$0:Lcom/app/orsozoxi/Radiooptions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 60
    iget-object p1, p0, Lcom/app/orsozoxi/Radiooptions$2;->this$0:Lcom/app/orsozoxi/Radiooptions;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radiooptions;->checkinternet()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 61
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Radiooptions$2;->this$0:Lcom/app/orsozoxi/Radiooptions;

    const-class v1, Lcom/app/orsozoxi/SendEmailActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 63
    const-string v0, "email"

    const-string v1, "radio@orsozoxi.net"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 64
    const-string v0, "preact"

    const-string/jumbo v1, "\u0627\u0644\u0645\u0642\u062a\u0631\u062d\u0627\u062a"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 65
    iget-object v0, p0, Lcom/app/orsozoxi/Radiooptions$2;->this$0:Lcom/app/orsozoxi/Radiooptions;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Radiooptions;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 66
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Radiooptions$2;->this$0:Lcom/app/orsozoxi/Radiooptions;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radiooptions;->checkinternet()Z

    move-result p1

    if-nez p1, :cond_1

    .line 67
    new-instance p1, Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/AlertDialogManager;-><init>()V

    .line 68
    iget-object v0, p0, Lcom/app/orsozoxi/Radiooptions$2;->this$0:Lcom/app/orsozoxi/Radiooptions;

    const v1, 0x7f1200df

    .line 70
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Radiooptions;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 68
    const-string v3, "No Internet Connection"

    invoke-virtual {p1, v0, v3, v1, v2}, Lcom/app/orsozoxi/Others/AlertDialogManager;->showAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    :cond_1
    return-void
.end method
