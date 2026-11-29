.class Lcom/app/orsozoxi/MainActivity_kholagy$6;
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

    .line 265
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$6;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 271
    invoke-static {}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1000()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1400()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1500()Z

    move-result p1

    if-nez p1, :cond_0

    .line 272
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$6;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1200a4

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 274
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 275
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$6;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$700(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 277
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$6;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$800(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$6;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1200(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-nez p1, :cond_1

    .line 279
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$6;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$700(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 282
    :cond_1
    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1302(Z)Z

    .line 283
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$6;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1100(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    return-void
.end method
