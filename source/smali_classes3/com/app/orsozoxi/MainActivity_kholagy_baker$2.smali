.class Lcom/app/orsozoxi/MainActivity_kholagy_baker$2;
.super Ljava/lang/Object;
.source "MainActivity_kholagy_baker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_kholagy_baker;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$2;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 153
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$2;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    const/16 v0, 0x3e7

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->showDialog(I)V

    return-void
.end method
