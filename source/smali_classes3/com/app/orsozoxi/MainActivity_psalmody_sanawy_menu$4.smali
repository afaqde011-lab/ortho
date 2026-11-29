.class Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu$4;
.super Ljava/lang/Object;
.source "MainActivity_psalmody_sanawy_menu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu$4;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 85
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu$4;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu;

    const-class v1, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 86
    const-string/jumbo v0, "type"

    const-string/jumbo v1, "zoxlogies"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 87
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu$4;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
