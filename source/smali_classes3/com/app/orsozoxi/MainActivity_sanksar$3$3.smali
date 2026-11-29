.class Lcom/app/orsozoxi/MainActivity_sanksar$3$3;
.super Ljava/lang/Object;
.source "MainActivity_sanksar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_sanksar$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 206
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$3;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 212
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$3;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const-class v1, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 213
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$3;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
