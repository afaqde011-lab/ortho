.class public Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "AgpyaRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private mItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;->mItems:Ljava/util/List;

    .line 33
    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;->activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;->mItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 8

    .line 46
    new-instance v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;-><init>(Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;Landroid/view/View;)V

    .line 47
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;->mItems:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/Bible;

    iput-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->mItem:Lcom/app/orsozoxi/Beans/Bible;

    .line 49
    iget-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->legendName:Landroid/widget/TextView;

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iget-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->we:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;->activity:Landroid/app/Activity;

    const v1, 0x1030046

    invoke-virtual {p1, p2, v1}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 52
    iget-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->we:Landroid/widget/TextView;

    iget-object p2, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->mItem:Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 55
    new-instance p2, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;->activity:Landroid/app/Activity;

    invoke-direct {p2, v1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-virtual {p2}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->open()Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;

    .line 58
    invoke-virtual {p2}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->fetchAll()Landroid/database/Cursor;

    move-result-object v1

    .line 59
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 61
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    :cond_0
    const/4 v2, 0x1

    .line 63
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 65
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "aya"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "ayahh"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->mItem:Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 66
    iget-object v5, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->mItem:Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 68
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "equals"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 70
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string/jumbo v4, "sim"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 71
    iget-object v3, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->we:Landroid/widget/TextView;

    const/high16 v4, -0x10000

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    iget-object v3, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->legendName:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    move v3, v2

    .line 74
    :cond_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 76
    :cond_2
    invoke-virtual {p2}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->close()V

    .line 77
    iget-object p2, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->we:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 78
    iget-object p2, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->legendName:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    if-nez v3, :cond_5

    .line 83
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;->activity:Landroid/app/Activity;

    const-class v1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p2, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 84
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const/4 p2, -0x1

    if-eqz p1, :cond_4

    .line 86
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_3

    .line 87
    iget-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->we:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 88
    iget-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->legendName:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 90
    :cond_3
    iget-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->we:Landroid/widget/TextView;

    const/high16 p2, -0x1000000

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    iget-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->legendName:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 94
    :cond_4
    iget-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->we:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 95
    iget-object p1, v0, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;->legendName:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_5
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 2

    .line 38
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0165

    const/4 v1, 0x0

    .line 39
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 40
    new-instance p2, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter$SimpleViewHolder;-><init>(Lcom/app/orsozoxi/Adapters/AgpyaRecyclerAdapter;Landroid/view/View;)V

    return-object p2
.end method
