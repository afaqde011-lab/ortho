.class public Lcom/app/orsozoxi/MainActivity_About;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_About.java"


# instance fields
.field private myWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 21
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 22
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_About;->requestWindowFeature(I)Z

    const v0, 0x7f0c001c

    .line 23
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_About;->setContentView(I)V

    .line 24
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_About;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 25
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v0, 0x7f0900ba

    .line 26
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_About;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_About$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_About$1;-><init>(Lcom/app/orsozoxi/MainActivity_About;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09050b

    .line 34
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_About;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_About;->myWebView:Landroid/webkit/WebView;

    .line 38
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 39
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 42
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_About;->myWebView:Landroid/webkit/WebView;

    const-string v0, "file:///android_asset/about.htm"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
