.class public Lcom/app/orsozoxi/Fragments/ScheduleFragment;
.super Landroidx/fragment/app/Fragment;
.source "ScheduleFragment.java"


# instance fields
.field private rootView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Fragments/ScheduleFragment;)Landroid/view/View;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/app/orsozoxi/Fragments/ScheduleFragment;->rootView:Landroid/view/View;

    return-object p0
.end method

.method private initView()V
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/ScheduleFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0904e3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    const/4 v1, 0x0

    .line 64
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 65
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    .line 66
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 67
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 68
    const-string v1, "https://orsozoxi.net/radio/radio_sch.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 75
    new-instance v1, Lcom/app/orsozoxi/Fragments/ScheduleFragment$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/ScheduleFragment$1;-><init>(Lcom/app/orsozoxi/Fragments/ScheduleFragment;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c00a7

    const/4 v0, 0x0

    .line 33
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Fragments/ScheduleFragment;->rootView:Landroid/view/View;

    .line 36
    const-string p1, "radio_hash"

    const-string p2, "onCreate"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/ScheduleFragment;->rootView:Landroid/view/View;

    return-object p1
.end method

.method public onResume()V
    .locals 2

    .line 43
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 45
    const-string v0, "radio_hash"

    const-string v1, "onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/ScheduleFragment;->initView()V

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 2

    .line 52
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V

    .line 53
    const-string v0, "isVisibleToUser"

    const-string v1, "radio_hash"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 56
    const-string p1, "isVisibleToUser true"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/ScheduleFragment;->initView()V

    :cond_0
    return-void
.end method
