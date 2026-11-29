.class Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;
.super Ljava/lang/Object;
.source "MainActivity_kholagy_menu.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_kholagy_menu;->manageData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 247
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->checkinternet()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 248
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    new-instance p2, Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-direct {p2, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    invoke-static {p1, p2}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->access$102(Lcom/app/orsozoxi/MainActivity_kholagy_menu;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    .line 249
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->access$100(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)Landroid/app/ProgressDialog;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    const v0, 0x7f12011f

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 250
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->access$100(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)Landroid/app/ProgressDialog;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 251
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->access$100(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)Landroid/app/ProgressDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->show()V

    .line 253
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->access$200(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    return-void

    .line 255
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f12030a

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 257
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
