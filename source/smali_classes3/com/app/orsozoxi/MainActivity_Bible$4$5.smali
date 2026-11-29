.class Lcom/app/orsozoxi/MainActivity_Bible$4$5;
.super Ljava/lang/Object;
.source "MainActivity_Bible.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_Bible$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_Bible$4;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 684
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 690
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    .line 691
    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/NonScrollListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide p1

    long-to-int p1, p1

    .line 695
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result p2

    const/4 p4, 0x1

    add-int/2addr p2, p4

    .line 696
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    add-int/lit8 v0, p1, 0x1

    iput v0, p5, Lcom/app/orsozoxi/MainActivity_Bible;->currentayah:I

    const/4 p5, 0x0

    move v0, p5

    move v1, v0

    .line 698
    :goto_0
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 699
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->currentayah:I

    if-ne v2, v3, :cond_0

    .line 701
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move v1, p4

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    if-nez v1, :cond_3

    .line 710
    new-instance p4, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-direct {p4}, Lcom/app/orsozoxi/Beans/Ayat;-><init>()V

    .line 711
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    invoke-interface {p5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    .line 712
    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    .line 711
    invoke-virtual {p4, p1}, Lcom/app/orsozoxi/Beans/Ayat;->setAyah(Ljava/lang/String;)V

    .line 713
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->currentayah:I

    invoke-virtual {p4, p1}, Lcom/app/orsozoxi/Beans/Ayat;->setAyahNum(I)V

    .line 714
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-nez p1, :cond_2

    .line 715
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1400(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result p1

    invoke-virtual {p4, p1}, Lcom/app/orsozoxi/Beans/Ayat;->setBookId(I)V

    goto :goto_1

    .line 717
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1400(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result p1

    invoke-virtual {p4, p1}, Lcom/app/orsozoxi/Beans/Ayat;->setBookId(I)V

    .line 718
    :goto_1
    invoke-virtual {p4, p2}, Lcom/app/orsozoxi/Beans/Ayat;->setBookNum(I)V

    .line 719
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 720
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 724
    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p5, p1, :cond_5

    .line 725
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-virtual {p1, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, p3, :cond_4

    .line 726
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-virtual {p1, p5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_4
    add-int/lit8 p5, p5, 0x1

    goto :goto_2

    .line 729
    :cond_5
    :goto_3
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v1, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, p2, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v4, p2, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v5, p2, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    .line 731
    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    move-result-object v7

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1100(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result v8

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v9

    const v2, 0x7f0c0165

    move v6, p3

    invoke-direct/range {v0 .. v9}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;-><init>(Landroid/app/Activity;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;ILcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;ZI)V

    iput-object v0, p1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    .line 733
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 734
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->notifyDataSetChanged()V

    .line 738
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$5;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/app/orsozoxi/Views/NonScrollListView;->setSelection(I)V

    return-void
.end method
