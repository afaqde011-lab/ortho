.class Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$3;
.super Ljava/lang/Object;
.source "PlayListItemsActivity.java"

# interfaces
.implements Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView$OnLoadMoreListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->setAdapter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 429
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$3;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadMore(II)V
    .locals 0

    .line 433
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$3;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$300(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)I

    move-result p1

    iget-object p2, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$3;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$400(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)I

    move-result p2

    if-ge p1, p2, :cond_0

    .line 435
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$3;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$100(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V

    return-void

    .line 438
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$3;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$900(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->disableLoadmore()V

    return-void
.end method
