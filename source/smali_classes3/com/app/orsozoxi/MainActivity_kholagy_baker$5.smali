.class Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;
.super Ljava/lang/Object;
.source "MainActivity_kholagy_baker.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_kholagy_baker;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V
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
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 240
    invoke-static {}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1000()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1400()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1500()Z

    move-result p1

    if-nez p1, :cond_0

    .line 241
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1200a4

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 243
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 244
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$700(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 246
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$800(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1200(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-nez p1, :cond_1

    .line 248
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$700(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 251
    :cond_1
    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1302(Z)Z

    .line 252
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1100(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    return-void
.end method
