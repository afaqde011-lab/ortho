.class public Lcom/app/orsozoxi/Others/AlertDialogManager;
.super Ljava/lang/Object;
.source "AlertDialogManager.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public showAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1

    .line 21
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 24
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 27
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_1

    .line 31
    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    const p2, 0x7f080385

    goto :goto_0

    :cond_0
    const p2, 0x7f080120

    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setIcon(I)V

    .line 34
    :cond_1
    new-instance p2, Lcom/app/orsozoxi/Others/AlertDialogManager$1;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/Others/AlertDialogManager$1;-><init>(Lcom/app/orsozoxi/Others/AlertDialogManager;)V

    const-string p3, "OK"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog;->setButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 40
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
