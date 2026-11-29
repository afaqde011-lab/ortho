.class Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "MainActivity_Bible.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/MainActivity_Bible;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SwipeDetector"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_Bible;


# direct methods
.method private constructor <init>(Lcom/app/orsozoxi/MainActivity_Bible;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1486
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/app/orsozoxi/MainActivity_Bible$1;)V
    .locals 0

    .line 1486
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 18

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz p1, :cond_d

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 1496
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    .line 1497
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    .line 1500
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_1

    return v1

    .line 1505
    :cond_1
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x40200000    # 2.5f

    mul-float/2addr v3, v4

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2

    return v1

    .line 1512
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x437a0000    # 250.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_3

    return v1

    .line 1518
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    sub-float/2addr v2, v4

    cmpl-float v2, v2, v3

    const v4, 0x7f0904df

    const-string v5, "log"

    const/high16 v6, 0x43fa0000    # 500.0f

    const/4 v7, 0x1

    if-lez v2, :cond_8

    .line 1519
    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v6

    if-lez v2, :cond_8

    .line 1521
    const-string v2, "left"

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1523
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    if-lez v2, :cond_7

    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1524
    invoke-virtual {v2}, Landroid/widget/Spinner;->getCount()I

    move-result v2

    if-lt v2, v7, :cond_7

    .line 1525
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_6

    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_6

    move v2, v1

    .line 1527
    :goto_0
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 1528
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    move v2, v1

    .line 1530
    :goto_1
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 1531
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1533
    :cond_5
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v8, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    iget-object v9, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v11, v9, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v12, v3, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v13, v3, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    .line 1535
    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    move-result-object v15

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1100(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result v16

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v17

    const v10, 0x7f0c0165

    const/4 v14, -0x1

    invoke-direct/range {v8 .. v17}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;-><init>(Landroid/app/Activity;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;ILcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;ZI)V

    iput-object v8, v2, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    .line 1536
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v2

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1537
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->notifyDataSetChanged()V

    .line 1540
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 1541
    invoke-virtual {v2, v1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 1543
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setSelection(I)V

    .line 1546
    :cond_6
    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1802(Lcom/app/orsozoxi/MainActivity_Bible;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 1547
    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    .line 1548
    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    .line 1551
    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    sub-int/2addr v1, v7

    .line 1553
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v2, v1}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_7
    return v7

    .line 1561
    :cond_8
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    sub-float/2addr v2, v8

    cmpl-float v2, v2, v3

    if-lez v2, :cond_d

    .line 1562
    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v6

    if-lez v2, :cond_d

    .line 1564
    const-string v2, "right"

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1565
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getCount()I

    move-result v3

    sub-int/2addr v3, v7

    if-ge v2, v3, :cond_c

    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1566
    invoke-virtual {v2}, Landroid/widget/Spinner;->getCount()I

    move-result v2

    if-le v2, v7, :cond_c

    .line 1567
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_b

    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_b

    move v2, v1

    .line 1569
    :goto_2
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_9

    .line 1570
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_9
    move v2, v1

    .line 1572
    :goto_3
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_a

    .line 1573
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1575
    :cond_a
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v8, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    iget-object v9, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v11, v9, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v12, v3, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v13, v3, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    .line 1577
    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    move-result-object v15

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1100(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result v16

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v17

    const v10, 0x7f0c0165

    const/4 v14, -0x1

    invoke-direct/range {v8 .. v17}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;-><init>(Landroid/app/Activity;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;ILcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;ZI)V

    iput-object v8, v2, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    .line 1579
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v2

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1580
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->notifyDataSetChanged()V

    .line 1583
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 1584
    invoke-virtual {v2, v1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 1585
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setSelection(I)V

    .line 1588
    :cond_b
    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1802(Lcom/app/orsozoxi/MainActivity_Bible;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 1589
    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    .line 1590
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "next size"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1591
    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    .line 1594
    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    add-int/2addr v1, v7

    .line 1596
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v2, v1}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_c
    return v7

    :cond_d
    :goto_4
    return v1
.end method
