.class Lcom/app/orsozoxi/MainActivityRadio$2;
.super Ljava/lang/Object;
.source "MainActivityRadio.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivityRadio;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivityRadio;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivityRadio;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$2;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 88
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$2;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    const/16 p2, 0x30

    invoke-static {p1, p2}, Lcom/app/orsozoxi/MainActivityRadio;->access$002(Lcom/app/orsozoxi/MainActivityRadio;I)I

    .line 89
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$2;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Radio/UtilFunctions;->listOfSongs(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object p1

    sput-object p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONGS_LIST:Ljava/util/ArrayList;

    .line 90
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivityRadio$2;->this$0:Lcom/app/orsozoxi/MainActivityRadio;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivityRadio;->access$100(Lcom/app/orsozoxi/MainActivityRadio;)V

    return-void
.end method
