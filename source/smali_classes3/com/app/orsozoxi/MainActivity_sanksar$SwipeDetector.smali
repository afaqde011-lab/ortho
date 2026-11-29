.class Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "MainActivity_sanksar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/MainActivity_sanksar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SwipeDetector"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_sanksar;


# direct methods
.method private constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 949
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar;Lcom/app/orsozoxi/MainActivity_sanksar$1;)V
    .locals 0

    .line 949
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 5

    const/4 p4, 0x0

    if-eqz p1, :cond_7

    if-nez p2, :cond_0

    goto/16 :goto_0

    .line 957
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    .line 958
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    .line 961
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    return p4

    .line 966
    :cond_1
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x40200000    # 2.5f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    return p4

    .line 973
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x437a0000    # 250.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    return p4

    .line 979
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v0, v2

    cmpl-float v0, v0, v1

    const-string v2, "log"

    const/high16 v3, 0x43fa0000    # 500.0f

    const/4 v4, 0x1

    if-lez v0, :cond_5

    .line 980
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_5

    .line 982
    const-string p1, "left"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 983
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-lez p1, :cond_4

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    .line 984
    invoke-virtual {p1}, Landroid/widget/Spinner;->getCount()I

    move-result p1

    if-lt p1, v4, :cond_4

    .line 985
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    sub-int/2addr p2, v4

    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_4
    return v4

    .line 994
    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    sub-float/2addr p2, p1

    cmpl-float p1, p2, v1

    if-lez p1, :cond_7

    .line 995
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v3

    if-lez p1, :cond_7

    .line 997
    const-string p1, "right"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 998
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getCount()I

    move-result p2

    sub-int/2addr p2, v4

    if-ge p1, p2, :cond_6

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getCount()I

    move-result p1

    if-le p1, v4, :cond_6

    .line 1000
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p2, p2, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    add-int/2addr p2, v4

    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_6
    return v4

    :cond_7
    :goto_0
    return p4
.end method
