package com.ibm.icu.util;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class TimeUnitAmount extends Measure {
    public TimeUnitAmount(double d, TimeUnit timeUnit) {
        super(Double.valueOf(d), timeUnit);
    }

    public TimeUnitAmount(Number number, TimeUnit timeUnit) {
        super(number, timeUnit);
    }

    public TimeUnit getTimeUnit() {
        return (TimeUnit) getUnit();
    }
}
