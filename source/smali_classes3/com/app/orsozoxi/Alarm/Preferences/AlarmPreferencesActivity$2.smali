.class Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;
.super Ljava/lang/Object;
.source "AlarmPreferencesActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 111
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;

    .line 112
    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;

    const/4 p4, 0x1

    .line 115
    invoke-virtual {p2, p4}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 116
    sget-object p5, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$5;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Type:[I

    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getType()Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Type;->ordinal()I

    move-result v0

    aget p5, p5, v0

    const/4 v0, 0x2

    if-eq p5, p4, :cond_7

    if-eq p5, v0, :cond_6

    const/4 p2, 0x3

    const/4 v0, 0x0

    if-eq p5, p2, :cond_4

    const/4 p2, 0x4

    if-eq p5, p2, :cond_1

    const/4 p2, 0x5

    if-eq p5, p2, :cond_0

    return-void

    .line 291
    :cond_0
    new-instance v0, Landroid/app/TimePickerDialog;

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    new-instance v2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;

    invoke-direct {v2, p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$5;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;)V

    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    .line 303
    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTime()Ljava/util/Calendar;

    move-result-object p1

    const/16 p2, 0xb

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTime()Ljava/util/Calendar;

    move-result-object p1

    const/16 p2, 0xc

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v5}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    .line 304
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/TimePickerDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 305
    invoke-virtual {v0}, Landroid/app/TimePickerDialog;->show()V

    return-void

    .line 244
    :cond_1
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object p5, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-direct {p2, p5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 246
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getTitle()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p2, p5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 249
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getOptions()[Ljava/lang/String;

    move-result-object p5

    array-length p5, p5

    new-array v1, p5, [Ljava/lang/CharSequence;

    move v2, v0

    :goto_0
    if-ge v2, p5, :cond_2

    .line 251
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getOptions()[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v2

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 253
    :cond_2
    new-array p3, p5, [Z

    .line 254
    iget-object p5, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-virtual {p5}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getMathAlarm()Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p5

    invoke-virtual {p5}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object p5

    array-length v2, p5

    :goto_1
    if-ge v0, v2, :cond_3

    aget-object v3, p5, v0

    .line 255
    invoke-virtual {v3}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->ordinal()I

    move-result v3

    aput-boolean p4, p3, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 257
    :cond_3
    new-instance p4, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$3;

    invoke-direct {p4, p0}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$3;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;)V

    invoke-virtual {p2, v1, p3, p4}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    .line 280
    new-instance p3, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$4;

    invoke-direct {p3, p0, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$4;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;)V

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 288
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 164
    :cond_4
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object p4, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-direct {p2, p4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 166
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getTitle()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 169
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getOptions()[Ljava/lang/String;

    move-result-object p4

    array-length p4, p4

    new-array p5, p4, [Ljava/lang/CharSequence;

    :goto_2
    if-ge v0, p4, :cond_5

    .line 171
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getOptions()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v0

    aput-object v1, p5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 173
    :cond_5
    new-instance p4, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;

    invoke-direct {p4, p0, p3, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$2;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;)V

    invoke-virtual {p2, p5, p4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 241
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 137
    :cond_6
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object p4, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-direct {p2, p4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 139
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getTitle()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 143
    new-instance p4, Landroid/widget/EditText;

    iget-object p5, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-direct {p4, p5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 145
    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getValue()Ljava/lang/Object;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 147
    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 148
    new-instance p5, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;

    invoke-direct {p5, p0, p3, p4, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2$1;-><init>(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;Landroid/widget/EditText;Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferenceListAdapter;)V

    const-string p1, "Ok"

    invoke-virtual {p2, p1, p5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 161
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 118
    :cond_7
    check-cast p2, Landroid/widget/CheckedTextView;

    .line 119
    invoke-virtual {p2}, Landroid/widget/CheckedTextView;->isChecked()Z

    move-result p1

    xor-int/lit8 p5, p1, 0x1

    .line 120
    invoke-virtual {p2, p5}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    .line 121
    sget-object p2, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$5;->$SwitchMap$com$app$orsozoxi$Alarm$Preferences$AlarmPreference$Key:[I

    invoke-virtual {p3}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->getKey()Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference$Key;->ordinal()I

    move-result v1

    aget p2, p2, v1

    if-eq p2, p4, :cond_9

    if-eq p2, v0, :cond_8

    goto :goto_3

    .line 126
    :cond_8
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p2

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/app/orsozoxi/Alarm/Alarm;->setVibrate(Ljava/lang/Boolean;)V

    if-nez p1, :cond_a

    .line 128
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    const-string/jumbo p2, "vibrator"

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Vibrator;

    const-wide/16 v0, 0x3e8

    .line 129
    invoke-virtual {p1, v0, v1}, Landroid/os/Vibrator;->vibrate(J)V

    goto :goto_3

    .line 123
    :cond_9
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity$2;->this$0:Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;->access$000(Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreferencesActivity;)Lcom/app/orsozoxi/Alarm/Alarm;

    move-result-object p1

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmActive(Ljava/lang/Boolean;)V

    .line 133
    :cond_a
    :goto_3
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/app/orsozoxi/Alarm/Preferences/AlarmPreference;->setValue(Ljava/lang/Object;)V

    return-void
.end method
