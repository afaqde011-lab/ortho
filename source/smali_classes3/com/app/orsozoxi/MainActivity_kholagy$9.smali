.class Lcom/app/orsozoxi/MainActivity_kholagy$9;
.super Ljava/lang/Object;
.source "MainActivity_kholagy.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

    .line 323
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 329
    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1602(Z)Z

    .line 330
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->access$1100(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    return-void
.end method
