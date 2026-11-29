package com.ibm.icu.util;

/* JADX INFO: loaded from: classes5.dex */
public class TimeUnitAmount extends Measure {
    public TimeUnitAmount(Number number, TimeUnit timeUnit) {
        super(number, timeUnit);
    }

    public TimeUnitAmount(double d, TimeUnit timeUnit) {
        super(Double.valueOf(d), timeUnit);
    }

    public TimeUnit getTimeUnit() {
        return (TimeUnit) getUnit();
    }
}
