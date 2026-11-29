.class public Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;
.super Ljava/lang/Object;
.source "GetPlaylistsResponse.java"


# instance fields
.field private etag:Ljava/lang/String;

.field private items:[Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

.field private kind:Ljava/lang/String;

.field private nextPageToken:Ljava/lang/String;

.field private pageInfo:Lcom/app/orsozoxi/Youtube/Beans/PageInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEtag()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->etag:Ljava/lang/String;

    return-object v0
.end method

.method public getItems()[Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->items:[Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getNextPageToken()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->nextPageToken:Ljava/lang/String;

    return-object v0
.end method

.method public getPageInfo()Lcom/app/orsozoxi/Youtube/Beans/PageInfo;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->pageInfo:Lcom/app/orsozoxi/Youtube/Beans/PageInfo;

    return-object v0
.end method

.method public setEtag(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->etag:Ljava/lang/String;

    return-void
.end method

.method public setItems([Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->items:[Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    return-void
.end method

.method public setKind(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->kind:Ljava/lang/String;

    return-void
.end method

.method public setNextPageToken(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->nextPageToken:Ljava/lang/String;

    return-void
.end method

.method public setPageInfo(Lcom/app/orsozoxi/Youtube/Beans/PageInfo;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->pageInfo:Lcom/app/orsozoxi/Youtube/Beans/PageInfo;

    return-void
.end method
