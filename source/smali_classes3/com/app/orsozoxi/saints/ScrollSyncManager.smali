.class public Lcom/app/orsozoxi/saints/ScrollSyncManager;
.super Ljava/lang/Object;
.source "ScrollSyncManager.java"


# instance fields
.field private currentScrollX:I

.field private isSyncing:Z

.field private final scrollViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/HorizontalScrollView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput v0, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->currentScrollX:I

    .line 11
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->scrollViews:Ljava/util/List;

    .line 12
    iput-boolean v0, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->isSyncing:Z

    return-void
.end method

.method private syncScroll(I)V
    .locals 3

    .line 31
    iput p1, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->currentScrollX:I

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->isSyncing:Z

    .line 34
    iget-object v0, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->scrollViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/HorizontalScrollView;

    .line 35
    invoke-virtual {v1, p1, v2}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    goto :goto_0

    .line 38
    :cond_0
    iput-boolean v2, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->isSyncing:Z

    return-void
.end method


# virtual methods
.method synthetic lambda$registerScrollView$0$com-app-orsozoxi-saints-ScrollSyncManager(Landroid/widget/HorizontalScrollView;)V
    .locals 2

    .line 20
    iget v0, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->currentScrollX:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    return-void
.end method

.method synthetic lambda$registerScrollView$1$com-app-orsozoxi-saints-ScrollSyncManager(Landroid/view/View;IIII)V
    .locals 0

    .line 23
    iget-boolean p1, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->isSyncing:Z

    if-nez p1, :cond_0

    .line 24
    invoke-direct {p0, p2}, Lcom/app/orsozoxi/saints/ScrollSyncManager;->syncScroll(I)V

    :cond_0
    return-void
.end method

.method public registerScrollView(Landroid/widget/HorizontalScrollView;)V
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->scrollViews:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 17
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager;->scrollViews:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 20
    new-instance v0, Lcom/app/orsozoxi/saints/ScrollSyncManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/saints/ScrollSyncManager$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/saints/ScrollSyncManager;Landroid/widget/HorizontalScrollView;)V

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    .line 22
    new-instance v0, Lcom/app/orsozoxi/saints/ScrollSyncManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/saints/ScrollSyncManager$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/saints/ScrollSyncManager;)V

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    return-void
.end method
