.class Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;
.super Ljava/lang/Object;
.source "PlaylistsUltimateRecyclerViewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->onBindViewHolder(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;I)V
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

    .line 105
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    iput p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 109
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    iget-object v0, v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    const-class v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 110
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    iget-object v0, v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    iget v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;->val$position:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "playlistId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 111
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    iget-object v0, v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->mItems:Ljava/util/ArrayList;

    iget v1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;->val$position:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getChannelTitle()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "title"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 112
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$2;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    iget-object v0, v0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
