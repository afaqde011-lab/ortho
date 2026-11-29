.class public Lcom/app/orsozoxi/Beans/RSSFeed;
.super Ljava/lang/Object;
.source "RSSFeed.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private category:Ljava/lang/String;

.field private description:Ljava/lang/String;

.field private feedburnerOrigLink:Ljava/lang/String;

.field private guid:Ljava/lang/String;

.field private link:Ljava/lang/String;

.field private pubDate:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->title:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->link:Ljava/lang/String;

    .line 23
    iput-object p3, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->description:Ljava/lang/String;

    .line 24
    iput-object p4, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->category:Ljava/lang/String;

    .line 25
    iput-object p5, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->pubDate:Ljava/lang/String;

    .line 26
    iput-object p6, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->guid:Ljava/lang/String;

    .line 27
    iput-object p7, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->feedburnerOrigLink:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCategory()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->category:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getFeedburnerOrigLink()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->feedburnerOrigLink:Ljava/lang/String;

    return-object v0
.end method

.method public getGuid()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->guid:Ljava/lang/String;

    return-object v0
.end method

.method public getLink()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->link:Ljava/lang/String;

    return-object v0
.end method

.method public getPubDate()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->pubDate:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setCategory(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->category:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->description:Ljava/lang/String;

    return-void
.end method

.method public setFeedburnerOrigLink(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->feedburnerOrigLink:Ljava/lang/String;

    return-void
.end method

.method public setGuid(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->guid:Ljava/lang/String;

    return-void
.end method

.method public setLink(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->link:Ljava/lang/String;

    return-void
.end method

.method public setPubDate(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->pubDate:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/RSSFeed;->title:Ljava/lang/String;

    return-void
.end method
