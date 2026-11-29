.class public Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;
.super Landroid/widget/BaseAdapter;
.source "PlaylistsAdapter.java"


# instance fields
.field private context:Landroid/app/Activity;

.field private options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

.field private playlistItem:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;",
            ">;)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->context:Landroid/app/Activity;

    .line 34
    iput-object p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->playlistItem:Ljava/util/ArrayList;

    .line 37
    :try_start_0
    new-instance p1, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    invoke-direct {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;-><init>()V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheInMemory(Z)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    const/high16 p2, 0x7f0f0000

    .line 38
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageOnFail(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 39
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageForEmptyUri(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object p2, Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;->EXACTLY:Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;

    .line 40
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->imageScaleType(Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object p2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 41
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->build()Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;)Landroid/app/Activity;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->context:Landroid/app/Activity;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->playlistItem:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->playlistItem:Ljava/util/ArrayList;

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
    .locals 3

    const/4 p3, 0x0

    if-nez p2, :cond_0

    .line 66
    iget-object p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->context:Landroid/app/Activity;

    const-string v0, "layout_inflater"

    .line 67
    invoke-virtual {p2, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v0, 0x7f0c0146

    .line 68
    invoke-virtual {p2, v0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->playlistItem:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    const v0, 0x7f0904ca

    .line 73
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 76
    invoke-virtual {p1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getChannelTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f09020a

    .line 79
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 80
    invoke-virtual {p1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->getHigh()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 82
    const-string/jumbo p3, "test"

    const-string v1, "medium"

    invoke-static {p3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-static {}, Lcom/nostra13/universalimageloader/core/ImageLoader;->getInstance()Lcom/nostra13/universalimageloader/core/ImageLoader;

    move-result-object p3

    invoke-virtual {p1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->getMedium()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    invoke-virtual {p3, v1, v0, v2}, Lcom/nostra13/universalimageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lcom/nostra13/universalimageloader/core/DisplayImageOptions;)V

    goto :goto_0

    .line 86
    :cond_1
    invoke-static {}, Lcom/nostra13/universalimageloader/core/ImageLoader;->getInstance()Lcom/nostra13/universalimageloader/core/ImageLoader;

    move-result-object p3

    invoke-virtual {p1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->getHigh()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    invoke-virtual {p3, v1, v0, v2}, Lcom/nostra13/universalimageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lcom/nostra13/universalimageloader/core/DisplayImageOptions;)V

    .line 89
    :goto_0
    new-instance p3, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter$1;

    invoke-direct {p3, p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter$1;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method
