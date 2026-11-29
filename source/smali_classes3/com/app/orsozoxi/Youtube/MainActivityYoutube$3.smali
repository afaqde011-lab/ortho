.class Lcom/app/orsozoxi/Youtube/MainActivityYoutube$3;
.super Ljava/lang/Object;
.source "MainActivityYoutube.java"

# interfaces
.implements Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView$OnLoadMoreListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->setAdapter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 431
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$3;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadMore(II)V
    .locals 0

    .line 435
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$3;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$300(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)I

    move-result p1

    iget-object p2, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$3;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {p2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$400(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)I

    move-result p2

    if-ge p1, p2, :cond_0

    .line 437
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$3;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$100(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V

    return-void

    .line 440
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$3;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$1000(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerView;->disableLoadmore()V

    return-void
.end method
