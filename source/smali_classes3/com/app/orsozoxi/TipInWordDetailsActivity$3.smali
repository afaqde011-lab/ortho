.class Lcom/app/orsozoxi/TipInWordDetailsActivity$3;
.super Ljava/lang/Object;
.source "TipInWordDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/TipInWordDetailsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/TipInWordDetailsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 221
    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$3;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 231
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$3;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    iget-object p1, p1, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link2:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 232
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$3;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$3;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    iget-object v1, v1, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link2:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
