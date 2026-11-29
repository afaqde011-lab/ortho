.class Lcom/app/orsozoxi/MainActivity_sanksar$3$4;
.super Ljava/lang/Object;
.source "MainActivity_sanksar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_sanksar$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 217
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$4;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 222
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 223
    new-instance v0, Ljava/sql/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/sql/Date;-><init>(J)V

    .line 224
    invoke-virtual {v0}, Ljava/sql/Date;->toGMTString()Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    .line 226
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    const/4 v2, 0x2

    .line 227
    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    const/4 v3, 0x1

    .line 228
    aget-object v0, v0, v3

    .line 229
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$4;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iput v3, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->yearr:I

    .line 230
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$4;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    iput v2, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->monthh:I

    .line 231
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$4;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    iput p1, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->dayy:I

    .line 232
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$4;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const/16 v0, 0x3e7

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->showDialog(I)V

    return-void
.end method
