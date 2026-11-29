.class public Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;
.super Lcom/marshalchen/ultimaterecyclerview/UltimateViewAdapter;
.source "PlaylistsUltimateRecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/marshalchen/ultimaterecyclerview/UltimateViewAdapter<",
        "Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field activity:Landroid/app/Activity;

.field mItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;",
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
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;",
            ">;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Lcom/marshalchen/ultimaterecyclerview/UltimateViewAdapter;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    .line 40
    iput-object p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    .line 43
    :try_start_0
    new-instance p1, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    invoke-direct {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;-><init>()V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheInMemory(Z)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    const/high16 p2, 0x7f0f0000

    .line 44
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageOnFail(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 45
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageForEmptyUri(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object p2, Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;->EXACTLY:Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;

    .line 46
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->imageScaleType(Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object p2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 47
    invoke-virtual {p1, p2}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->build()Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;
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

    .line 79
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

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

    .line 31
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->newFooterHolder(Landroid/view/View;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public newFooterHolder(Landroid/view/View;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;
    .locals 1

    .line 59
    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;Landroid/view/View;)V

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

    .line 31
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->newHeaderHolder(Landroid/view/View;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public newHeaderHolder(Landroid/view/View;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;
    .locals 1

    .line 64
    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;Landroid/view/View;)V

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

    .line 31
    check-cast p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->onBindViewHolder(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;I)V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 93
    iget-object v0, p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;->mNameTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getChannelTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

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

    .line 96
    const-string/jumbo v0, "test"

    const-string v1, "medium"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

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

    iget-object v1, p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    goto :goto_0

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getThumbnails()Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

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

    iget-object v1, p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    .line 105
    :goto_0
    iget-object p1, p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;->relativeLayout:Landroid/widget/RelativeLayout;

    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;

    invoke-direct {v0, p0, p2}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;I)V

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

    .line 31
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;
    .locals 3

    .line 71
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0146

    const/4 v2, 0x0

    .line 72
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 74
    new-instance v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$1;-><init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;Landroid/view/View;)V

    return-object v0
.end method
