.class Lcom/app/orsozoxi/Others/PlayPauseView$1;
.super Landroid/util/Property;
.source "PlayPauseView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Others/PlayPauseView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Lcom/app/orsozoxi/Others/PlayPauseView;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public get(Lcom/app/orsozoxi/Others/PlayPauseView;)Ljava/lang/Integer;
    .locals 0

    .line 32
    invoke-static {p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->access$000(Lcom/app/orsozoxi/Others/PlayPauseView;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 29
    check-cast p1, Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Others/PlayPauseView$1;->get(Lcom/app/orsozoxi/Others/PlayPauseView;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/app/orsozoxi/Others/PlayPauseView;Ljava/lang/Integer;)V
    .locals 0

    .line 37
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Others/PlayPauseView;->access$100(Lcom/app/orsozoxi/Others/PlayPauseView;I)V

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 29
    check-cast p1, Lcom/app/orsozoxi/Others/PlayPauseView;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Others/PlayPauseView$1;->set(Lcom/app/orsozoxi/Others/PlayPauseView;Ljava/lang/Integer;)V

    return-void
.end method
