package it.orsozoxi.android.orsonotes.helpers.date;

import android.content.Context;
import android.text.format.DateUtils;
import com.google.android.material.timepicker.TimeModel;
import it.orsozoxi.android.orsonotes.OrsoNotes;

/* JADX INFO: loaded from: classes5.dex */
public abstract class DateHelper {
    public static String getDateTimeShort(Context context, Long l) {
        if (l == null) {
            return "";
        }
        return DateUtils.formatDateTime(context, l.longValue(), 98322) + " " + DateUtils.formatDateTime(context, l.longValue(), 1);
    }

    public static String formatShortTime(Context context, long j) {
        long j2 = j / 1000;
        return String.valueOf(j2 / 60) + ":" + String.format(TimeModel.ZERO_LEADING_NUMBER_FORMAT, Long.valueOf(j2 % 60));
    }

    public static String getFormattedDate(Long l, boolean z) {
        if (z) {
            return it.orsozoxi.android.orsonotes.utils.date.DateUtils.prettyTime(l);
        }
        return getDateTimeShort(OrsoNotes.getAppContext(), l);
    }
}
