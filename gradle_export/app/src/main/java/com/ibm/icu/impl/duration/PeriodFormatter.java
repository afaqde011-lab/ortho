package com.ibm.icu.impl.duration;

/* JADX INFO: loaded from: classes4.dex */
public interface PeriodFormatter {
    String format(Period period);

    PeriodFormatter withLocale(String str);
}
