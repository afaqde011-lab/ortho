.class Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;
.super Ljava/lang/Object;
.source "MainActivity_mdaya7.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_mdaya7$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_mdaya7$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 169
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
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

    .line 175
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->access$400(Lcom/app/orsozoxi/MainActivity_mdaya7$2;)Landroid/widget/Spinner;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 176
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_mdaya7;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    const/4 p3, 0x0

    if-nez p1, :cond_1

    .line 180
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs1:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 181
    :goto_0
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs1:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_0

    .line 183
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs1:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 185
    :cond_0
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles1:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_1
    const/4 p4, 0x1

    if-ne p1, p4, :cond_3

    .line 189
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs2:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 190
    :goto_1
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs2:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_2

    .line 192
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs2:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_1

    .line 194
    :cond_2
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles2:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_3
    const/4 p4, 0x2

    if-ne p1, p4, :cond_5

    .line 198
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs3:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 199
    :goto_2
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs3:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_4

    .line 201
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs3:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_2

    .line 203
    :cond_4
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles3:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_5
    const/4 p4, 0x3

    if-ne p1, p4, :cond_7

    .line 207
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs4:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 208
    :goto_3
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs4:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_6

    .line 210
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs4:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_3

    .line 212
    :cond_6
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles4:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_7
    const/4 p4, 0x4

    if-ne p1, p4, :cond_9

    .line 216
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs6:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 217
    :goto_4
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs6:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_8

    .line 219
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs6:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_4

    .line 221
    :cond_8
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles6:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_9
    const/4 p4, 0x5

    if-ne p1, p4, :cond_b

    .line 225
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs8:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 226
    :goto_5
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs8:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_a

    .line 228
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs8:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_5

    .line 230
    :cond_a
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles8:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_b
    const/4 p4, 0x6

    if-ne p1, p4, :cond_d

    .line 234
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs10:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 235
    :goto_6
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs10:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_c

    .line 237
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs10:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_6

    .line 239
    :cond_c
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles10:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_d
    const/4 p4, 0x7

    if-ne p1, p4, :cond_f

    .line 243
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs11:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 244
    :goto_7
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs11:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_e

    .line 246
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs11:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_7

    .line 248
    :cond_e
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles11:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_f
    const/16 p4, 0x8

    if-ne p1, p4, :cond_11

    .line 252
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs12:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 253
    :goto_8
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs12:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_10

    .line 255
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs12:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_8

    .line 257
    :cond_10
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles12:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_11
    const/16 p4, 0x9

    if-ne p1, p4, :cond_13

    .line 261
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs13:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 262
    :goto_9
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs13:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_12

    .line 264
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs13:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_9

    .line 266
    :cond_12
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles13:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_13
    const/16 p4, 0xa

    if-ne p1, p4, :cond_15

    .line 270
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs14:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 271
    :goto_a
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs14:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_14

    .line 273
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs14:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_a

    .line 275
    :cond_14
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles14:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_15
    const/16 p4, 0xb

    if-ne p1, p4, :cond_17

    .line 279
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs18:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 280
    :goto_b
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs18:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_16

    .line 282
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs18:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_b

    .line 284
    :cond_16
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles18:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_17
    const/16 p4, 0xc

    if-ne p1, p4, :cond_19

    .line 288
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs19:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 289
    :goto_c
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs19:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_18

    .line 291
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs19:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_c

    .line 293
    :cond_18
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles19:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_19
    const/16 p4, 0xd

    if-ne p1, p4, :cond_1b

    .line 297
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs20:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 298
    :goto_d
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs20:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_1a

    .line 300
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs20:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_d

    .line 302
    :cond_1a
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles20:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_1b
    const/16 p4, 0xe

    if-ne p1, p4, :cond_1d

    .line 306
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs21:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 307
    :goto_e
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs21:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_1c

    .line 309
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs21:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_e

    .line 311
    :cond_1c
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles21:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_1d
    const/16 p4, 0xf

    if-ne p1, p4, :cond_1f

    .line 315
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs22:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 316
    :goto_f
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs22:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_1e

    .line 318
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs22:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_f

    .line 320
    :cond_1e
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles22:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_1f
    const/16 p4, 0x10

    if-ne p1, p4, :cond_21

    .line 324
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs23:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 325
    :goto_10
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs23:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_20

    .line 327
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs23:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_10

    .line 329
    :cond_20
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles23:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_21
    const/16 p4, 0x11

    if-ne p1, p4, :cond_23

    .line 333
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs24:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 334
    :goto_11
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs24:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_22

    .line 336
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs24:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_11

    .line 338
    :cond_22
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles24:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_23
    const/16 p4, 0x12

    if-ne p1, p4, :cond_25

    .line 342
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs25:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 343
    :goto_12
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs25:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_24

    .line 345
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs25:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_12

    .line 347
    :cond_24
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles25:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_25
    const/16 p4, 0x13

    if-ne p1, p4, :cond_27

    .line 351
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs26:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 352
    :goto_13
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs26:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_26

    .line 354
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs26:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_13

    .line 356
    :cond_26
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles26:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto/16 :goto_16

    :cond_27
    const/16 p4, 0x14

    if-ne p1, p4, :cond_29

    .line 360
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs27:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 361
    :goto_14
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs27:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_28

    .line 363
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs27:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_14

    .line 365
    :cond_28
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles27:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto :goto_16

    :cond_29
    const/16 p4, 0x15

    if-ne p1, p4, :cond_2b

    .line 369
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs28:[[Ljava/lang/String;

    aget-object p1, p1, p2

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move p4, p3

    .line 370
    :goto_15
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs28:[[Ljava/lang/String;

    aget-object p5, p5, p2

    array-length p5, p5

    if-ge p4, p5, :cond_2a

    .line 372
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childs28:[[Ljava/lang/String;

    aget-object p5, p5, p2

    aget-object p5, p5, p4

    aput-object p5, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_15

    .line 374
    :cond_2a
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p4, p4, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object p5, p5, Lcom/app/orsozoxi/MainActivity_mdaya7;->childsFiles28:[[Ljava/lang/String;

    aget-object p2, p5, p2

    iput-object p2, p4, Lcom/app/orsozoxi/MainActivity_mdaya7;->selectedSubChild:[Ljava/lang/String;

    goto :goto_16

    :cond_2b
    const/4 p1, 0x0

    .line 376
    :goto_16
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/MainActivity_mdaya7;->setspinn([Ljava/lang/String;)V

    .line 377
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_mdaya7$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iput p3, p1, Lcom/app/orsozoxi/MainActivity_mdaya7;->chaptersnumbers:I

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
