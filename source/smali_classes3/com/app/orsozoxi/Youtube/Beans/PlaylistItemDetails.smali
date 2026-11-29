.class public Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;
.super Ljava/lang/Object;
.source "PlaylistItemDetails.java"


# instance fields
.field private etag:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private kind:Ljava/lang/String;

.field private snippet:Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;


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

    .line 20
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->etag:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->snippet:Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    return-object v0
.end method

.method public setEtag(Ljava/lang/String;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->etag:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->id:Ljava/lang/String;

    return-void
.end method

.method public setKind(Ljava/lang/String;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->kind:Ljava/lang/String;

    return-void
.end method

.method public setSnippet(Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->snippet:Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    return-void
.end method
