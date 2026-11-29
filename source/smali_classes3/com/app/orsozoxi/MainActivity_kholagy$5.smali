.class Lcom/app/orsozoxi/MainActivity_kholagy$5;
.super Ljava/lang/Object;
.source "MainActivity_kholagy.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_kholagy;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_kholagy;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 234
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 240
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$400(Lcom/app/orsozoxi/MainActivity_kholagy;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$500(Lcom/app/orsozoxi/MainActivity_kholagy;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$600(Lcom/app/orsozoxi/MainActivity_kholagy;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$700(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$800(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    .line 241
    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$900(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_0

    .line 243
    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1002(Z)Z

    .line 244
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1100(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    return-void

    .line 246
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$800(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$700(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-nez p1, :cond_1

    .line 248
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1200(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 250
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$700(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$800(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_2

    .line 252
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1200(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 254
    :cond_2
    invoke-static {}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1300()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1400()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1500()Z

    move-result p1

    if-nez p1, :cond_3

    .line 255
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1200a4

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 257
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 258
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1200(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 260
    :cond_3
    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1002(Z)Z

    .line 261
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1100(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    return-void
.end method
