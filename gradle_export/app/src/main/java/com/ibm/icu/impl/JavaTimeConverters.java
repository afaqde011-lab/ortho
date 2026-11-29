package com.ibm.icu.impl;

import androidx.compose.animation.core.AnimationKt;
import com.ibm.icu.text.UnicodeSet$$ExternalSyntheticApiModelOutline0;
import com.ibm.icu.util.Calendar;
import com.ibm.icu.util.GregorianCalendar;
import com.ibm.icu.util.SimpleTimeZone;
import com.ibm.icu.util.TimeZone;
import com.ibm.icu.util.ULocale;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.OffsetDateTime;
import java.time.OffsetTime;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.time.ZonedDateTime;
import java.time.chrono.ChronoLocalDate;
import java.time.temporal.ChronoField;
import java.time.temporal.Temporal;
import java.util.Date;

/* JADX INFO: loaded from: classes4.dex */
@Deprecated
public class JavaTimeConverters {
    private static final long MILLIS_PER_DAY = 86400000;

    private JavaTimeConverters() {
    }

    @Deprecated
    public static Calendar temporalToCalendar(ZonedDateTime zonedDateTime) {
        return millisToCalendar((zonedDateTime.toEpochSecond() * 1000) + ((long) zonedDateTime.get(ChronoField.MILLI_OF_SECOND)), zoneIdToTimeZone(zonedDateTime.getZone()));
    }

    @Deprecated
    public static Calendar temporalToCalendar(OffsetTime offsetTime) {
        return temporalToCalendar(offsetTime.atDate(LocalDate.now()));
    }

    @Deprecated
    public static Calendar temporalToCalendar(OffsetDateTime offsetDateTime) {
        return millisToCalendar((offsetDateTime.toEpochSecond() * 1000) + ((long) offsetDateTime.get(ChronoField.MILLI_OF_SECOND)), zoneOffsetToTimeZone(offsetDateTime.getOffset()));
    }

    @Deprecated
    static Calendar temporalToCalendar(ChronoLocalDate chronoLocalDate) {
        return millisToCalendar(chronoLocalDate.toEpochDay() * 86400000);
    }

    @Deprecated
    public static Calendar temporalToCalendar(LocalTime localTime) {
        return millisToCalendar(localTime.toNanoOfDay() / AnimationKt.MillisToNanos);
    }

    @Deprecated
    public static Calendar temporalToCalendar(LocalDateTime localDateTime) {
        return millisToCalendar((localDateTime.toEpochSecond(ZoneId.systemDefault().getRules().getOffset(localDateTime)) * 1000) + ((long) localDateTime.get(ChronoField.MILLI_OF_SECOND)), TimeZone.getDefault());
    }

    @Deprecated
    public static Calendar temporalToCalendar(Temporal temporal) {
        if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m$7(temporal)) {
            throw new IllegalArgumentException("java.time.Instant cannot be formatted, it does not have enough information");
        }
        if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m$2(temporal)) {
            return temporalToCalendar(UnicodeSet$$ExternalSyntheticApiModelOutline0.m7578m((Object) temporal));
        }
        if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m$3(temporal)) {
            return temporalToCalendar(UnicodeSet$$ExternalSyntheticApiModelOutline0.m7574m((Object) temporal));
        }
        if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m$4(temporal)) {
            return temporalToCalendar(UnicodeSet$$ExternalSyntheticApiModelOutline0.m7575m((Object) temporal));
        }
        if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m$5(temporal)) {
            return temporalToCalendar((ChronoLocalDate) UnicodeSet$$ExternalSyntheticApiModelOutline0.m7571m((Object) temporal));
        }
        if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m$6(temporal)) {
            return temporalToCalendar(UnicodeSet$$ExternalSyntheticApiModelOutline0.m7572m((Object) temporal));
        }
        if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m$8(temporal)) {
            return temporalToCalendar(UnicodeSet$$ExternalSyntheticApiModelOutline0.m7573m((Object) temporal));
        }
        if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m7595m((Object) temporal)) {
            return temporalToCalendar(UnicodeSet$$ExternalSyntheticApiModelOutline0.m7579m((Object) temporal));
        }
        if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m$1(temporal)) {
            return temporalToCalendar(UnicodeSet$$ExternalSyntheticApiModelOutline0.m7580m((Object) temporal));
        }
        throw new IllegalArgumentException("This type cannot be formatted: " + temporal.getClass().getName());
    }

    @Deprecated
    public static TimeZone zoneIdToTimeZone(ZoneId zoneId) {
        return TimeZone.getTimeZone(zoneId.getId());
    }

    @Deprecated
    public static TimeZone zoneOffsetToTimeZone(ZoneOffset zoneOffset) {
        return new SimpleTimeZone(zoneOffset.getTotalSeconds() * 1000, zoneOffset.getId());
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
}
