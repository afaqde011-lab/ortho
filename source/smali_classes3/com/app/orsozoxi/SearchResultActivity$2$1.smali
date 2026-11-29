.class Lcom/app/orsozoxi/SearchResultActivity$2$1;
.super Ljava/lang/Object;
.source "SearchResultActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SearchResultActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/SearchResultActivity$2;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SearchResultActivity$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 147
    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 151
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SearchResultActivity;->access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-virtual {p1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getAyahIndex()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    .line 152
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p4, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p4, p4, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {p4}, Lcom/app/orsozoxi/SearchResultActivity;->access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-virtual {p4}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getBookName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p4, p4, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {p4}, Lcom/app/orsozoxi/SearchResultActivity;->access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-virtual {p4}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getChapterName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " \u0627\u064a\u0629 "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 154
    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    const-string p4, ""

    invoke-static {p2, p4}, Lcom/app/orsozoxi/SearchResultActivity;->access$202(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 155
    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, "\n"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p5, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p5, p5, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {p5}, Lcom/app/orsozoxi/SearchResultActivity;->access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;

    move-result-object p5

    invoke-virtual {p5, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-virtual {p5}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getAyah()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p2, p4}, Lcom/app/orsozoxi/SearchResultActivity;->access$284(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/Object;)Ljava/lang/String;

    .line 158
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object p4, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p4, p4, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-direct {p2, p4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    .line 160
    invoke-static {p2}, Lcom/app/orsozoxi/SearchResultActivity;->access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-virtual {p2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getAyah()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    const p4, 0x7f1201cf

    .line 161
    invoke-virtual {p2, p4}, Lcom/app/orsozoxi/SearchResultActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance p4, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;

    invoke-direct {p4, p0, p3}, Lcom/app/orsozoxi/SearchResultActivity$2$1$3;-><init>(Lcom/app/orsozoxi/SearchResultActivity$2$1;I)V

    invoke-virtual {p1, p2, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    const p3, 0x7f1201a3

    .line 178
    invoke-virtual {p2, p3}, Lcom/app/orsozoxi/SearchResultActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lcom/app/orsozoxi/SearchResultActivity$2$1$2;

    invoke-direct {p3, p0}, Lcom/app/orsozoxi/SearchResultActivity$2$1$2;-><init>(Lcom/app/orsozoxi/SearchResultActivity$2$1;)V

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    const p3, 0x7f120333

    .line 184
    invoke-virtual {p2, p3}, Lcom/app/orsozoxi/SearchResultActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lcom/app/orsozoxi/SearchResultActivity$2$1$1;

    invoke-direct {p3, p0}, Lcom/app/orsozoxi/SearchResultActivity$2$1$1;-><init>(Lcom/app/orsozoxi/SearchResultActivity$2$1;)V

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 189
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
