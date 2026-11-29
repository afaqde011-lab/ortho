.class Lcom/app/orsozoxi/MainActivity_Bible$4$6;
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

    .line 760
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$6;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 766
    const-string p1, "\n"

    .line 0
    const-string p2, "A+"

    .line 767
    const-string p4, "asks spin 0"

    const-string p5, "orso"

    invoke-static {p5, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    :try_start_0
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$6;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {p4}, Lcom/app/orsozoxi/MainActivity_Bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p4

    const-string v0, "daily/asks.xml"

    invoke-virtual {p4, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p4

    .line 770
    invoke-virtual {p4}, Ljava/io/InputStream;->available()I

    move-result v0

    .line 771
    new-array v0, v0, [B

    .line 772
    invoke-virtual {p4, v0}, Ljava/io/InputStream;->read([B)I

    .line 773
    new-instance p4, Ljava/lang/String;

    invoke-direct {p4, v0}, Ljava/lang/String;-><init>([B)V

    add-int/lit8 v0, p3, 0x1

    .line 776
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x6

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    const/16 v1, 0x2f

    if-ge v0, v1, :cond_0

    .line 778
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$6;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f12030d

    invoke-static {p1, p2, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 782
    :cond_0
    const-string v0, "asks spin 1"

    invoke-static {p5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    invoke-virtual {p4, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p5, 0x0

    .line 784
    const-string v0, ""

    move v1, p5

    move-object v3, v0

    :goto_0
    :try_start_1
    array-length v4, p4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v5, "+++"

    if-ge p5, v4, :cond_4

    .line 786
    :try_start_2
    aget-object v4, p4, p5

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 787
    const-string v6, "M"

    const-string v7, "A"

    invoke-virtual {p2, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    .line 794
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 796
    :cond_2
    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    .line 802
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$6;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$2000(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 804
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$6;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const-class p4, Lcom/app/orsozoxi/TafserActivity;

    invoke-direct {p1, p2, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 807
    const-string/jumbo p2, "tafser"

    invoke-virtual {v3, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 808
    const-string/jumbo p2, "tafserList"

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 810
    const-string/jumbo p2, "title"

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$6;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v0, 0x7f120375

    invoke-virtual {p5, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, " "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$6;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    aget-object p3, p5, p3

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 811
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$6;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 814
    :cond_5
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$6;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$2002(Lcom/app/orsozoxi/MainActivity_Bible;Z)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 819
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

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
