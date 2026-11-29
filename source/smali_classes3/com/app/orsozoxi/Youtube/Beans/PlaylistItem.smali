.class public Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;
.super Ljava/lang/Object;
.source "PlaylistItem.java"


# instance fields
.field private etag:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private kind:Ljava/lang/String;

.field private snippet:Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;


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
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->etag:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->snippet:Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    return-object v0
.end method

.method public setEtag(Ljava/lang/String;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->etag:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->id:Ljava/lang/String;

    return-void
.end method

.method public setKind(Ljava/lang/String;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->kind:Ljava/lang/String;

    return-void
.end method

.method public setSnippet(Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->snippet:Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    return-void
.end method
