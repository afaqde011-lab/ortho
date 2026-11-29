.class Lcom/app/orsozoxi/SagdaActivity$4;
.super Ljava/lang/Object;
.source "SagdaActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SagdaActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/SagdaActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SagdaActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 203
    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$4;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 209
    invoke-static {}, Lcom/app/orsozoxi/SagdaActivity;->access$700()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/app/orsozoxi/SagdaActivity;->access$1100()Z

    move-result p1

    if-nez p1, :cond_0

    .line 210
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$4;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/SagdaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1200a4

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 212
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 213
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$4;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SagdaActivity;->access$500(Lcom/app/orsozoxi/SagdaActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 215
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$4;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SagdaActivity;->access$600(Lcom/app/orsozoxi/SagdaActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$4;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SagdaActivity;->access$900(Lcom/app/orsozoxi/SagdaActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-nez p1, :cond_1

    .line 217
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$4;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SagdaActivity;->access$500(Lcom/app/orsozoxi/SagdaActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 220
    :cond_1
    invoke-static {p2}, Lcom/app/orsozoxi/SagdaActivity;->access$1002(Z)Z

    .line 221
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$4;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SagdaActivity;->access$800(Lcom/app/orsozoxi/SagdaActivity;)V

    return-void
.end method
