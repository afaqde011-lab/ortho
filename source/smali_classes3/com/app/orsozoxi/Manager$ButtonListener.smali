.class Lcom/app/orsozoxi/Manager$ButtonListener;
.super Ljava/lang/Object;
.source "Manager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Manager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Manager;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Manager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 238
    iput-object p1, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private turnCard(Landroid/widget/Button;II)V
    .locals 2

    .line 256
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$500(Lcom/app/orsozoxi/Manager;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v1}, Lcom/app/orsozoxi/Manager;->access$400(Lcom/app/orsozoxi/Manager;)[[I

    move-result-object v1

    aget-object v1, v1, p2

    aget v1, v1, p3

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 258
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v0

    if-nez v0, :cond_0

    .line 259
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    new-instance v1, Lcom/app/orsozoxi/Beans/Card;

    invoke-direct {v1, p1, p2, p3}, Lcom/app/orsozoxi/Beans/Card;-><init>(Landroid/widget/Button;II)V

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Manager;->access$202(Lcom/app/orsozoxi/Manager;Lcom/app/orsozoxi/Beans/Card;)Lcom/app/orsozoxi/Beans/Card;

    return-void

    .line 263
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v0

    iget v0, v0, Lcom/app/orsozoxi/Beans/Card;->x:I

    if-ne v0, p2, :cond_1

    iget-object v0, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v0}, Lcom/app/orsozoxi/Manager;->access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v0

    iget v0, v0, Lcom/app/orsozoxi/Beans/Card;->y:I

    if-ne v0, p3, :cond_1

    return-void

    .line 267
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    new-instance v1, Lcom/app/orsozoxi/Beans/Card;

    invoke-direct {v1, p1, p2, p3}, Lcom/app/orsozoxi/Beans/Card;-><init>(Landroid/widget/Button;II)V

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Manager;->access$302(Lcom/app/orsozoxi/Manager;Lcom/app/orsozoxi/Beans/Card;)Lcom/app/orsozoxi/Beans/Card;

    .line 269
    iget-object p1, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    iget p2, p1, Lcom/app/orsozoxi/Manager;->turns:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lcom/app/orsozoxi/Manager;->turns:I

    .line 270
    iget-object p1, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    const p2, 0x7f0904af

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Manager;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Tries: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    iget p3, p3, Lcom/app/orsozoxi/Manager;->turns:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 273
    new-instance p1, Lcom/app/orsozoxi/Manager$ButtonListener$1;

    invoke-direct {p1, p0}, Lcom/app/orsozoxi/Manager$ButtonListener$1;-><init>(Lcom/app/orsozoxi/Manager$ButtonListener;)V

    .line 288
    new-instance p2, Ljava/util/Timer;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Ljava/util/Timer;-><init>(Z)V

    const-wide/16 v0, 0x514

    .line 289
    invoke-virtual {p2, p1, v0, v1}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 243
    invoke-static {}, Lcom/app/orsozoxi/Manager;->access$100()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 244
    :try_start_0
    iget-object v1, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v1}, Lcom/app/orsozoxi/Manager;->access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/Manager$ButtonListener;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {v1}, Lcom/app/orsozoxi/Manager;->access$300(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 245
    monitor-exit v0

    return-void

    .line 247
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    .line 248
    div-int/lit8 v2, v1, 0x64

    .line 249
    rem-int/lit8 v1, v1, 0x64

    .line 250
    check-cast p1, Landroid/widget/Button;

    invoke-direct {p0, p1, v2, v1}, Lcom/app/orsozoxi/Manager$ButtonListener;->turnCard(Landroid/widget/Button;II)V

    .line 251
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
