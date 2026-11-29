.class public Lcom/app/orsozoxi/BaseActivity;
.super Lcom/app/orsozoxi/BaseEdgeToEdgeActivity;
.source "BaseActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseEdgeToEdgeActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 11
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseEdgeToEdgeActivity;->onCreate(Landroid/os/Bundle;)V

    .line 15
    invoke-virtual {p0}, Lcom/app/orsozoxi/BaseActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 18
    const-string p1, "en"

    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->updateLanguage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
