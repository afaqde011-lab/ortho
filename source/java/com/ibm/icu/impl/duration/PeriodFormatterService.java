package com.ibm.icu.impl.duration;

import java.util.Collection;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public interface PeriodFormatterService {
    Collection<String> getAvailableLocaleNames();

    DurationFormatterFactory newDurationFormatterFactory();

    PeriodBuilderFactory newPeriodBuilderFactory();

    PeriodFormatterFactory newPeriodFormatterFactory();
}
