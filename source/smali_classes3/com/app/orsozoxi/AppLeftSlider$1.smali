.class Lcom/app/orsozoxi/AppLeftSlider$1;
.super Landroidx/legacy/app/ActionBarDrawerToggle;
.source "AppLeftSlider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AppLeftSlider;->leftMenuSlider(Landroid/app/Activity;Landroid/os/Bundle;Landroid/view/View;Z)Lcom/app/orsozoxi/Views/MenuDateView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;III)V
    .locals 0

    .line 121
    invoke-direct/range {p0 .. p5}, Landroidx/legacy/app/ActionBarDrawerToggle;-><init>(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;III)V

    return-void
.end method


# virtual methods
.method public onDrawerClosed(Landroid/view/View;)V
    .locals 1

    .line 123
    invoke-static {}, Lcom/app/orsozoxi/AppLeftSlider;->access$100()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    invoke-static {}, Lcom/app/orsozoxi/AppLeftSlider;->access$000()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 125
    invoke-static {}, Lcom/app/orsozoxi/AppLeftSlider;->access$100()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->invalidateOptionsMenu()V

    return-void
.end method

.method public onDrawerOpened(Landroid/view/View;)V
    .locals 1

    .line 129
    invoke-static {}, Lcom/app/orsozoxi/AppLeftSlider;->access$100()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    const-string v0, "Orsozoxi"

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 131
    invoke-static {}, Lcom/app/orsozoxi/AppLeftSlider;->access$100()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->invalidateOptionsMenu()V

    return-void
.end method
