package com.ibm.icu.impl.duration;

import java.util.Collection;

/* JADX INFO: loaded from: classes4.dex */
public interface PeriodFormatterService {
    Collection<String> getAvailableLocaleNames();

    DurationFormatterFactory newDurationFormatterFactory();

    PeriodBuilderFactory newPeriodBuilderFactory();

    PeriodFormatterFactory newPeriodFormatterFactory();
}
