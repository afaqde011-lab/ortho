.class public Lcom/app/orsozoxi/Views/UrlImageView;
.super Landroid/widget/LinearLayout;
.source "UrlImageView.java"


# instance fields
.field private final imageLoadedHandler:Landroid/os/Handler;

.field private mContext:Landroid/content/Context;

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mImage:Landroid/widget/ImageView;

.field private mSpinner:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 33
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 85
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/app/orsozoxi/Views/UrlImageView$2;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Views/UrlImageView$2;-><init>(Lcom/app/orsozoxi/Views/UrlImageView;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->imageLoadedHandler:Landroid/os/Handler;

    .line 34
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Views/UrlImageView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 28
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 85
    new-instance p2, Landroid/os/Handler;

    new-instance v0, Lcom/app/orsozoxi/Views/UrlImageView$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Views/UrlImageView$2;-><init>(Lcom/app/orsozoxi/Views/UrlImageView;)V

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object p2, p0, Lcom/app/orsozoxi/Views/UrlImageView;->imageLoadedHandler:Landroid/os/Handler;

    .line 29
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Views/UrlImageView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$002(Lcom/app/orsozoxi/Views/UrlImageView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method static synthetic access$100(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 20
    invoke-static {p0}, Lcom/app/orsozoxi/Views/UrlImageView;->getDrawableFromUrl(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/os/Handler;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->imageLoadedHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/widget/ImageView;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/widget/ProgressBar;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mSpinner:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method private static getDrawableFromUrl(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 112
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getContent()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/InputStream;

    const-string v0, "name"

    invoke-static {p0, v0}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mContext:Landroid/content/Context;

    .line 45
    new-instance p1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mImage:Landroid/widget/ImageView;

    .line 46
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    iget-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mImage:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 49
    new-instance p1, Landroid/widget/ProgressBar;

    iget-object v0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mSpinner:Landroid/widget/ProgressBar;

    .line 50
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    iget-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mSpinner:Landroid/widget/ProgressBar;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 54
    iget-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mSpinner:Landroid/widget/ProgressBar;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/UrlImageView;->addView(Landroid/view/View;)V

    .line 55
    iget-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mImage:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/UrlImageView;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public setImageDrawable(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 65
    iput-object v0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 66
    iget-object v0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mSpinner:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 67
    iget-object v0, p0, Lcom/app/orsozoxi/Views/UrlImageView;->mImage:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 68
    new-instance v0, Lcom/app/orsozoxi/Views/UrlImageView$1;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Views/UrlImageView$1;-><init>(Lcom/app/orsozoxi/Views/UrlImageView;Ljava/lang/String;)V

    .line 79
    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/UrlImageView$1;->start()V

    return-void
.end method
