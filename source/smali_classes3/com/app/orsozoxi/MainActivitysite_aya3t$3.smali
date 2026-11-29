.class Lcom/app/orsozoxi/MainActivitysite_aya3t$3;
.super Ljava/lang/Object;
.source "MainActivitysite_aya3t.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivitysite_aya3t;->doRssFeed(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

.field final synthetic val$result:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 261
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    iput-object p2, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->val$result:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 265
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->val$result:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->access$100(Lcom/app/orsozoxi/MainActivitysite_aya3t;)Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->access$100(Lcom/app/orsozoxi/MainActivitysite_aya3t;)Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;->clear()V

    .line 267
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    new-instance v1, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    const v3, 0x7f0c0168

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->val$result:Ljava/util/List;

    invoke-direct {v1, v2, v2, v3, v4}, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;-><init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;Landroid/content/Context;ILjava/util/List;)V

    invoke-static {v0, v1}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->access$102(Lcom/app/orsozoxi/MainActivitysite_aya3t;Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;)Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    .line 269
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->val$result:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 270
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssFeedList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 271
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivitysite_aya3t;->mRssFeedList:Ljava/util/List;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->val$result:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 273
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->access$100(Lcom/app/orsozoxi/MainActivitysite_aya3t;)Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 274
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->val$result:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 276
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->access$200(Lcom/app/orsozoxi/MainActivitysite_aya3t;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivitysite_aya3t;->access$100(Lcom/app/orsozoxi/MainActivitysite_aya3t;)Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 278
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    const-class v2, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 279
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/CasheFeeds;

    if-nez v0, :cond_2

    .line 281
    new-instance v0, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/CasheFeeds;-><init>()V

    .line 283
    :cond_2
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->val$result:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/CasheFeeds;->setTrueAyahFeeds(Ljava/util/List;)V

    .line 284
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$3;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    const-class v3, Lcom/app/orsozoxi/Beans/CasheFeeds;

    invoke-direct {v1, v2, v3}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 285
    invoke-virtual {v1, v0}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    :cond_3
    return-void
.end method
