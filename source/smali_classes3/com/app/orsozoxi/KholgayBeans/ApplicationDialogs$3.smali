.class Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs$3;
.super Landroid/app/ProgressDialog;
.source "ApplicationDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 141
    invoke-direct {p0, p1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 144
    invoke-super {p0, p1}, Landroid/app/ProgressDialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x102000b

    .line 145
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs$3;->findViewById(I)Landroid/view/View;

    return-void
.end method
