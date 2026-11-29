.class Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;
.super Ljava/lang/Object;
.source "PlaylistUltimateRecyclerViewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->onBindViewHolder(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$SimpleViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;I)V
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

    .line 108
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    iput p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 111
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    iget-object p1, p1, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    iget v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->val$position:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-static {p1}, Lcom/app/orsozoxi/Orsozoxi;->setSelectedPlaylistItem(Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;)V

    .line 112
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    iget-object v0, v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    const-class v1, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 113
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    iget-object v0, v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    iget v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->val$position:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "playlistId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 114
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    iget-object v0, v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    iget v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->val$position:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getChannelTitle()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "title"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    iget-object v0, v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
