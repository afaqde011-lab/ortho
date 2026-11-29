.class Lcom/app/orsozoxi/SearchResultActivity$2;
.super Ljava/lang/Object;
.source "SearchResultActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SearchResultActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/SearchResultActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SearchResultActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 130
    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 133
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/SearchResultActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 135
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 137
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/SearchResultActivity;->d:Ljava/util/Dictionary;

    .line 138
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/SearchResultActivity;->levelsMap:Ljava/util/HashMap;

    .line 139
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/SearchResultActivity;->levels:Ljava/util/ArrayList;

    .line 142
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    const v1, 0x7f0901c2

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/SearchResultActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/app/orsozoxi/SearchResultActivity;->t:Landroid/widget/TextView;

    .line 144
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    const v1, 0x7f090239

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/SearchResultActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    invoke-static {v0, v1}, Lcom/app/orsozoxi/SearchResultActivity;->access$002(Lcom/app/orsozoxi/SearchResultActivity;Landroid/widget/ListView;)Landroid/widget/ListView;

    .line 145
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/SearchResultActivity;->access$000(Lcom/app/orsozoxi/SearchResultActivity;)Landroid/widget/ListView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 146
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/SearchResultActivity;->access$000(Lcom/app/orsozoxi/SearchResultActivity;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setCacheColorHint(I)V

    .line 147
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/SearchResultActivity;->access$000(Lcom/app/orsozoxi/SearchResultActivity;)Landroid/widget/ListView;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/SearchResultActivity$2$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/SearchResultActivity$2$1;-><init>(Lcom/app/orsozoxi/SearchResultActivity$2;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 194
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/SearchResultActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "search"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/SearchResultActivity;->access$300(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)V

    .line 196
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    const v1, 0x7f090188

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/SearchResultActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 198
    iget-object v1, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-virtual {v1}, Lcom/app/orsozoxi/SearchResultActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 200
    iget-object v1, p0, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    const v2, 0x7f0900ce

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/SearchResultActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/SearchResultActivity$2$2;

    invoke-direct {v2, p0, v0}, Lcom/app/orsozoxi/SearchResultActivity$2$2;-><init>(Lcom/app/orsozoxi/SearchResultActivity$2;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
