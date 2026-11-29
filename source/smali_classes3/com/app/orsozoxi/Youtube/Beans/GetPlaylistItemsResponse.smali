.class public Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;
.super Ljava/lang/Object;
.source "GetPlaylistItemsResponse.java"


# instance fields
.field private etag:Ljava/lang/String;

.field private items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;",
            ">;"
        }
    .end annotation
.end field

.field private kind:Ljava/lang/String;

.field private nextPageToken:Ljava/lang/String;

.field private pageInfo:Lcom/app/orsozoxi/Youtube/Beans/PageInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEtag()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->etag:Ljava/lang/String;

    return-object v0
.end method

.method public getItems()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->items:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getNextPageToken()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->nextPageToken:Ljava/lang/String;

    return-object v0
.end method

.method public getPageInfo()Lcom/app/orsozoxi/Youtube/Beans/PageInfo;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->pageInfo:Lcom/app/orsozoxi/Youtube/Beans/PageInfo;

    return-object v0
.end method

.method public setEtag(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->etag:Ljava/lang/String;

    return-void
.end method

.method public setItems(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;",
            ">;)V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->items:Ljava/util/ArrayList;

    return-void
.end method

.method public setKind(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->kind:Ljava/lang/String;

    return-void
.end method

.method public setNextPageToken(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->nextPageToken:Ljava/lang/String;

    return-void
.end method

.method public setPageInfo(Lcom/app/orsozoxi/Youtube/Beans/PageInfo;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->pageInfo:Lcom/app/orsozoxi/Youtube/Beans/PageInfo;

    return-void
.end method
