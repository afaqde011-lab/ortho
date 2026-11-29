.class public Lcom/app/orsozoxi/Bible_options;
.super Landroid/app/Activity;
.source "Bible_options.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 18
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0022

    .line 19
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Bible_options;->setContentView(I)V

    .line 21
    invoke-virtual {p0}, Lcom/app/orsozoxi/Bible_options;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 22
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const p1, 0x7f090089

    .line 24
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Bible_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Bible_options$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Bible_options$1;-><init>(Lcom/app/orsozoxi/Bible_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09008a

    .line 34
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Bible_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Bible_options$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Bible_options$2;-><init>(Lcom/app/orsozoxi/Bible_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09008b

    .line 44
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Bible_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Bible_options$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Bible_options$3;-><init>(Lcom/app/orsozoxi/Bible_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09008c

    .line 54
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Bible_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Bible_options$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Bible_options$4;-><init>(Lcom/app/orsozoxi/Bible_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
