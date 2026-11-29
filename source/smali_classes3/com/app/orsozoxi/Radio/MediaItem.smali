.class public Lcom/app/orsozoxi/Radio/MediaItem;
.super Ljava/lang/Object;
.source "MediaItem.java"


# instance fields
.field album:Ljava/lang/String;

.field albumId:J

.field artist:Ljava/lang/String;

.field composer:Ljava/lang/String;

.field duration:J

.field path:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAlbum()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/MediaItem;->album:Ljava/lang/String;

    return-object v0
.end method

.method public getAlbumId()J
    .locals 2

    .line 58
    iget-wide v0, p0, Lcom/app/orsozoxi/Radio/MediaItem;->albumId:J

    return-wide v0
.end method

.method public getArtist()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/MediaItem;->artist:Ljava/lang/String;

    return-object v0
.end method

.method public getComposer()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/MediaItem;->composer:Ljava/lang/String;

    return-object v0
.end method

.method public getDuration()J
    .locals 2

    .line 50
    iget-wide v0, p0, Lcom/app/orsozoxi/Radio/MediaItem;->duration:J

    return-wide v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/MediaItem;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/MediaItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setAlbum(Ljava/lang/String;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/MediaItem;->album:Ljava/lang/String;

    return-void
.end method

.method public setAlbumId(J)V
    .locals 0

    .line 62
    iput-wide p1, p0, Lcom/app/orsozoxi/Radio/MediaItem;->albumId:J

    return-void
.end method

.method public setArtist(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/MediaItem;->artist:Ljava/lang/String;

    return-void
.end method

.method public setComposer(Ljava/lang/String;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/MediaItem;->composer:Ljava/lang/String;

    return-void
.end method

.method public setDuration(J)V
    .locals 0

    .line 54
    iput-wide p1, p0, Lcom/app/orsozoxi/Radio/MediaItem;->duration:J

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/MediaItem;->path:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/MediaItem;->title:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/MediaItem;->title:Ljava/lang/String;

    return-object v0
.end method
