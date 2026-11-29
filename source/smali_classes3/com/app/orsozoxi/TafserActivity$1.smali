.class Lcom/app/orsozoxi/TafserActivity$1;
.super Ljava/lang/Object;
.source "TafserActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/TafserActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/TafserActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/TafserActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/app/orsozoxi/TafserActivity$1;->this$0:Lcom/app/orsozoxi/TafserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 53
    iget-object p1, p0, Lcom/app/orsozoxi/TafserActivity$1;->this$0:Lcom/app/orsozoxi/TafserActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/app/orsozoxi/TafserActivity$1;->this$0:Lcom/app/orsozoxi/TafserActivity;

    invoke-static {v1}, Lcom/app/orsozoxi/TafserActivity;->access$000(Lcom/app/orsozoxi/TafserActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/app/orsozoxi/TafserActivity$1;->this$0:Lcom/app/orsozoxi/TafserActivity;

    invoke-static {v1}, Lcom/app/orsozoxi/TafserActivity;->access$100(Lcom/app/orsozoxi/TafserActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
