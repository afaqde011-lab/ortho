.class Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$3;
.super Ljava/lang/Object;
.source "ExpandableListAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getUrl(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 454
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$3;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 456
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$3;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {p1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$300(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)I

    move-result p1

    const/16 p2, 0x8

    if-ge p1, p2, :cond_0

    .line 457
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$3;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    const/16 p2, 0x14

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$302(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;I)I

    .line 459
    :cond_0
    new-instance p1, Lcom/app/orsozoxi/Beans/FontPrefs;

    invoke-direct {p1}, Lcom/app/orsozoxi/Beans/FontPrefs;-><init>()V

    .line 460
    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$3;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {p2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$300(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/FontPrefs;->setFontSize(I)V

    .line 461
    new-instance p2, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$3;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/Beans/FontPrefs;

    invoke-direct {p2, v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 462
    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    return-void
.end method
