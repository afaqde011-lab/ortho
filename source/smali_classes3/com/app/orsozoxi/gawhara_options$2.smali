.class Lcom/app/orsozoxi/gawhara_options$2;
.super Ljava/lang/Object;
.source "gawhara_options.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/gawhara_options;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/gawhara_options;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/gawhara_options;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/gawhara_options$2;->this$0:Lcom/app/orsozoxi/gawhara_options;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 48
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/gawhara_options$2;->this$0:Lcom/app/orsozoxi/gawhara_options;

    const-class v1, Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 49
    const-string/jumbo v0, "type"

    const-string/jumbo v1, "taks"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 50
    iget-object v0, p0, Lcom/app/orsozoxi/gawhara_options$2;->this$0:Lcom/app/orsozoxi/gawhara_options;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/gawhara_options;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
