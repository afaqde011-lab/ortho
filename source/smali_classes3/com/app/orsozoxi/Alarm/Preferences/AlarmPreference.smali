.class public Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;
.super Ljava/lang/Object;
.source "AlarmPreference.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;,
        Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;
    }
.end annotation


# instance fields
.field private key:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

.field private options:[Ljava/lang/String;

.field private summary:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private type:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

.field private value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V
    .locals 7

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v5, p2

    move-object v6, p3

    .line 43
    invoke-direct/range {v0 .. v6}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    return-void
.end method

.method public constructor <init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Object;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->setTitle(Ljava/lang/String;)V

    .line 48
    invoke-virtual {p0, p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->setSummary(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0, p4}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->setOptions([Ljava/lang/String;)V

    .line 50
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->setKey(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;)V

    .line 51
    invoke-virtual {p0, p5}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->setValue(Ljava/lang/Object;)V

    .line 52
    invoke-virtual {p0, p6}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->setType(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V

    return-void
.end method


# virtual methods
.method public getKey()Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->key:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    return-object v0
.end method

.method public getOptions()[Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->options:[Ljava/lang/String;

    return-object v0
.end method

.method public getSummary()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->summary:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->type:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public setKey(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->key:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    return-void
.end method

.method public setOptions([Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->options:[Ljava/lang/String;

    return-void
.end method

.method public setSummary(Ljava/lang/String;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->summary:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->title:Ljava/lang/String;

    return-void
.end method

.method public setType(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->type:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    return-void
.end method

.method public setValue(Ljava/lang/Object;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->value:Ljava/lang/Object;

    return-void
.end method
