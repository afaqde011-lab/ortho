.class Lcom/app/orsozoxi/MainActivity_kholagy$3;
.super Ljava/lang/Object;
.source "MainActivity_kholagy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 170
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 175
    new-instance p1, Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;

    invoke-direct {p1}, Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;-><init>()V

    .line 176
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$100(Lcom/app/orsozoxi/MainActivity_kholagy;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "basely"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, ".xls"

    const/4 v3, 0x4

    const/4 v4, 0x0

    const-string/jumbo v5, "type"

    const-string v6, "gergory"

    if-eqz v0, :cond_0

    .line 177
    invoke-virtual {p1, v6}, Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;->setConverttoType(Ljava/lang/String;)V

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$200(Lcom/app/orsozoxi/MainActivity_kholagy;)Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    iget-object v7, v7, Lcom/app/orsozoxi/MainActivity_kholagy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v7}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v7

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;->setFilename(Ljava/lang/String;)V

    .line 179
    invoke-static {p1}, Lcom/app/orsozoxi/app;->setKholagyConvert(Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;)V

    .line 181
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    const-class v1, Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 182
    invoke-virtual {p1, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 183
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->startActivity(Landroid/content/Intent;)V

    .line 184
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->finish()V

    return-void

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$100(Lcom/app/orsozoxi/MainActivity_kholagy;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 187
    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;->setConverttoType(Ljava/lang/String;)V

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {v6}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$200(Lcom/app/orsozoxi/MainActivity_kholagy;)Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v6

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    iget-object v7, v7, Lcom/app/orsozoxi/MainActivity_kholagy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v7}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v6}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;->setFilename(Ljava/lang/String;)V

    .line 189
    invoke-static {p1}, Lcom/app/orsozoxi/app;->setKholagyConvert(Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;)V

    .line 191
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    const-class v2, Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 192
    invoke-virtual {p1, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 193
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->startActivity(Landroid/content/Intent;)V

    .line 194
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->finish()V

    return-void

    .line 196
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$100(Lcom/app/orsozoxi/MainActivity_kholagy;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "hamal"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 199
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    const-class v1, Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 200
    const-string v0, "agypa"

    invoke-virtual {p1, v5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 201
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->startActivity(Landroid/content/Intent;)V

    :cond_2
    return-void
.end method
