package it.orsozoxi.android.orsonotes.utils;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.text.TextUtils;
import android.widget.Toast;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.date.DateHelper;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.receiver.AlarmReceiver;
import it.orsozoxi.android.orsonotes.utils.date.DateUtils;
import java.util.Calendar;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class ReminderHelper {
    public static void addReminder(Context context, Note note) {
        if (note.getAlarm() != null) {
            addReminder(context, note, Long.parseLong(note.getAlarm()));
        }
    }

    public static void addReminder(Context context, Note note, long j) {
        if (DateUtils.isFuture(Long.valueOf(j))) {
            Intent intent = new Intent(context, (Class<?>) AlarmReceiver.class);
            intent.putExtra("note", ParcelableUtil.marshall(note));
            ((AlarmManager) context.getSystemService(DbHelper.KEY_REMINDER)).setExact(0, j, PendingIntent.getActivity(context, getRequestCode(note), intent, 201326592));
        }
    }

    static int getRequestCode(Note note) {
        return (int) (note.getCreation() != null ? note.getCreation().longValue() : Calendar.getInstance().getTimeInMillis() / 1000);
    }

    public static void removeReminder(Context context, Note note) {
        if (TextUtils.isEmpty(note.getAlarm())) {
            return;
        }
        AlarmManager alarmManager = (AlarmManager) context.getSystemService(DbHelper.KEY_REMINDER);
        PendingIntent activity = PendingIntent.getActivity(context, getRequestCode(note), new Intent(context, (Class<?>) AlarmReceiver.class), 201326592);
        alarmManager.cancel(activity);
        activity.cancel();
    }

    public static void showReminderMessage(String str) {
        if (str != null) {
            final long j = Long.parseLong(str);
            if (j > Calendar.getInstance().getTimeInMillis()) {
                new Handler(OrsoNotes.getAppContext().getMainLooper()).post(new Runnable() { // from class: it.orsozoxi.android.orsonotes.utils.ReminderHelper$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        Toast.makeText(OrsoNotes.getAppContext(), OrsoNotes.getAppContext().getString(R.string.alarm_set_on) + " " + DateHelper.getDateTimeShort(OrsoNotes.getAppContext(), Long.valueOf(j)), 1).show();
                    }
                });
            }
        }
    }
}
