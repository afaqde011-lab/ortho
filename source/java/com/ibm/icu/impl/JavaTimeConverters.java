package com.ibm.icu.impl;

import androidx.compose.material3.internal.Listener$;
import com.ibm.icu.text.UnicodeSet$;
import com.ibm.icu.util.Calendar;
import com.ibm.icu.util.GregorianCalendar;
import com.ibm.icu.util.SimpleTimeZone;
import com.ibm.icu.util.TimeZone;
import com.ibm.icu.util.ULocale;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.OffsetDateTime;
import java.time.OffsetTime;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.time.ZonedDateTime;
import java.time.chrono.ChronoLocalDate;
import java.time.temporal.Temporal;
import java.util.Date;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Deprecated
public class JavaTimeConverters {
    private static final long MILLIS_PER_DAY = 86400000;

    private JavaTimeConverters() {
    }

    private static Calendar millisToCalendar(long j) {
        return millisToCalendar(j, TimeZone.GMT_ZONE);
    }

    private static Calendar millisToCalendar(long j, TimeZone timeZone) {
        GregorianCalendar gregorianCalendar = new GregorianCalendar(timeZone, ULocale.US);
        gregorianCalendar.setGregorianChange(new Date(Long.MIN_VALUE));
        gregorianCalendar.setTimeInMillis(j);
        return gregorianCalendar;
    }

    @Deprecated
    public static Calendar temporalToCalendar(LocalDateTime localDateTime) {
        return millisToCalendar((localDateTime.toEpochSecond(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(UnicodeSet$.ExternalSyntheticApiModelOutline0.m()), localDateTime)) * 1000) + ((long) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(localDateTime, UnicodeSet$.ExternalSyntheticApiModelOutline0.m())), TimeZone.getDefault());
    }

    @Deprecated
    public static Calendar temporalToCalendar(LocalTime localTime) {
        return millisToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(localTime) / 1000000);
    }

    @Deprecated
    public static Calendar temporalToCalendar(OffsetDateTime offsetDateTime) {
        return millisToCalendar((UnicodeSet$.ExternalSyntheticApiModelOutline0.m(offsetDateTime) * 1000) + ((long) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(offsetDateTime, UnicodeSet$.ExternalSyntheticApiModelOutline0.m())), zoneOffsetToTimeZone(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(offsetDateTime)));
    }

    @Deprecated
    public static Calendar temporalToCalendar(OffsetTime offsetTime) {
        return temporalToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(offsetTime, Listener$.ExternalSyntheticApiModelOutline0.m()));
    }

    @Deprecated
    public static Calendar temporalToCalendar(ZonedDateTime zonedDateTime) {
        return millisToCalendar((zonedDateTime.toEpochSecond() * 1000) + ((long) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zonedDateTime, UnicodeSet$.ExternalSyntheticApiModelOutline0.m())), zoneIdToTimeZone(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zonedDateTime)));
    }

    @Deprecated
    static Calendar temporalToCalendar(ChronoLocalDate chronoLocalDate) {
        return millisToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(chronoLocalDate) * 86400000);
    }

    @Deprecated
    public static Calendar temporalToCalendar(Temporal temporal) {
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m$7(temporal)) {
            throw new IllegalArgumentException("java.time.Instant cannot be formatted, it does not have enough information");
        }
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m$2(temporal)) {
            return temporalToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(temporal));
        }
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m$3(temporal)) {
            return temporalToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(temporal));
        }
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m$4(temporal)) {
            return temporalToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(temporal));
        }
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m$5(temporal)) {
            return temporalToCalendar((ChronoLocalDate) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(temporal));
        }
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m$6(temporal)) {
            return temporalToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(temporal));
        }
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m$8(temporal)) {
            return temporalToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(temporal));
        }
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m(temporal)) {
            return temporalToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(temporal));
        }
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m$1(temporal)) {
            return temporalToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(temporal));
        }
        throw new IllegalArgumentException("This type cannot be formatted: " + temporal.getClass().getName());
    }

    @Deprecated
    public static TimeZone zoneIdToTimeZone(ZoneId zoneId) {
        return TimeZone.getTimeZone(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zoneId));
    }

    @Deprecated
    public static TimeZone zoneOffsetToTimeZone(ZoneOffset zoneOffset) {
        return new SimpleTimeZone(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zoneOffset) * 1000, UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zoneOffset));
    }
}
