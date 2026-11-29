package it.orsozoxi.android.orsonotes.helpers.date;

import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import java.text.ParseException;
import java.util.Calendar;
import net.fortuna.ical4j.model.Date;
import net.fortuna.ical4j.model.DateTime;
import net.fortuna.ical4j.model.property.RRule;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class RecurrenceHelper {
    public static Long nextReminderFromRecurrenceRule(long j, long j2, String str) {
        try {
            RRule rRule = new RRule();
            rRule.setValue(str);
            long j3 = 60000 + j;
            if (j3 >= j2) {
                j2 = j3;
            }
            Date nextDate = rRule.getRecur().getNextDate(new DateTime(j), new DateTime(j2));
            return Long.valueOf(nextDate == null ? 0L : nextDate.getTime());
        } catch (ParseException unused) {
            LogDelegate.e("Error parsing rrule");
            return 0L;
        }
    }

    public static Long nextReminderFromRecurrenceRule(long j, String str) {
        return nextReminderFromRecurrenceRule(j, Calendar.getInstance().getTimeInMillis(), str);
    }
}
