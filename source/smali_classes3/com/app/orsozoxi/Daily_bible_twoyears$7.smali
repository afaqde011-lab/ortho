.class Lcom/app/orsozoxi/Daily_bible_twoyears$7;
.super Ljava/lang/Object;
.source "Daily_bible_twoyears.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Daily_bible_twoyears;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 422
    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$7;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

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

    .line 427
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$7;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    iput p3, p1, Lcom/app/orsozoxi/Daily_bible_twoyears;->pos:I

    .line 428
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$7;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->highlight()V

    const/4 p1, 0x1

    return p1
.end method
