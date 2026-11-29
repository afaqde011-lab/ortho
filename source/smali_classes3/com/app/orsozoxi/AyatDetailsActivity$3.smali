.class Lcom/app/orsozoxi/AyatDetailsActivity$3;
.super Ljava/lang/Object;
.source "AyatDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AyatDetailsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/AyatDetailsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AyatDetailsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity$3;->this$0:Lcom/app/orsozoxi/AyatDetailsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 158
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity$3;->this$0:Lcom/app/orsozoxi/AyatDetailsActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/app/orsozoxi/AyatDetailsActivity$3;->this$0:Lcom/app/orsozoxi/AyatDetailsActivity;

    iget-object v1, v1, Lcom/app/orsozoxi/AyatDetailsActivity;->link2:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/AyatDetailsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
