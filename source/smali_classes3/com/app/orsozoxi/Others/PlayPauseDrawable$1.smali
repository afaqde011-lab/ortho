.class Lcom/app/orsozoxi/Others/PlayPauseDrawable$1;
.super Landroid/util/Property;
.source "PlayPauseDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Others/PlayPauseDrawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Lcom/app/orsozoxi/Others/PlayPauseDrawable;",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public get(Lcom/app/orsozoxi/Others/PlayPauseDrawable;)Ljava/lang/Float;
    .locals 0

    .line 23
    invoke-static {p1}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->access$000(Lcom/app/orsozoxi/Others/PlayPauseDrawable;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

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

    .line 20
    check-cast p1, Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Others/PlayPauseDrawable$1;->get(Lcom/app/orsozoxi/Others/PlayPauseDrawable;)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/app/orsozoxi/Others/PlayPauseDrawable;Ljava/lang/Float;)V
    .locals 0

    .line 28
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->access$100(Lcom/app/orsozoxi/Others/PlayPauseDrawable;F)V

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

    .line 20
    check-cast p1, Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Others/PlayPauseDrawable$1;->set(Lcom/app/orsozoxi/Others/PlayPauseDrawable;Ljava/lang/Float;)V

    return-void
.end method
