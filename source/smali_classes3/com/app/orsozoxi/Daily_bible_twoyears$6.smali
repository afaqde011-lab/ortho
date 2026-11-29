.class Lcom/app/orsozoxi/Daily_bible_twoyears$6;
.super Ljava/lang/Object;
.source "Daily_bible_twoyears.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Daily_bible_twoyears;->onCreate(Landroid/os/Bundle;)V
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

    .line 411
    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$6;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 416
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$6;->this$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    const/16 v0, 0x3e7

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->showDialog(I)V

    return-void
.end method
