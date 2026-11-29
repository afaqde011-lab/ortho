.class Lcom/app/orsozoxi/MainActivity_Bible$4$7;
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

    .line 830
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$7;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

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

    .line 836
    const-string p1, "\n"

    .line 0
    const-string p2, "M+"

    .line 839
    :try_start_0
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$7;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {p4}, Lcom/app/orsozoxi/MainActivity_Bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p4

    const-string p5, "daily/intro.xml"

    invoke-virtual {p4, p5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p4

    .line 840
    invoke-virtual {p4}, Ljava/io/InputStream;->available()I

    move-result p5

    .line 841
    new-array p5, p5, [B

    .line 842
    invoke-virtual {p4, p5}, Ljava/io/InputStream;->read([B)I

    .line 843
    new-instance p4, Ljava/lang/String;

    invoke-direct {p4, p5}, Ljava/lang/String;-><init>([B)V

    .line 845
    invoke-virtual {p4, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p4

    add-int/lit8 p5, p3, 0x1

    .line 849
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 850
    const-string p5, ""

    const/4 v0, 0x0

    move-object v2, p5

    move v1, v0

    :goto_0
    :try_start_1
    array-length v3, p4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v4, "+++"

    const/4 v5, 0x1

    if-ge v0, v3, :cond_3

    .line 852
    :try_start_2
    aget-object v3, p4, v0

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 853
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v1, v5

    goto :goto_1

    :cond_0
    if-eqz v1, :cond_1

    .line 860
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 862
    :cond_1
    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 867
    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$7;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$2100(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 869
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$7;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const-class p4, Lcom/app/orsozoxi/TafserActivity;

    invoke-direct {p1, p2, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 872
    const-string/jumbo p2, "tafser"

    invoke-virtual {v2, v4, p5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 873
    const-string/jumbo p2, "tafserList"

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 875
    const-string/jumbo p2, "title"

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$7;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v0, 0x7f1201f3

    invoke-virtual {p5, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, " "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$7;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    aget-object p3, p5, p3

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 876
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$7;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 879
    :cond_4
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$7;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {p1, v5}, Lcom/app/orsozoxi/MainActivity_Bible;->access$2102(Lcom/app/orsozoxi/MainActivity_Bible;Z)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 882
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
