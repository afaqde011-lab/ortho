.class Lcom/app/orsozoxi/MainActivity_dallal$3;
.super Ljava/lang/Object;
.source "MainActivity_dallal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_dallal;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_dallal;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_dallal;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 913
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal$3;->this$0:Lcom/app/orsozoxi/MainActivity_dallal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 915
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal$3;->this$0:Lcom/app/orsozoxi/MainActivity_dallal;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_dallal;->access$400(Lcom/app/orsozoxi/MainActivity_dallal;)Lcom/app/orsozoxi/Adapters/DallalAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DallalAdapter;->notifyDataSetChanged()V

    .line 916
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal$3;->this$0:Lcom/app/orsozoxi/MainActivity_dallal;

    invoke-static {v0}, Lcom/app/orsozoxi/AppLeftSlider;->setCurrentActivity(Landroid/app/Activity;)V

    return-void
.end method
