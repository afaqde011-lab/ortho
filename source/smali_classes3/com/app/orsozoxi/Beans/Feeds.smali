.class public Lcom/app/orsozoxi/Beans/Feeds;
.super Ljava/lang/Object;
.source "Feeds.java"


# instance fields
.field private feeds:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFeeds()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation

    .line 15
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Feeds;->feeds:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setFeeds(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;)V"
        }
    .end annotation

    .line 19
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Feeds;->feeds:Ljava/util/ArrayList;

    return-void
.end method
