.class Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;
.super Lcom/app/orsozoxi/Views/NoUnderlineClickableSpan;
.source "BibleFunctions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions;->setAyahWithShawahedText(Landroid/app/Activity;Ljava/util/ArrayList;Landroid/view/View;Ljava/lang/String;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$ayahTextView:Landroid/widget/TextView;

.field final synthetic val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/app/orsozoxi/ShawahedBeans/Shahed;Landroid/widget/TextView;)V
    .locals 0

    .line 442
    iput-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    iput-object p3, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$ayahTextView:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/app/orsozoxi/Views/NoUnderlineClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 448
    iget-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getSafrId()I

    move-result v0

    iget-object v1, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v1}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAs7a7Id()I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions;->getAs7a7AyatAllSequenceDifferentOld(Landroid/app/Activity;II)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 449
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 452
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getStatus()I

    move-result v0

    const-string v1, "\n"

    const-string/jumbo v2, "\u0647\u0630\u0627 \u0627\u0644\u0634\u0627\u0647\u062f \u063a\u064a\u0631 \u0635\u062d\u064a\u062d"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, ""

    if-ne v0, v4, :cond_0

    .line 454
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAyat()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v6, 0x2

    if-lt v0, v6, :cond_4

    .line 456
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAyat()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-gt v0, v6, :cond_4

    .line 458
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAyat()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move-object v2, v5

    :goto_0
    iget-object v3, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v3}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAyat()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gt v0, v3, :cond_4

    add-int/lit8 v3, v0, -0x1

    .line 460
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 461
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 470
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getStatus()I

    move-result v0

    const/4 v6, 0x3

    if-ne v0, v6, :cond_1

    move-object v2, v5

    .line 472
    :goto_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gt v3, v0, :cond_4

    .line 474
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 475
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 480
    :cond_1
    :goto_2
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAyat()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v3, v0, :cond_3

    .line 482
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAyat()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v0, v6, :cond_2

    .line 484
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAyat()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 485
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 488
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    move-object v5, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    move-object v2, v5

    .line 494
    :cond_4
    iget-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$ayahTextView:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    .line 495
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 497
    :cond_5
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u0627\u0644\u0634\u0627\u0647\u062f ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    .line 498
    invoke-virtual {v1}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getFillShahed()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")\n\u0627\u0644\u0631\u0627\u0628\u0637: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v1}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getWord()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 499
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;-><init>(Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;)V

    .line 500
    const-string/jumbo v1, "\u0627\u0630\u0647\u0628 \u0644\u0644\u0634\u0627\u0647\u062f"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$1;-><init>(Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;)V

    .line 518
    const-string/jumbo v1, "\u062e\u0631\u0648\u062c"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 523
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_6
    return-void
.end method
