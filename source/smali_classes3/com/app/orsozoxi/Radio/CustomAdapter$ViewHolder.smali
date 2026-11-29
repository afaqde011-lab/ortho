.class Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "CustomAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Radio/CustomAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field textViewArtist:Landroid/widget/TextView;

.field textViewDuration:Landroid/widget/TextView;

.field textViewSongName:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/app/orsozoxi/Radio/CustomAdapter;


# direct methods
.method private constructor <init>(Lcom/app/orsozoxi/Radio/CustomAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 28
    iput-object p1, p0, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;->this$0:Lcom/app/orsozoxi/Radio/CustomAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/app/orsozoxi/Radio/CustomAdapter;Lcom/app/orsozoxi/Radio/CustomAdapter$1;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Radio/CustomAdapter$ViewHolder;-><init>(Lcom/app/orsozoxi/Radio/CustomAdapter;)V

    return-void
.end method
