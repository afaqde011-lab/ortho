.class public Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "AgpyaRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SimpleViewHolder"
.end annotation


# instance fields
.field public final legendName:Landroid/widget/TextView;

.field public mItem:Lcom/app/orsozoxi/Beans/Bible;

.field final synthetic this$0:Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;

.field public final we:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->this$0:Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;

    .line 112
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f090080

    .line 114
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->legendName:Landroid/widget/TextView;

    const p1, 0x7f0901c2

    .line 115
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->we:Landroid/widget/TextView;

    return-void
.end method
