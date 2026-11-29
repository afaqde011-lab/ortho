package net.fortuna.ical4j.util;

import java.util.TimeZone;
import kotlin.io.path.PathTreeWalk$;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class TimeZones {
    public static final String GMT_ID = "Etc/GMT";
    public static final String IBM_UTC_ID = "GMT";
    public static final String UTC_ID = "Etc/UTC";
    private static final TimeZone UTC_TIMEZONE = TimeZone.getTimeZone(UTC_ID);

    private TimeZones() {
    }

    public static TimeZone getDateTimeZone() {
        return "true".equals(PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getProperty("net.fortuna.ical4j.timezone.date.floating"), "false")) ? TimeZone.getDefault() : getUtcTimeZone();
    }

    public static TimeZone getUtcTimeZone() {
        return UTC_TIMEZONE;
    }

    public static boolean isUtc(TimeZone timeZone) {
        return UTC_ID.equals(timeZone.getID()) || "GMT".equals(timeZone.getID());
    }
}
