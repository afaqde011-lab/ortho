.class public final synthetic Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;

.field public final synthetic f$1:Lcom/ibm/icu/util/CopticCalendar;

.field public final synthetic f$2:Ljava/util/Calendar;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;Lcom/ibm/icu/util/CopticCalendar;Ljava/util/Calendar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;

    iput-object p2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0;->f$1:Lcom/ibm/icu/util/CopticCalendar;

    iput-object p3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0;->f$2:Ljava/util/Calendar;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0;->f$1:Lcom/ibm/icu/util/CopticCalendar;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0;->f$2:Ljava/util/Calendar;

    invoke-virtual {v0, v1, v2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->lambda$onDateSet$0$com-app-orsozoxi-MainActivity_kholagy_baker$9(Lcom/ibm/icu/util/CopticCalendar;Ljava/util/Calendar;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
