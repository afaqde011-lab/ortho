.class Lcom/app/orsozoxi/MainActivityCards$2;
.super Ljava/lang/Object;
.source "MainActivityCards.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivityCards;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivityCards;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivityCards;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 139
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivityCards$2;->this$0:Lcom/app/orsozoxi/MainActivityCards;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 146
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 147
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivityCards$2;->this$0:Lcom/app/orsozoxi/MainActivityCards;

    const-class p4, Lcom/app/orsozoxi/CardsDetailsActivity;

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 148
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivityCards$2;->this$0:Lcom/app/orsozoxi/MainActivityCards;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivityCards;->mRssFeedList:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/RSSFeed;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/RSSFeed;->getTitle()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo p4, "title"

    invoke-virtual {p1, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 149
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivityCards$2;->this$0:Lcom/app/orsozoxi/MainActivityCards;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivityCards;->mRssFeedList:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/RSSFeed;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/RSSFeed;->getPubDate()Ljava/lang/String;

    move-result-object p2

    const-string p4, "pubDate"

    invoke-virtual {p1, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 150
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivityCards$2;->this$0:Lcom/app/orsozoxi/MainActivityCards;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivityCards;->mRssFeedList:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/RSSFeed;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/RSSFeed;->getFeedburnerOrigLink()Ljava/lang/String;

    move-result-object p2

    const-string p4, "feedburner"

    invoke-virtual {p1, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 151
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivityCards$2;->this$0:Lcom/app/orsozoxi/MainActivityCards;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivityCards;->mRssFeedList:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/RSSFeed;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/RSSFeed;->getGuid()Ljava/lang/String;

    move-result-object p2

    const-string p4, "guid"

    invoke-virtual {p1, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 152
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivityCards$2;->this$0:Lcom/app/orsozoxi/MainActivityCards;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivityCards;->mRssFeedList:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/RSSFeed;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/RSSFeed;->getLink()Ljava/lang/String;

    move-result-object p2

    const-string p3, "linkk"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 153
    const-string/jumbo p2, "url"

    invoke-static {}, Lcom/app/orsozoxi/MainActivityCards;->access$000()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 155
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivityCards$2;->this$0:Lcom/app/orsozoxi/MainActivityCards;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/MainActivityCards;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
