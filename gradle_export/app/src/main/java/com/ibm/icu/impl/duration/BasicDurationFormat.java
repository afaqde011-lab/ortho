package com.ibm.icu.impl.duration;

import com.ibm.icu.text.DurationFormat;
import com.ibm.icu.util.ULocale;
import java.text.FieldPosition;
import java.util.Date;
import javax.xml.datatype.DatatypeConstants;
import javax.xml.datatype.Duration;

/* JADX INFO: loaded from: classes4.dex */
public class BasicDurationFormat extends DurationFormat {
    private static final long serialVersionUID = -3146984141909457700L;
    transient DurationFormatter formatter;
    transient PeriodFormatter pformatter;
    transient PeriodFormatterService pfs;

    public static BasicDurationFormat getInstance(ULocale uLocale) {
        return new BasicDurationFormat(uLocale);
    }

    @Override // com.ibm.icu.text.DurationFormat, java.text.Format
    public StringBuffer format(Object obj, StringBuffer stringBuffer, FieldPosition fieldPosition) {
        if (obj instanceof Long) {
            return stringBuffer.append(formatDurationFromNow(((Long) obj).longValue()));
        }
        if (obj instanceof Date) {
            return stringBuffer.append(formatDurationFromNowTo((Date) obj));
        }
        if (obj instanceof Duration) {
            return stringBuffer.append(formatDuration(obj));
        }
        throw new IllegalArgumentException("Cannot format given Object as a Duration");
    }

    public BasicDurationFormat() {
        this.pfs = null;
        BasicPeriodFormatterService basicPeriodFormatterService = BasicPeriodFormatterService.getInstance();
        this.pfs = basicPeriodFormatterService;
        this.formatter = basicPeriodFormatterService.newDurationFormatterFactory().getFormatter();
        this.pformatter = this.pfs.newPeriodFormatterFactory().setDisplayPastFuture(false).getFormatter();
    }

    public BasicDurationFormat(ULocale uLocale) {
        super(uLocale);
        this.pfs = null;
        BasicPeriodFormatterService basicPeriodFormatterService = BasicPeriodFormatterService.getInstance();
        this.pfs = basicPeriodFormatterService;
        this.formatter = basicPeriodFormatterService.newDurationFormatterFactory().setLocale(uLocale.getName()).getFormatter();
        this.pformatter = this.pfs.newPeriodFormatterFactory().setDisplayPastFuture(false).setLocale(uLocale.getName()).getFormatter();
    }

    @Override // com.ibm.icu.text.DurationFormat
    public String formatDurationFrom(long j, long j2) {
        return this.formatter.formatDurationFrom(j, j2);
    }

    @Override // com.ibm.icu.text.DurationFormat
    public String formatDurationFromNow(long j) {
        return this.formatter.formatDurationFromNow(j);
    }

    @Override // com.ibm.icu.text.DurationFormat
    public String formatDurationFromNowTo(Date date) {
        return this.formatter.formatDurationFromNowTo(date);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0091  */
    public String formatDuration(Object obj) {
        boolean z;
        Period periodInFuture;
        float f;
        TimeUnit timeUnit;
        Period periodAnd;
        DatatypeConstants.Field[] fieldArr = {DatatypeConstants.YEARS, DatatypeConstants.MONTHS, DatatypeConstants.DAYS, DatatypeConstants.HOURS, DatatypeConstants.MINUTES, DatatypeConstants.SECONDS};
        TimeUnit[] timeUnitArr = {TimeUnit.YEAR, TimeUnit.MONTH, TimeUnit.DAY, TimeUnit.HOUR, TimeUnit.MINUTE, TimeUnit.SECOND};
        Duration durationNegate = (Duration) obj;
        if (durationNegate.getSign() < 0) {
            durationNegate = durationNegate.negate();
            z = true;
        } else {
            z = false;
        }
        boolean z2 = false;
        Period periodAnd2 = null;
        for (int i = 0; i < 6; i++) {
            if (durationNegate.isSet(fieldArr[i])) {
                Number field = durationNegate.getField(fieldArr[i]);
                if (field.intValue() != 0 || z2) {
                    float fFloatValue = field.floatValue();
                    if (timeUnitArr[i] == TimeUnit.SECOND) {
                        double d = fFloatValue;
                        double dFloor = Math.floor(d);
                        double d2 = (d - dFloor) * 1000.0d;
                        if (d2 > 0.0d) {
                            float f2 = (float) d2;
                            timeUnit = TimeUnit.MILLISECOND;
                            fFloatValue = (float) dFloor;
                            f = f2;
                        } else {
                            f = 0.0f;
                            timeUnit = null;
                        }
                    } else {
                        f = 0.0f;
                        timeUnit = null;
                    }
                    if (periodAnd2 == null) {
                        periodAnd = Period.at(fFloatValue, timeUnitArr[i]);
                    } else {
                        periodAnd = periodAnd2.and(fFloatValue, timeUnitArr[i]);
                    }
                    periodAnd2 = periodAnd;
                    if (timeUnit != null) {
                        periodAnd2 = periodAnd2.and(f, timeUnit);
                    }
                    z2 = true;
                }
            }
        }
        if (periodAnd2 == null) {
            return formatDurationFromNow(0L);
        }
        if (z) {
            periodInFuture = periodAnd2.inPast();
        } else {
            periodInFuture = periodAnd2.inFuture();
        }
        return this.pformatter.format(periodInFuture);
    }
}
