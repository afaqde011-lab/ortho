.class public final enum Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;
.super Ljava/lang/Enum;
.source "AlarmPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Key"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

.field public static final enum ALARM_ACTIVE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

.field public static final enum ALARM_DIFFICULTY:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

.field public static final enum ALARM_NAME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

.field public static final enum ALARM_REPEAT:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

.field public static final enum ALARM_TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

.field public static final enum ALARM_TONE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

.field public static final enum ALARM_VIBRATE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;


# direct methods
.method private static synthetic $values()[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;
    .locals 3

    const/4 v0, 0x7

    .line 16
    new-array v0, v0, [Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_NAME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_ACTIVE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_REPEAT:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_TONE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_VIBRATE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_DIFFICULTY:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 17
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const-string v1, "ALARM_NAME"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_NAME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    .line 18
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const-string v1, "ALARM_ACTIVE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_ACTIVE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    .line 19
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const-string v1, "ALARM_TIME"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    .line 20
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const-string v1, "ALARM_REPEAT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_REPEAT:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    .line 21
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const-string v1, "ALARM_TONE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_TONE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    .line 22
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const-string v1, "ALARM_VIBRATE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_VIBRATE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    .line 23
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    const-string v1, "ALARM_DIFFICULTY"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_DIFFICULTY:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    .line 16
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->$values()[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->$VALUES:[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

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

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 16
    const-class v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    return-object p0
.end method

.method public static values()[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;
    .locals 1

    .line 16
    sget-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->$VALUES:[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {v0}, [Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    return-object v0
.end method
