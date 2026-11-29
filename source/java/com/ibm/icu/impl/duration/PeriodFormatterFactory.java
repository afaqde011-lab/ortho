package com.ibm.icu.impl.duration;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public interface PeriodFormatterFactory {
    PeriodFormatter getFormatter();

    PeriodFormatterFactory setCountVariant(int i);

    PeriodFormatterFactory setDisplayLimit(boolean z);

    PeriodFormatterFactory setDisplayPastFuture(boolean z);

    PeriodFormatterFactory setLocale(String str);

    PeriodFormatterFactory setSeparatorVariant(int i);

    PeriodFormatterFactory setUnitVariant(int i);
}
