.class Lcom/app/orsozoxi/AgpyaActivity$5$2;
.super Ljava/lang/Object;
.source "AgpyaActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AgpyaActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/AgpyaActivity$5;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AgpyaActivity$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 376
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 382
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p1, p1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object p1, p1, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 384
    iget-object p2, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p2, p2, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {p2, p1}, Lcom/app/orsozoxi/AgpyaActivity;->access$700(Lcom/app/orsozoxi/AgpyaActivity;I)V

    .line 386
    iget-object p2, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p2, p2, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object p2, p2, Lcom/app/orsozoxi/AgpyaActivity;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const/4 p4, 0x0

    if-eqz p3, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 388
    const-string p5, "\\+"

    invoke-virtual {p3, p5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 389
    aget-object p3, p3, p4

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    if-ne p1, p3, :cond_0

    .line 390
    iget-object p3, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p3, p3, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget p4, p3, Lcom/app/orsozoxi/AgpyaActivity;->chaptersnumbers:I

    add-int/lit8 p4, p4, 0x1

    iput p4, p3, Lcom/app/orsozoxi/AgpyaActivity;->chaptersnumbers:I

    goto :goto_0

    .line 395
    :cond_1
    iget-object p2, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p2, p2, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget p2, p2, Lcom/app/orsozoxi/AgpyaActivity;->chaptersnumbers:I

    new-array p2, p2, [Ljava/lang/String;

    .line 396
    iget-object p3, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p3, p3, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object p3, p3, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move p3, p4

    .line 398
    :goto_1
    iget-object p5, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p5, p5, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object p5, p5, Lcom/app/orsozoxi/AgpyaActivity;->sp2:Ljava/util/ArrayList;

    invoke-virtual {p5}, Ljava/util/ArrayList;->size()I

    move-result p5

    if-ge p3, p5, :cond_3

    if-ne p1, p3, :cond_2

    .line 400
    iget-object p5, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p5, p5, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object p5, p5, Lcom/app/orsozoxi/AgpyaActivity;->sp2:Ljava/util/ArrayList;

    invoke-virtual {p5, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/String;

    const-string v0, "@"

    invoke-virtual {p5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p5

    move v0, p4

    .line 401
    :goto_2
    array-length v1, p5

    if-ge v0, v1, :cond_2

    .line 402
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "chaptersnumbers:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, p5, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 404
    aget-object v1, p5, v0

    aput-object v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 408
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p1, p1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/AgpyaActivity;->setspinn([Ljava/lang/String;)V

    .line 409
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$5$2;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p1, p1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iput p4, p1, Lcom/app/orsozoxi/AgpyaActivity;->chaptersnumbers:I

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
