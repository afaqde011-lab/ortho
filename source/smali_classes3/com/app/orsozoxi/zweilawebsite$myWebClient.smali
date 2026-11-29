.class public Lcom/app/orsozoxi/zweilawebsite$myWebClient;
.super Landroid/webkit/WebViewClient;
.source "zweilawebsite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/zweilawebsite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "myWebClient"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/zweilawebsite;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/zweilawebsite;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 157
    iput-object p1, p0, Lcom/app/orsozoxi/zweilawebsite$myWebClient;->this$0:Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 177
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 179
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite$myWebClient;->this$0:Lcom/app/orsozoxi/zweilawebsite;

    const p2, 0x7f09037f

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/zweilawebsite;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 162
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    .line 169
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
