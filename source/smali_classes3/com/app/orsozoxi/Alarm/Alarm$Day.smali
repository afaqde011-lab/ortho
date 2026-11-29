.class public final enum Lcom/app/orsozoxi/Alarm/Alarm$Day;
.super Ljava/lang/Enum;
.source "Alarm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Alarm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Day"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/app/orsozoxi/Alarm/Alarm$Day;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/app/orsozoxi/Alarm/Alarm$Day;

.field public static final enum Day:Lcom/app/orsozoxi/Alarm/Alarm$Day;

.field public static final enum FRIDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

.field public static final enum MONDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

.field public static final enum SATURDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

.field public static final enum SUNDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

.field public static final enum THURSDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

.field public static final enum TUESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

.field public static final enum WEDNESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;


# direct methods
.method private static synthetic $values()[Lcom/app/orsozoxi/Alarm/Alarm$Day;
    .locals 3

    const/16 v0, 0x8

    .line 44
    new-array v0, v0, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SUNDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Day;->MONDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Day;->TUESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Day;->WEDNESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Day;->THURSDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Day;->FRIDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SATURDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Day;->Day:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 45
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const-string v1, "SUNDAY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Day;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SUNDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 46
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const-string v1, "MONDAY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Day;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->MONDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 47
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const-string v1, "TUESDAY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Day;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->TUESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 48
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const-string v1, "WEDNESDAY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Day;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->WEDNESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 49
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const-string v1, "THURSDAY"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Day;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->THURSDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 50
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const-string v1, "FRIDAY"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Day;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->FRIDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 51
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const-string v1, "SATURDAY"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Day;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SATURDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const-string v1, "Day"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Day;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->Day:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 44
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->$values()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->$VALUES:[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/app/orsozoxi/Alarm/Alarm$Day;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 44
    const-class v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/app/orsozoxi/Alarm/Alarm$Day;

    return-object p0
.end method

.method public static values()[Lcom/app/orsozoxi/Alarm/Alarm$Day;
    .locals 1

    .line 44
    sget-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->$VALUES:[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    invoke-virtual {v0}, [Lcom/app/orsozoxi/Alarm/Alarm$Day;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 55
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 71
    invoke-super {p0}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 69
    :pswitch_0
    const-string v0, "Saturday"

    return-object v0

    .line 67
    :pswitch_1
    const-string v0, "Friday"

    return-object v0

    .line 65
    :pswitch_2
    const-string v0, "Thursday"

    return-object v0

    .line 63
    :pswitch_3
    const-string v0, "Wednesday"

    return-object v0

    .line 61
    :pswitch_4
    const-string v0, "Tuesday"

    return-object v0

    .line 59
    :pswitch_5
    const-string v0, "Monday"

    return-object v0

    .line 57
    :pswitch_6
    const-string v0, "Sunday"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
