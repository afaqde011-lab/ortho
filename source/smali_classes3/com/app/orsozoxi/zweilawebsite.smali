.class public Lcom/app/orsozoxi/zweilawebsite;
.super Lcom/app/orsozoxi/BaseActivity;
.source "zweilawebsite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/zweilawebsite$myWebClient;
    }
.end annotation


# instance fields
.field act:Ljava/lang/String;

.field private gestureDetector:Landroid/view/GestureDetector;

.field myWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lcom/app/orsozoxi/zweilawebsite;->act:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 44
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0182

    .line 45
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/zweilawebsite;->setContentView(I)V

    const p1, 0x7f0904be

    .line 48
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/zweilawebsite;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 50
    invoke-virtual {p0}, Lcom/app/orsozoxi/zweilawebsite;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const v0, 0x7f0900d4

    .line 52
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/zweilawebsite;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 53
    new-instance v1, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v1, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v2, 0x7f0c00bd

    .line 54
    invoke-virtual {v1, v2}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v2, 0x0

    .line 55
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 56
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v3, 0x7f090245

    .line 57
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/zweilawebsite;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView;

    .line 58
    new-instance v4, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v6, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v4, p0, p0, v5, v6}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 60
    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 61
    new-instance v3, Lcom/app/orsozoxi/zweilawebsite$1;

    invoke-direct {v3, p0, v1}, Lcom/app/orsozoxi/zweilawebsite$1;-><init>(Lcom/app/orsozoxi/zweilawebsite;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0904f6

    .line 74
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/zweilawebsite;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    .line 75
    invoke-virtual {p0}, Lcom/app/orsozoxi/zweilawebsite;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 77
    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 78
    iget-object v3, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {v3, v2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 79
    const-string/jumbo v3, "type"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 81
    const-string v4, "agenda"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const v5, 0x7f090232

    .line 83
    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/zweilawebsite;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    .line 85
    :cond_0
    const-string v5, "preact"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/zweilawebsite;->act:Ljava/lang/String;

    .line 86
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/zweilawebsite;->setTitle(Ljava/lang/CharSequence;)V

    .line 87
    iget-object v0, p0, Lcom/app/orsozoxi/zweilawebsite;->act:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    const-string p1, "new"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 90
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 91
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    new-instance v2, Lcom/app/orsozoxi/zweilawebsite$myWebClient;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/zweilawebsite$myWebClient;-><init>(Lcom/app/orsozoxi/zweilawebsite;)V

    invoke-virtual {p1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 92
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 93
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 94
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    .line 96
    :cond_1
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 98
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1, v2}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    .line 99
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1, v2}, Landroid/webkit/WebView;->setFocusable(Z)V

    .line 100
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    .line 101
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 102
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 103
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 104
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const p1, 0x7f090422

    .line 105
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/zweilawebsite;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    .line 107
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 108
    invoke-virtual {v1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 110
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/16 v4, 0x7e0

    move v5, v4

    move v4, v2

    :goto_0
    const/16 v6, 0x7ef

    if-ge v5, v6, :cond_3

    if-ne v1, v5, :cond_2

    move v2, v4

    :cond_2
    add-int/2addr v4, v0

    .line 120
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 122
    :cond_3
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0174

    invoke-direct {v0, p0, v1, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const v1, 0x1090009

    .line 124
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 125
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 126
    const-string/jumbo v0, "\u0627\u0644\u0623\u0639\u0648\u0627\u0645"

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 128
    new-instance v0, Lcom/app/orsozoxi/zweilawebsite$2;

    invoke-direct {v0, p0, v3}, Lcom/app/orsozoxi/zweilawebsite$2;-><init>(Lcom/app/orsozoxi/zweilawebsite;Ljava/util/ArrayList;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 144
    invoke-virtual {p1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    return-void

    .line 148
    :cond_4
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    .line 149
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 150
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 152
    iget-object p1, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 188
    iget-object v0, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearFormData()V

    .line 189
    iget-object v0, p0, Lcom/app/orsozoxi/zweilawebsite;->myWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 190
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method
