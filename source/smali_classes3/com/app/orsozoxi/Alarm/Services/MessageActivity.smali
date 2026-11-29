.class public Lcom/app/orsozoxi/Alarm/Services/MessageActivity;
.super Landroid/app/Activity;
.source "MessageActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 17
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0042

    .line 18
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/MessageActivity;->setContentView(I)V

    const/4 p1, 0x0

    .line 19
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/MessageActivity;->setFinishOnTouchOutside(Z)V

    const/4 p1, 0x1

    .line 21
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/MessageActivity;->requestWindowFeature(I)Z

    .line 22
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/MessageActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 23
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/MessageActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 25
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/MessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "id"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const v0, 0x7f0904c5

    .line 27
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/MessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 28
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ID+"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
