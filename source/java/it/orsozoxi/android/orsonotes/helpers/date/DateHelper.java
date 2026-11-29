package it.orsozoxi.android.orsonotes.helpers.date;

import android.content.Context;
import android.text.format.DateUtils;
import it.orsozoxi.android.orsonotes.OrsoNotes;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class DateHelper {
    public static String formatShortTime(Context context, long j) {
        long j2 = j / 1000;
        return String.valueOf(j2 / 60) + ":" + String.format("%02d", Long.valueOf(j2 % 60));
    }

    public static String getDateTimeShort(Context context, Long l) {
        if (l == null) {
            return "";
        }
        return DateUtils.formatDateTime(context, l.longValue(), 98322) + " " + DateUtils.formatDateTime(context, l.longValue(), 1);
    }

    public static String getFormattedDate(Long l, boolean z) {
        return z ? it.orsozoxi.android.orsonotes.utils.date.DateUtils.prettyTime(l) : getDateTimeShort(OrsoNotes.getAppContext(), l);
    }
}
