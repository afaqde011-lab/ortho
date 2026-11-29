.class Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter$1;
.super Ljava/lang/Object;
.source "PlaylistsAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;

.field final synthetic val$comedy:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;)V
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

    .line 89
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter$1;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;

    iput-object p2, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter$1;->val$comedy:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 94
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter$1;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->access$000(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;)Landroid/app/Activity;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 95
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter$1;->val$comedy:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "playlistId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 96
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter$1;->val$comedy:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->getSnippet()Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->getChannelTitle()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "title"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 97
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter$1;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;->access$000(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsAdapter;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
