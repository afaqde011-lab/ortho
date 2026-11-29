.class Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;
.super Ljava/lang/Object;
.source "PsalmodyListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    iput p2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 88
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 90
    const-string/jumbo v0, "\u0647\u0644 \u062a\u0631\u064a\u062f \u062d\u0630\u0641 \u0627\u0644\u0642\u0627\u0626\u0645\u0629 \u061f"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v0, 0x1080027

    .line 93
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 96
    new-instance v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;-><init>(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;)V

    const-string/jumbo v1, "\u0645\u0648\u0627\u0641\u0642"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 153
    new-instance v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$2;-><init>(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;)V

    const-string/jumbo v1, "\u0627\u0644\u063a\u0627\u0621"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 156
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
