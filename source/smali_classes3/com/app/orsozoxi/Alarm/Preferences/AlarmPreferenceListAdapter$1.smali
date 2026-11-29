.class synthetic Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;
.super Ljava/lang/Object;
.source "AlarmPreferenceListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

.field static final synthetic $SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Type:[I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 131
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->values()[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_ACTIVE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    sget-object v3, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_NAME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {v3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    sget-object v4, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {v4}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/4 v3, 0x4

    :try_start_3
    sget-object v4, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    sget-object v5, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_DIFFICULTY:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    const/4 v4, 0x5

    :try_start_4
    sget-object v5, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    sget-object v6, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_TONE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {v6}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    const/4 v5, 0x6

    :try_start_5
    sget-object v6, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    sget-object v7, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_VIBRATE:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v7

    aput v5, v6, v7
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v6, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    sget-object v7, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ALARM_REPEAT:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v7

    const/4 v8, 0x7

    aput v8, v6, v7
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    .line 99
    :catch_6
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->values()[Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    move-result-object v6

    array-length v6, v6

    new-array v6, v6, [I

    sput-object v6, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Type:[I

    :try_start_7
    sget-object v7, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->BOOLEAN:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->ordinal()I

    move-result v7

    aput v1, v6, v7
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Type:[I

    sget-object v6, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->INTEGER:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-virtual {v6}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->ordinal()I

    move-result v6

    aput v0, v1, v6
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Type:[I

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->STRING:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Type:[I

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Type:[I

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->MULTIPLE_LIST:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->ordinal()I

    move-result v1

    aput v4, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter$1;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Type:[I

    sget-object v1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->TIME:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->ordinal()I

    move-result v1

    aput v5, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    return-void
.end method
