.class Lcom/app/orsozoxi/Daily_bible$6;
.super Ljava/lang/Object;
.source "Daily_bible.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Daily_bible;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Daily_bible;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Daily_bible;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 399
    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible$6;->this$0:Lcom/app/orsozoxi/Daily_bible;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 403
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible$6;->this$0:Lcom/app/orsozoxi/Daily_bible;

    iput p3, p1, Lcom/app/orsozoxi/Daily_bible;->pos:I

    .line 404
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible$6;->this$0:Lcom/app/orsozoxi/Daily_bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Daily_bible;->highlight()V

    const/4 p1, 0x0

    return p1
.end method
