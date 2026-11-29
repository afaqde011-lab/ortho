.class Lcom/app/orsozoxi/MainActivity_Bible$4$3;
.super Ljava/lang/Object;
.source "MainActivity_Bible.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

    .line 522
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 10

    .line 527
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1, p2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1102(Lcom/app/orsozoxi/MainActivity_Bible;Z)Z

    .line 529
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1100(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 532
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-nez p1, :cond_0

    .line 533
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    add-int/lit8 p1, p1, 0x2e

    goto :goto_0

    .line 535
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 537
    :goto_0
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    add-int/lit8 p1, p1, 0x1

    invoke-static {p2, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1502(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 541
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1600(Lcom/app/orsozoxi/MainActivity_Bible;)V

    return-void

    .line 545
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v1, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, p2, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v4, p2, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v5, p2, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget v6, p2, Lcom/app/orsozoxi/MainActivity_Bible;->currentayah:I

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    .line 547
    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    move-result-object v7

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1100(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result v8

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v9

    const v2, 0x7f0c0165

    invoke-direct/range {v0 .. v9}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;-><init>(Landroid/app/Activity;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;ILcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;ZI)V

    iput-object v0, p1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    .line 548
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 549
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->notifyDataSetChanged()V

    .line 552
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$3;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const p2, 0x7f0904df

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const/4 p2, 0x0

    .line 553
    invoke-virtual {p1, p2, p2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    return-void
.end method
