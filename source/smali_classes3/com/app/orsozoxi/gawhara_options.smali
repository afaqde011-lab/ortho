.class public Lcom/app/orsozoxi/gawhara_options;
.super Landroid/app/Activity;
.source "gawhara_options.java"


# instance fields
.field private cd:Lcom/app/orsozoxi/Others/ConnectionDetector;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 18
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0032

    .line 20
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/gawhara_options;->setContentView(I)V

    .line 21
    invoke-virtual {p0}, Lcom/app/orsozoxi/gawhara_options;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f090208

    .line 22
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/gawhara_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/gawhara_options$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/gawhara_options$1;-><init>(Lcom/app/orsozoxi/gawhara_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09046d

    .line 43
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/gawhara_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/gawhara_options$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/gawhara_options$2;-><init>(Lcom/app/orsozoxi/gawhara_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09005f

    .line 54
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/gawhara_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/gawhara_options$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/gawhara_options$3;-><init>(Lcom/app/orsozoxi/gawhara_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090214

    .line 65
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/gawhara_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/gawhara_options$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/gawhara_options$4;-><init>(Lcom/app/orsozoxi/gawhara_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0904ae

    .line 75
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/gawhara_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/gawhara_options$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/gawhara_options$5;-><init>(Lcom/app/orsozoxi/gawhara_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090290

    .line 87
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/gawhara_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/gawhara_options$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/gawhara_options$6;-><init>(Lcom/app/orsozoxi/gawhara_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
