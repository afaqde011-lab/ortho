.class Lcom/app/orsozoxi/MainActivityRadio$8;
.super Ljava/lang/Object;
.source "MainActivityRadio.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivityRadio;->setListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivityRadio;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivityRadio;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 203
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$8;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 207
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$8;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivityRadio;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/Radio/Controls;->previousControl(Landroid/content/Context;)V

    return-void
.end method
