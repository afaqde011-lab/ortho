.class public Lcom/app/orsozoxi/MainActivityGCM;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivityGCM.java"


# static fields
.field public static email:Ljava/lang/String;

.field public static name:Ljava/lang/String;


# instance fields
.field alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

.field cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

.field lblMessage:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 29
    new-instance v0, Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/AlertDialogManager;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivityGCM;->alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    return-void
.end method


# virtual methods
.method public isGooglePlayServicesAvailable(Landroid/app/Activity;)Z
    .locals 1

    .line 102
    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v0

    .line 103
    invoke-virtual {v0, p1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 38
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0031

    .line 39
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivityGCM;->setContentView(I)V

    const p1, 0x7f090228

    .line 40
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivityGCM;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivityGCM;->lblMessage:Landroid/webkit/WebView;

    .line 41
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivityGCM;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 42
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 44
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p0}, Lcom/app/orsozoxi/MainActivityGCM;->isGooglePlayServicesAvailable(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    invoke-static {p0}, Lcom/app/orsozoxi/Orsozoxi;->activateFireBase(Landroid/content/Context;)V

    :cond_0
    const v0, 0x7f090318

    .line 50
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivityGCM;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 51
    new-instance v1, Lcom/app/orsozoxi/MainActivityGCM$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivityGCM$1;-><init>(Lcom/app/orsozoxi/MainActivityGCM;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivityGCM;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const v1, 0x7f0901f1

    .line 64
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivityGCM;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 65
    const-string v2, "name"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/app/orsozoxi/MainActivityGCM;->name:Ljava/lang/String;

    .line 66
    const-string v2, "email"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/app/orsozoxi/MainActivityGCM;->email:Ljava/lang/String;

    .line 67
    const-string v2, "image"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 68
    sget-object v2, Lcom/app/orsozoxi/MainActivityGCM;->email:Ljava/lang/String;

    const-string v3, "22"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 70
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivityGCM;->lblMessage:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 71
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivityGCM;->lblMessage:Landroid/webkit/WebView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 75
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivityGCM;->lblMessage:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    invoke-virtual {p1, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/webkit/WebSettings;->setDefaultFontSize(I)V

    .line 76
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "<html><head><style type=\"text/css\">body{color: #fff; }</style></head><body>"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/app/orsozoxi/MainActivityGCM;->name:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "</body></html>"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 82
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivityGCM;->lblMessage:Landroid/webkit/WebView;

    const-string v7, "UTF-8"

    const-string v8, ""

    const-string v4, ""

    const-string/jumbo v6, "text/html"

    invoke-virtual/range {v3 .. v8}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string p1, "https://www.orsozoxi.net/bprsms/images/bpr.jpg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 84
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivityGCM;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v2, 0x7f080326

    invoke-virtual {p1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const p1, 0x7f080327

    .line 85
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 87
    :cond_1
    const-string p1, "https://www.orsozoxi.net/gcmsms/images/orsozoxisms.jpg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 88
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivityGCM;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v2, 0x7f08030a

    invoke-virtual {p1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const p1, 0x7f08030b

    .line 89
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 91
    :cond_2
    const-string p1, "https://www.orsozoxi.net/gcmnews/images/news.jpg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 92
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivityGCM;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f0802fa

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const p1, 0x7f0802f9

    .line 93
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_3
    return-void

    .line 97
    :cond_4
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivityGCM;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f080091

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    return-void
.end method
