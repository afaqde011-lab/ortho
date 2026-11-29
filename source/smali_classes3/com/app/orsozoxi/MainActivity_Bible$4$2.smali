.class Lcom/app/orsozoxi/MainActivity_Bible$4$2;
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

    .line 427
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 435
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const/4 p2, 0x0

    if-nez p1, :cond_0

    .line 436
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1300(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_0

    .line 439
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    const/16 p3, 0x2d

    if-eq p1, p3, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 440
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    const/16 p3, 0x2c

    if-eq p1, p3, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 441
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    const/16 p3, 0x10

    if-eq p1, p3, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 442
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    const/16 p3, 0x11

    if-eq p1, p3, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 443
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    const/16 p3, 0x18

    if-eq p1, p3, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 444
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    const/16 p3, 0x19

    if-eq p1, p3, :cond_1

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 445
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    const/16 p3, 0x1d

    if-ne p1, p3, :cond_2

    .line 446
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1300(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/widget/CheckBox;

    move-result-object p1

    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 449
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1300(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 452
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1100(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result p1

    const-string p3, ""

    const-string p4, "1"

    const/4 p5, 0x1

    if-eqz p1, :cond_5

    .line 454
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-nez p1, :cond_3

    .line 455
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    add-int/lit8 v0, v0, 0x2e

    invoke-static {p1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1402(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    goto :goto_1

    .line 457
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1402(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 459
    :goto_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1400(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v0

    add-int/2addr v0, p5

    invoke-static {p1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1502(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 461
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getBookChapters(I)V

    .line 463
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->bookPathChapters:I

    iput v0, p1, Lcom/app/orsozoxi/MainActivity_Bible;->chaptersnumbers:I

    .line 464
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->chaptersnumbers:I

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p1, Lcom/app/orsozoxi/MainActivity_Bible;->arabibleglaves:[Ljava/lang/String;

    .line 467
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->arabibleglaves:[Ljava/lang/String;

    aput-object p4, p1, p2

    .line 468
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->chaptersnumbers:I

    if-ge p5, p1, :cond_4

    .line 469
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->arabibleglaves:[Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v0, p5, 0x1

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    aput-object p4, p1, p5

    move p5, v0

    goto :goto_2

    .line 471
    :cond_4
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible;->arabibleglaves:[Ljava/lang/String;

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/MainActivity_Bible;->setspinnn([Ljava/lang/String;)V

    .line 472
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput p2, p1, Lcom/app/orsozoxi/MainActivity_Bible;->chaptersnumbers:I

    .line 476
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1600(Lcom/app/orsozoxi/MainActivity_Bible;)V

    return-void

    .line 480
    :cond_5
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getBookChapters(I)V

    .line 482
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-nez p1, :cond_6

    .line 483
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    add-int/lit8 v0, v0, 0x2e

    invoke-static {p1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1402(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    goto :goto_3

    .line 485
    :cond_6
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1402(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 487
    :goto_3
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1400(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v0

    add-int/2addr v0, p5

    invoke-static {p1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1502(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 489
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->bookPathChapters:I

    iput v0, p1, Lcom/app/orsozoxi/MainActivity_Bible;->chaptersnumbers:I

    .line 490
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->chaptersnumbers:I

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p1, Lcom/app/orsozoxi/MainActivity_Bible;->arabibleglaves:[Ljava/lang/String;

    .line 493
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->arabibleglaves:[Ljava/lang/String;

    aput-object p4, p1, p2

    .line 494
    :goto_4
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->chaptersnumbers:I

    if-ge p5, p1, :cond_7

    .line 495
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->arabibleglaves:[Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v0, p5, 0x1

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    aput-object p4, p1, p5

    move p5, v0

    goto :goto_4

    .line 497
    :cond_7
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p3, p3, Lcom/app/orsozoxi/MainActivity_Bible;->arabibleglaves:[Ljava/lang/String;

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/MainActivity_Bible;->setspinnn([Ljava/lang/String;)V

    .line 498
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$2;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput p2, p1, Lcom/app/orsozoxi/MainActivity_Bible;->chaptersnumbers:I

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
