.class Lcom/app/orsozoxi/MainActivity_Bible$4$4;
.super Ljava/lang/Object;
.source "MainActivity_Bible.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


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

    .line 627
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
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

    .line 632
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1700(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/media/MediaPlayer;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1700(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 633
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1700(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->stop()V

    .line 634
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1700(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 635
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const p2, 0x7f0900c5

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0800b0

    .line 636
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 640
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_3

    move p1, p2

    .line 641
    :goto_0
    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p1, p3, :cond_1

    .line 642
    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    move p1, p2

    .line 644
    :goto_1
    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p1, p3, :cond_2

    .line 645
    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 647
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v1, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, p3, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v4, p3, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v5, p3, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    .line 649
    invoke-static {p3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    move-result-object v7

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1100(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result v8

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v9

    const v2, 0x7f0c0165

    const/4 v6, -0x1

    invoke-direct/range {v0 .. v9}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;-><init>(Landroid/app/Activity;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;ILcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;ZI)V

    iput-object v0, p1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    .line 650
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 651
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->notifyDataSetChanged()V

    .line 652
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setSelection(I)V

    .line 655
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const p3, 0x7f0904df

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 656
    invoke-virtual {p1, p2, p2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 659
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1, p3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1802(Lcom/app/orsozoxi/MainActivity_Bible;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 660
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p1, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    .line 661
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "chapter="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "bib"

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarked:Z

    if-eqz p1, :cond_4

    .line 664
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 665
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput-boolean p2, p1, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarked:Z

    goto :goto_2

    .line 669
    :cond_4
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    invoke-static {p1, p2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1202(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 672
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1400(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result p2

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$4;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Lcom/app/orsozoxi/MainActivity_Bible;->updatelistOld(II)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
