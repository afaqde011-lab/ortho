.class Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$4;
.super Ljava/lang/Object;
.source "MainActivity_absalmodyaKiahk.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$4;->this$1:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 262
    invoke-static {}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$900()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$600()Z

    move-result p1

    if-nez p1, :cond_0

    .line 263
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$4;->this$1:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1200a4

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 265
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 266
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$4;->this$1:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$500(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 268
    :cond_0
    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$1002(Z)Z

    .line 269
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$4;->this$1:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$700(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    move-result-object p1

    invoke-static {}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$1000()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->setArabicCoptic(Z)V

    .line 270
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$4;->this$1:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$800(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)V

    return-void
.end method
