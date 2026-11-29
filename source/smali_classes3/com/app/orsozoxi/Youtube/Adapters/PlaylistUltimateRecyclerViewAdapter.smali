.class public Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;
.super Lcom/marshalchen/ultimaterecyclerview/UltimateViewAdapter;
.source "PlaylistUltimateRecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/marshalchen/ultimaterecyclerview/UltimateViewAdapter<",
        "Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field activity:Landroid/app/Activity;

.field mItems:Ljava/util/ArrayList;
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
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;",
            ">;)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Lcom/marshalchen/ultimaterecyclerview/UltimateViewAdapter;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    .line 41
    iput-object p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    .line 44
    :try_start_0
    new-instance p1, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    invoke-direct {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;-><init>()V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheInMemory(Z)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    const/high16 p2, 0x7f0f0000

    .line 45
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageOnFail(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 46
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageForEmptyUri(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object p2, Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;->EXACTLY:Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;

    .line 47
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->imageScaleType(Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object p2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 48
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->build()Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public generateHeaderId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getAdapterItemCount()I
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic newFooterHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 32
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->newFooterHolder(Landroid/view/View;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public newFooterHolder(Landroid/view/View;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;
    .locals 1

    .line 61
    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;Landroid/view/View;)V

    return-object v0
.end method

.method public bridge synthetic newHeaderHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 32
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->newHeaderHolder(Landroid/view/View;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public newHeaderHolder(Landroid/view/View;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;
    .locals 1

    .line 66
    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;Landroid/view/View;)V

    return-object v0
.end method

.method public onBindHeaderViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 32
    check-cast p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->onBindViewHolder(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;I)V
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 95
    iget-object v0, p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;->mNameTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getChannelTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->getHigh()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    const-string/jumbo v0, "test"

    const-string v1, "medium"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->getMedium()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/squareup/picasso/RequestCreator;->fit()Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    iget-object v1, p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    goto :goto_0

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->getHigh()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/squareup/picasso/RequestCreator;->fit()Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    iget-object v1, p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    .line 108
    :goto_0
    iget-object p1, p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;->relativeLayout:Landroid/widget/RelativeLayout;

    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;

    invoke-direct {v0, p0, p2}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method

.method public onCreateHeaderViewHolder(Landroid/view/ViewGroup;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 32
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;
    .locals 3

    .line 73
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0145

    const/4 v2, 0x0

    .line 74
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 76
    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$1;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;Landroid/view/View;)V

    return-object v0
.end method
