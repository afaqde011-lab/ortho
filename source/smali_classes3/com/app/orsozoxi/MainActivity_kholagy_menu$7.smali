.class Lcom/app/orsozoxi/MainActivity_kholagy_menu$7;
.super Ljava/lang/Object;
.source "MainActivity_kholagy_menu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_kholagy_menu;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$7;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 130
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$7;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$7;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    const-class v2, Lcom/app/orsozoxi/KholagyShamasMenuActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
