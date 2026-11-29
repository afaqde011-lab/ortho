.class public Lcom/app/orsozoxi/Media_options;
.super Landroid/app/Activity;
.source "Media_options.java"


# instance fields
.field private cd:Lcom/app/orsozoxi/Others/ConnectionDetector;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public checkinternet()Z
    .locals 2

    .line 98
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Media_options;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Media_options;->cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

    .line 100
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0041

    .line 21
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Media_options;->setContentView(I)V

    .line 23
    invoke-virtual {p0}, Lcom/app/orsozoxi/Media_options;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 25
    new-instance p1, Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/AlertDialogManager;-><init>()V

    const v0, 0x7f090395

    .line 27
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Media_options;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Media_options$1;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/Media_options$1;-><init>(Lcom/app/orsozoxi/Media_options;Lcom/app/orsozoxi/Others/AlertDialogManager;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901ef

    .line 45
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Media_options;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Media_options$2;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Media_options$2;-><init>(Lcom/app/orsozoxi/Media_options;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0900f1

    .line 56
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Media_options;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Media_options$3;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/Media_options$3;-><init>(Lcom/app/orsozoxi/Media_options;Lcom/app/orsozoxi/Others/AlertDialogManager;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0901c1

    .line 84
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Media_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Media_options$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Media_options$4;-><init>(Lcom/app/orsozoxi/Media_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
