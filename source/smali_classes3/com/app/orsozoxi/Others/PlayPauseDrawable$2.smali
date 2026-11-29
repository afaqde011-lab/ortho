.class Lcom/app/orsozoxi/Others/PlayPauseDrawable$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PlayPauseDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Others/PlayPauseDrawable;->getPausePlayAnimator()Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Others/PlayPauseDrawable;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Others/PlayPauseDrawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 128
    iput-object p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable$2;->this$0:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 131
    iget-object p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable$2;->this$0:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    invoke-static {p1}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->access$200(Lcom/app/orsozoxi/Others/PlayPauseDrawable;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->access$202(Lcom/app/orsozoxi/Others/PlayPauseDrawable;Z)Z

    return-void
.end method
