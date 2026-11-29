.class Lcom/app/orsozoxi/PuzzleActivity$2;
.super Ljava/lang/Object;
.source "PuzzleActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/PuzzleActivity;->changeTiling()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/PuzzleActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/PuzzleActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 450
    iput-object p1, p0, Lcom/app/orsozoxi/PuzzleActivity$2;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 454
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity$2;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    add-int/lit8 p2, p2, 0x2

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lcom/app/orsozoxi/PuzzleActivity;->setPuzzleSize(IZ)V

    .line 455
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
