.class Lcom/app/orsozoxi/Daily_bible_twoyears$9;
.super Ljava/lang/Object;
.source "Daily_bible_twoyears.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Daily_bible_twoyears;->initFloating()V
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

    .line 1894
    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$9;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1898
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$9;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    invoke-static {p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->access$000(Lcom/app/orsozoxi/Daily_bible_twoyears;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void
.end method
