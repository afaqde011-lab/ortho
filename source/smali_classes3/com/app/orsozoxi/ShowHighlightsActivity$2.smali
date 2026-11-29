.class Lcom/app/orsozoxi/ShowHighlightsActivity$2;
.super Ljava/lang/Object;
.source "ShowHighlightsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ShowHighlightsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ShowHighlightsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 117
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    const/4 v1, 0x0

    iput v1, v0, Lcom/app/orsozoxi/ShowHighlightsActivity;->counterr:I

    .line 118
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x80

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 120
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 122
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    new-instance v2, Ljava/util/Hashtable;

    invoke-direct {v2}, Ljava/util/Hashtable;-><init>()V

    iput-object v2, v0, Lcom/app/orsozoxi/ShowHighlightsActivity;->d:Ljava/util/Dictionary;

    .line 123
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, v0, Lcom/app/orsozoxi/ShowHighlightsActivity;->levelsMap:Ljava/util/HashMap;

    .line 124
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/app/orsozoxi/ShowHighlightsActivity;->levels:Ljava/util/ArrayList;

    .line 127
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    const v2, 0x7f0901c2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/ShowHighlightsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/app/orsozoxi/ShowHighlightsActivity;->t:Landroid/widget/TextView;

    .line 129
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    const v2, 0x7f090239

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/ShowHighlightsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    invoke-static {v0, v2}, Lcom/app/orsozoxi/ShowHighlightsActivity;->access$002(Lcom/app/orsozoxi/ShowHighlightsActivity;Landroid/widget/ListView;)Landroid/widget/ListView;

    .line 130
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->access$000(Lcom/app/orsozoxi/ShowHighlightsActivity;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 131
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->access$000(Lcom/app/orsozoxi/ShowHighlightsActivity;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setCacheColorHint(I)V

    .line 138
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$2;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->access$100(Lcom/app/orsozoxi/ShowHighlightsActivity;)V

    return-void
.end method
