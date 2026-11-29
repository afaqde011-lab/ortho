.class public final synthetic Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/Radio/SongService;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/Radio/SongService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda3;->f$0:Lcom/app/orsozoxi/Radio/SongService;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda3;->f$0:Lcom/app/orsozoxi/Radio/SongService;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Radio/SongService;->lambda$onCreate$0$com-app-orsozoxi-Radio-SongService(Landroid/media/MediaPlayer;)V

    return-void
.end method
