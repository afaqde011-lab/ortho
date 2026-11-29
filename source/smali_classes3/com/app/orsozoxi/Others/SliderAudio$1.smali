.class Lcom/app/orsozoxi/Others/SliderAudio$1;
.super Ljava/lang/Object;
.source "SliderAudio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Others/SliderAudio;->setValue(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Others/SliderAudio;

.field final synthetic val$value:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Others/SliderAudio;I)V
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

    .line 73
    iput-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio$1;->this$0:Lcom/app/orsozoxi/Others/SliderAudio;

    iput p2, p0, Lcom/app/orsozoxi/Others/SliderAudio$1;->val$value:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio$1;->this$0:Lcom/app/orsozoxi/Others/SliderAudio;

    iget v1, p0, Lcom/app/orsozoxi/Others/SliderAudio$1;->val$value:I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SliderAudio;->setValue(I)V

    return-void
.end method
