.class Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;
.super Ljava/lang/Object;
.source "PlaylistAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;

.field final synthetic val$comedy:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;ILcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;

    iput p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;->val$position:I

    iput-object p3, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;->val$comedy:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 95
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->access$000(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;)Ljava/util/ArrayList;

    move-result-object p1

    iget v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;->val$position:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-static {p1}, Lcom/app/orsozoxi/Orsozoxi;->setSelectedPlaylistItem(Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;)V

    .line 96
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->access$100(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;)Landroid/app/Activity;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/Youtube/FullscreenDemoActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 97
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;->val$comedy:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "playlistId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 98
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;->val$comedy:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->getChannelTitle()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "title"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 99
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter$1;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;->access$100(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistAdapter;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
