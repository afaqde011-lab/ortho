.class Lcom/app/orsozoxi/GamesBeans/ButtonView$1;
.super Ljava/lang/Object;
.source "ButtonView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/GamesBeans/ButtonView;-><init>(Lcom/app/orsozoxi/PuzzleActivity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/GamesBeans/ButtonView;

.field final synthetic val$btnMenu:Landroid/widget/ImageButton;

.field final synthetic val$context:Lcom/app/orsozoxi/PuzzleActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/GamesBeans/ButtonView;Lcom/app/orsozoxi/PuzzleActivity;Landroid/widget/ImageButton;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 56
    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/ButtonView$1;->this$0:Lcom/app/orsozoxi/GamesBeans/ButtonView;

    iput-object p2, p0, Lcom/app/orsozoxi/GamesBeans/ButtonView$1;->val$context:Lcom/app/orsozoxi/PuzzleActivity;

    iput-object p3, p0, Lcom/app/orsozoxi/GamesBeans/ButtonView$1;->val$btnMenu:Landroid/widget/ImageButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 60
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/ButtonView$1;->val$context:Lcom/app/orsozoxi/PuzzleActivity;

    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/ButtonView$1;->val$btnMenu:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/PuzzleActivity;->openContextMenu(Landroid/view/View;)V

    return-void
.end method
