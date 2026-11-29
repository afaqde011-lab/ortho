.class Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2$1;
.super Ljava/lang/Object;
.source "MainActivity_psalmody_sanawy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 182
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2$1;->this$1:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 185
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2$1;->this$1:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    const-class v1, Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 186
    const-string/jumbo v0, "type"

    const-string v1, "agypa"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 187
    const-string v0, "index"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 188
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2$1;->this$1:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
