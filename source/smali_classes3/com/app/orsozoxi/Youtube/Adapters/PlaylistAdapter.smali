.class public Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;
.super Landroid/widget/BaseAdapter;
.source "PlaylistAdapter.java"


# instance fields
.field private context:Landroid/app/Activity;

.field private items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;",
            ">;"
        }
    .end annotation
.end field

.field private options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;",
            ">;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->context:Landroid/app/Activity;

    .line 32
    iput-object p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->items:Ljava/util/ArrayList;

    .line 35
    :try_start_0
    new-instance p1, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    invoke-direct {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;-><init>()V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheInMemory(Z)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    const/high16 p2, 0x7f0f0000

    .line 36
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageOnFail(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 37
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageForEmptyUri(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object p2, Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;->EXACTLY:Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;

    .line 38
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->imageScaleType(Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object p2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 39
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->build()Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->items:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;)Landroid/app/Activity;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->context:Landroid/app/Activity;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    const/4 p3, 0x0

    if-nez p2, :cond_0

    .line 64
    iget-object p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->context:Landroid/app/Activity;

    const-string v0, "layout_inflater"

    .line 65
    invoke-virtual {p2, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v0, 0x7f0c0145

    .line 66
    invoke-virtual {p2, v0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    const v1, 0x7f0904ca

    .line 71
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 74
    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getChannelTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f09020a

    .line 77
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 79
    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->getHigh()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 81
    const-string/jumbo p3, "test"

    const-string v2, "medium"

    invoke-static {p3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-static {}, Lcom/nostra13/universalimageloader/core/ImageLoader;->getInstance()Lcom/nostra13/universalimageloader/core/ImageLoader;

    move-result-object p3

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->getMedium()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->getUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    invoke-virtual {p3, v2, v1, v3}, Lcom/nostra13/universalimageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lcom/nostra13/universalimageloader/core/DisplayImageOptions;)V

    goto :goto_0

    .line 85
    :cond_1
    invoke-static {}, Lcom/nostra13/universalimageloader/core/ImageLoader;->getInstance()Lcom/nostra13/universalimageloader/core/ImageLoader;

    move-result-object p3

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->getHigh()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->getUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    invoke-virtual {p3, v2, v1, v3}, Lcom/nostra13/universalimageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lcom/nostra13/universalimageloader/core/DisplayImageOptions;)V

    .line 90
    :goto_0
    new-instance p3, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;

    invoke-direct {p3, p0, p1, v0}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;ILcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method
