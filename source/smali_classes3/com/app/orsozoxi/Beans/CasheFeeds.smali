.class public Lcom/app/orsozoxi/Beans/CasheFeeds;
.super Ljava/lang/Object;
.source "CasheFeeds.java"


# instance fields
.field private akwalFeeds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation
.end field

.field private cardsFeeds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation
.end field

.field private tipInWordFeeds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation
.end field

.field private trueAyahFeeds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAkwalFeeds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/CasheFeeds;->akwalFeeds:Ljava/util/List;

    return-object v0
.end method

.method public getCardsFeeds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/CasheFeeds;->cardsFeeds:Ljava/util/List;

    return-object v0
.end method

.method public getTipInWordFeeds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/CasheFeeds;->tipInWordFeeds:Ljava/util/List;

    return-object v0
.end method

.method public getTrueAyahFeeds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/CasheFeeds;->trueAyahFeeds:Ljava/util/List;

    return-object v0
.end method

.method public setAkwalFeeds(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;)V"
        }
    .end annotation

    .line 25
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/CasheFeeds;->akwalFeeds:Ljava/util/List;

    return-void
.end method

.method public setCardsFeeds(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;)V"
        }
    .end annotation

    .line 17
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/CasheFeeds;->cardsFeeds:Ljava/util/List;

    return-void
.end method

.method public setTipInWordFeeds(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;)V"
        }
    .end annotation

    .line 42
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/CasheFeeds;->tipInWordFeeds:Ljava/util/List;

    return-void
.end method

.method public setTrueAyahFeeds(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;)V"
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/CasheFeeds;->trueAyahFeeds:Ljava/util/List;

    return-void
.end method
