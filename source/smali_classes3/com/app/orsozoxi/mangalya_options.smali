.class public Lcom/app/orsozoxi/mangalya_options;
.super Landroid/app/Activity;
.source "mangalya_options.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 14
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c003f

    .line 16
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->setContentView(I)V

    .line 18
    invoke-virtual {p0}, Lcom/app/orsozoxi/mangalya_options;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f09021a

    .line 19
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$1;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09005e

    .line 30
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$2;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0903c6

    .line 41
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$3;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090218

    .line 51
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$4;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090387

    .line 61
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$5;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090386

    .line 72
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$6;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090136

    .line 82
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$7;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$7;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090217

    .line 92
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$8;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$8;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09021c

    .line 103
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$9;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$9;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0903c5

    .line 114
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$10;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$10;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090219

    .line 124
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/mangalya_options;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/mangalya_options$11;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/mangalya_options$11;-><init>(Lcom/app/orsozoxi/mangalya_options;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
