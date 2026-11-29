.class Lcom/app/orsozoxi/SearchResultActivity$2$1$3;
.super Ljava/lang/Object;
.source "SearchResultActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SearchResultActivity$2$1;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SearchResultActivity$2$1;I)V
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

    .line 161
    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    iput p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 166
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    const-class v0, Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 167
    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/SearchResultActivity;->access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;

    move-result-object p2

    iget v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->val$position:I

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-virtual {p2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getBookIndex()I

    move-result p2

    const/16 v0, 0x2e

    const/4 v1, 0x1

    const-string v2, "isOld"

    if-lt p2, v0, :cond_0

    const/4 p2, 0x0

    .line 168
    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_0

    .line 170
    :cond_0
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 171
    :goto_0
    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/SearchResultActivity;->access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;

    move-result-object p2

    iget v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->val$position:I

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-virtual {p2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getBookIndex()I

    move-result p2

    add-int/2addr p2, v1

    const-string v0, "safr"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 172
    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/SearchResultActivity;->access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;

    move-result-object p2

    iget v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->val$position:I

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-virtual {p2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getChapterIndex()I

    move-result p2

    const-string v0, "as7a7"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 173
    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/SearchResultActivity;->access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;

    move-result-object p2

    iget v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->val$position:I

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-virtual {p2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getAyahIndex()I

    move-result p2

    const-string v0, "ayah"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 174
    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/SearchResultActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
