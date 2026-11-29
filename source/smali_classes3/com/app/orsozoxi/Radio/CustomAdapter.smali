.class public Lcom/app/orsozoxi/Radio/CustomAdapter;
.super Landroid/widget/ArrayAdapter;
.source "CustomAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/app/orsozoxi/Radio/MediaItem;",
        ">;"
    }
.end annotation


# instance fields
.field context:Landroid/content/Context;

.field holder:Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

.field inflator:Landroid/view/LayoutInflater;

.field listOfSongs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Radio/MediaItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Radio/MediaItem;",
            ">;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 23
    iput-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->listOfSongs:Ljava/util/ArrayList;

    .line 24
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->context:Landroid/content/Context;

    .line 25
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->inflator:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 38
    iget-object p2, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->inflator:Landroid/view/LayoutInflater;

    const v0, 0x7f0c0080

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 39
    new-instance p3, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p3, p0, v0}, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;-><init>(Lcom/app/orsozoxi/Radio/CustomAdapter;Lcom/app/orsozoxi/Radio/CustomAdapter$1;)V

    iput-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->holder:Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    const v0, 0x7f090481

    .line 40
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;->textViewSongName:Landroid/widget/TextView;

    .line 41
    iget-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->holder:Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    const v0, 0x7f09047e

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;->textViewArtist:Landroid/widget/TextView;

    .line 42
    iget-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->holder:Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    const v0, 0x7f09047f

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;->textViewDuration:Landroid/widget/TextView;

    .line 43
    iget-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->holder:Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 45
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    iput-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->holder:Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    .line 47
    :goto_0
    iget-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->listOfSongs:Ljava/util/ArrayList;

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Radio/MediaItem;

    .line 48
    iget-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->holder:Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    iget-object p3, p3, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;->textViewSongName:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    iget-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->holder:Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    iget-object p3, p3, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;->textViewArtist:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getAlbum()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getArtist()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    iget-object p3, p0, Lcom/app/orsozoxi/Radio/CustomAdapter;->holder:Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;

    iget-object p3, p3, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;->textViewDuration:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Radio/MediaItem;->getDuration()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Radio/UtilFunctions;->getDuration(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
