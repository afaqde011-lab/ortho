.class Lcom/app/orsozoxi/MainActivity_dallal$2$1;
.super Ljava/lang/Object;
.source "MainActivity_dallal.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_dallal$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_dallal$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal$2$1;->this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 143
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal$2$1;->this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_dallal$2;->this$0:Lcom/app/orsozoxi/MainActivity_dallal;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_dallal$2$1;->this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_dallal$2;->this$0:Lcom/app/orsozoxi/MainActivity_dallal;

    const-class v2, Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivity_dallal;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
