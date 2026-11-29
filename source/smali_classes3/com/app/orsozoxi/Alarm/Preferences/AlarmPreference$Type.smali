.class public final enum Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;
.super Ljava/lang/Enum;
.source "AlarmPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

.field public static final enum BOOLEAN:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

.field public static final enum INTEGER:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

.field public static final enum LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

.field public static final enum MULTIPLE_LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

.field public static final enum STRING:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

.field public static final enum TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;


# direct methods
.method private static synthetic $values()[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;
    .locals 3

    const/4 v0, 0x6

    .line 26
    new-array v0, v0, [Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->BOOLEAN:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->INTEGER:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->STRING:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->MULTIPLE_LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 27
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const-string v1, "BOOLEAN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->BOOLEAN:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    .line 28
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const-string v1, "INTEGER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->INTEGER:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    .line 29
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const-string v1, "STRING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->STRING:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    .line 30
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const-string v1, "LIST"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    .line 31
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const-string v1, "MULTIPLE_LIST"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->MULTIPLE_LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    .line 32
    new-instance v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    const-string v1, "TIME"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    .line 26
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->$values()[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->$VALUES:[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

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

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 26
    const-class v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    return-object p0
.end method

.method public static values()[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;
    .locals 1

    .line 26
    sget-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->$VALUES:[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-virtual {v0}, [Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    return-object v0
.end method
