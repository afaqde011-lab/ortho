.class public Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "SanksarCopticDataPickerActivity.java"


# instance fields
.field copticDaysSpinner:Landroid/widget/Spinner;

.field copticMonths:Landroid/widget/Spinner;

.field private yearEditText:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public cancelButtonAction(Landroid/view/View;)V
    .locals 0

    .line 160
    invoke-virtual {p0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 24
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0169

    .line 25
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->setContentView(I)V

    const p1, 0x7f090174

    .line 27
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->yearEditText:Landroid/widget/EditText;

    .line 29
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const v0, 0x7f120064

    .line 30
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120069

    .line 31
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f12006a

    .line 32
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f12006b

    .line 33
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f12006c

    .line 34
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f12006d

    .line 35
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f12006e

    .line 36
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f12006f

    .line 37
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120070

    .line 38
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120065

    .line 39
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120066

    .line 40
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120067

    .line 41
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120068

    .line 42
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0069

    invoke-direct {v0, p0, v1, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 46
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 47
    const-string v2, "1"

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    const-string v3, "2"

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    const-string v4, "3"

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    const-string v5, "4"

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    const-string v6, "5"

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    const-string v7, "6"

    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    const-string v8, "7"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    const-string v8, "8"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    const-string v8, "9"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    const-string v8, "10"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    const-string v8, "11"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 58
    const-string v8, "12"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    const-string v8, "13"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    const-string v8, "14"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    const-string v8, "15"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    const-string v8, "16"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    const-string v8, "17"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    const-string v8, "18"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    const-string v8, "19"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    const-string v8, "20"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    const-string v8, "21"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    const-string v8, "22"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    const-string v8, "23"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    const-string v8, "24"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    const-string v8, "25"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    const-string v8, "26"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    const-string v8, "27"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 74
    const-string v8, "28"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    const-string v8, "29"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 76
    const-string v8, "30"

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 79
    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 84
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 86
    new-instance v2, Landroid/widget/ArrayAdapter;

    invoke-direct {v2, p0, v1, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 89
    new-instance p1, Landroid/widget/ArrayAdapter;

    invoke-direct {p1, p0, v1, v8}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const v1, 0x1090009

    .line 92
    invoke-virtual {v2, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 93
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    const v1, 0x7f090413

    .line 94
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    iput-object v1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticMonths:Landroid/widget/Spinner;

    const v1, 0x7f090410

    .line 95
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    iput-object v1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticDaysSpinner:Landroid/widget/Spinner;

    .line 97
    iget-object v1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticMonths:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 98
    iget-object v0, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticDaysSpinner:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 100
    iget-object v0, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticMonths:Landroid/widget/Spinner;

    new-instance v1, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;

    invoke-direct {v1, p0, p1, v2}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;-><init>(Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;Landroid/widget/ArrayAdapter;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 126
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticDaysSpinner:Landroid/widget/Spinner;

    new-instance v0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$2;-><init>(Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method public saveButtonAction(Landroid/view/View;)V
    .locals 2

    .line 143
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->yearEditText:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 145
    invoke-virtual {p0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f1200a3

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 149
    :cond_0
    new-instance p1, Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    invoke-direct {p1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;-><init>()V

    .line 150
    iget-object v1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->yearEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->setYear(I)V

    .line 151
    iget-object v1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticDaysSpinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->setDay(I)V

    .line 152
    iget-object v1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticMonths:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->setMonth(I)V

    .line 153
    invoke-static {p1}, Lcom/app/orsozoxi/app;->setCopticDate(Lcom/app/orsozoxi/KholgayBeans/CopticDate;)V

    .line 154
    invoke-virtual {p0}, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->finish()V

    return-void
.end method
