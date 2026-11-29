.class Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;
.super Ljava/lang/Object;
.source "FlyBitch.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->addNewBubble(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

.field final synthetic val$bubbleView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

.field final synthetic val$msgStr:Ljava/lang/String;

.field final synthetic val$scrollView:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;Landroid/widget/ScrollView;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 273
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$scrollView:Landroid/widget/ScrollView;

    iput-object p3, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$bubbleView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    iput-object p4, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$msgStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 276
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-nez p1, :cond_0

    .line 277
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$scrollView:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    return-void

    .line 280
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$bubbleView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->isShown()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 282
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    const/16 v1, 0x3c

    const/16 v2, 0x14

    invoke-static {p1, v1, v2}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$100(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 285
    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$200(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/view/WindowManager;

    move-result-object v1

    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$bubbleView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    invoke-interface {v1, v2, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 286
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$scrollView:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 288
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$bubbleView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    const v1, 0x7f0904c2

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 289
    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$msgStr:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    new-instance v1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 292
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v2}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$300(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 293
    iget-object v2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {v2}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$300(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 295
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->val$bubbleView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    const v1, 0x7f0904b8

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 296
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 299
    :try_start_0
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$400(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/os/Vibrator;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 300
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$400(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/os/Vibrator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Vibrator;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 304
    :catch_0
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 307
    :try_start_1
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 312
    :catch_1
    :try_start_2
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_3
    return-void

    .line 322
    :cond_4
    const-string p1, "chathead"

    const-string v0, "is show false"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
