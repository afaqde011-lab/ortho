.class Lcom/app/orsozoxi/AgpyaActivity$6;
.super Ljava/lang/Object;
.source "AgpyaActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AgpyaActivity;->manageData()V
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

    .line 531
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 535
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/AgpyaActivity;->checkinternet()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 536
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-instance p2, Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {p2, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    invoke-static {p1, p2}, Lcom/app/orsozoxi/AgpyaActivity;->access$902(Lcom/app/orsozoxi/AgpyaActivity;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    .line 537
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AgpyaActivity;->access$900(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/app/ProgressDialog;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v0, 0x7f12011f

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 538
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AgpyaActivity;->access$900(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/app/ProgressDialog;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 539
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AgpyaActivity;->access$900(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/app/ProgressDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->show()V

    .line 541
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AgpyaActivity;->access$1000(Lcom/app/orsozoxi/AgpyaActivity;)V

    return-void

    .line 543
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$6;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/AgpyaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f12030a

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 545
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
