.class public Lcom/app/orsozoxi/GamesBeans/ButtonView;
.super Landroid/widget/FrameLayout;
.source "ButtonView.java"


# instance fields
.field private contentView:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/PuzzleActivity;Landroid/view/View;)V
    .locals 3

    .line 36
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 38
    iput-object p2, p0, Lcom/app/orsozoxi/GamesBeans/ButtonView;->contentView:Landroid/view/View;

    .line 39
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 40
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/GamesBeans/ButtonView;->addView(Landroid/view/View;)V

    .line 42
    new-instance p2, Landroid/widget/RelativeLayout;

    invoke-direct {p2, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 43
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/GamesBeans/ButtonView;->addView(Landroid/view/View;)V

    .line 46
    invoke-direct {p0}, Lcom/app/orsozoxi/GamesBeans/ButtonView;->hasPermanentMenuKey()Z

    move-result v0

    if-nez v0, :cond_0

    .line 48
    new-instance v0, Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/app/orsozoxi/GamesBeans/ButtonView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    const v1, 0x1080045

    .line 49
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 51
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xb

    .line 52
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v2, 0xc

    .line 53
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 54
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    new-instance v1, Lcom/app/orsozoxi/GamesBeans/ButtonView$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/app/orsozoxi/GamesBeans/ButtonView$1;-><init>(Lcom/app/orsozoxi/GamesBeans/ButtonView;Lcom/app/orsozoxi/PuzzleActivity;Landroid/widget/ImageButton;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/PuzzleActivity;->registerForContextMenu(Landroid/view/View;)V

    .line 65
    invoke-virtual {p2, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private hasPermanentMenuKey()Z
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/app/orsozoxi/GamesBeans/ButtonView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result v0

    return v0
.end method


# virtual methods
.method public getContentView()Landroid/view/View;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/ButtonView;->contentView:Landroid/view/View;

    return-object v0
.end method
