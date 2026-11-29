.class Lcom/app/orsozoxi/Alarm/Alarm$1;
.super Ljava/lang/Object;
.source "Alarm.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Alarm;->getRepeatDaysString(Landroid/content/Context;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/app/orsozoxi/Alarm/Alarm$Day;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Alarm;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Alarm;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 272
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Alarm$1;->this$0:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/app/orsozoxi/Alarm/Alarm$Day;Lcom/app/orsozoxi/Alarm/Alarm$Day;)I
    .locals 0

    .line 276
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->ordinal()I

    move-result p1

    invoke-virtual {p2}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->ordinal()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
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

    .line 272
    check-cast p1, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    check-cast p2, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Alarm/Alarm$1;->compare(Lcom/app/orsozoxi/Alarm/Alarm$Day;Lcom/app/orsozoxi/Alarm/Alarm$Day;)I

    move-result p1

    return p1
.end method
