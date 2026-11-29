.class public Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;
.super Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerviewViewHolder;
.source "PlaylistsUltimateRecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SimpleViewHolder"
.end annotation


# instance fields
.field public final mImageView:Landroid/widget/ImageView;

.field public final mNameTextView:Landroid/widget/TextView;

.field public final relativeLayout:Landroid/widget/RelativeLayout;

.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;Landroid/view/View;)V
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

    .line 135
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;->this$0:Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    .line 136
    invoke-direct {p0, p2}, Lcom/marshalchen/ultimaterecyclerview/UltimateRecyclerviewViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f0904ca

    .line 137
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;->mNameTextView:Landroid/widget/TextView;

    const p1, 0x7f0904de

    .line 138
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;->relativeLayout:Landroid/widget/RelativeLayout;

    const p1, 0x7f09020a

    .line 139
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter$SimpleViewHolder;->mImageView:Landroid/widget/ImageView;

    return-void
.end method
