.class public final enum Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;
.super Ljava/lang/Enum;
.source "Alarm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Alarm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Difficulty"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

.field public static final enum EASY:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

.field public static final enum HARD:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

.field public static final enum MEDIUM:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;


# direct methods
.method private static synthetic $values()[Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;
    .locals 3

    const/4 v0, 0x3

    .line 25
    new-array v0, v0, [Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->EASY:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->MEDIUM:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->HARD:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 26
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    const-string v1, "EASY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->EASY:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    .line 27
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    const-string v1, "MEDIUM"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->MEDIUM:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    .line 28
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    const-string v1, "HARD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->HARD:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    .line 25
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->$values()[Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->$VALUES:[Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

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

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 25
    const-class v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    return-object p0
.end method

.method public static values()[Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;
    .locals 1

    .line 25
    sget-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->$VALUES:[Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    invoke-virtual {v0}, [Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 32
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->ordinal()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 40
    invoke-super {p0}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 38
    :cond_0
    const-string v0, "Hard"

    return-object v0

    .line 36
    :cond_1
    const-string v0, "Medium"

    return-object v0

    .line 34
    :cond_2
    const-string v0, "Easy"

    return-object v0
.end method
