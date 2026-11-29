package it.orsozoxi.android.orsonotes.utils.date;

import android.content.Context;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import org.apache.commons.lang3.StringUtils;
import org.ocpsoft.prettytime.PrettyTime;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class DateUtils {
    public static String getLocalizedDateTime(Context context, String str, String str2) {
        Date date;
        try {
            date = new SimpleDateFormat(str2).parse(str);
        } catch (ParseException unused) {
            try {
                date = new SimpleDateFormat("yyyyMMddHHmmss").parse(str);
            } catch (ParseException unused2) {
                LogDelegate.e("String is not formattable into date");
                date = null;
            }
        }
        if (date == null) {
            return null;
        }
        return android.text.format.DateUtils.formatDateTime(context, date.getTime(), 65536) + " " + android.text.format.DateUtils.formatDateTime(context, date.getTime(), 1);
    }

    public static long getNextMinute() {
        return Calendar.getInstance().getTimeInMillis() + 60000;
    }

    public static boolean isFuture(Long l) {
        return l != null && l.longValue() > Calendar.getInstance().getTimeInMillis();
    }

    public static boolean isFuture(String str) {
        return !StringUtils.isEmpty(str) && isFuture(Long.valueOf(Long.parseLong(str)));
    }

    public static boolean isSameDay(long j, long j2) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        calendar2.setTimeInMillis(j2);
        return calendar.get(1) == calendar2.get(1) && calendar.get(6) == calendar2.get(6);
    }

    public static String prettyTime(Long l) {
        return prettyTime(l, new Locale("ar"));
    }

    static String prettyTime(Long l, Locale locale) {
        if (l == null) {
            return "";
        }
        Date date = new Date(l.longValue());
        PrettyTime prettyTime = new PrettyTime();
        if (locale != null) {
            prettyTime.setLocale(locale);
        }
        return prettyTime.format(date);
    }
}
