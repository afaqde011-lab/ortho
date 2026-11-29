package it.orsozoxi.android.orsonotes;

import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.AsyncTask;
import android.os.Bundle;
import android.text.TextUtils;
import androidx.appcompat.app.AppCompatActivity;
import it.orsozoxi.android.orsonotes.async.notes.SaveNoteTask;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.date.RecurrenceHelper;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.utils.Constants;
import it.orsozoxi.android.orsonotes.utils.ReminderHelper;
import it.orsozoxi.android.orsonotes.utils.date.DateUtils;
import java.util.Arrays;
import java.util.Calendar;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class SnoozeActivity extends AppCompatActivity {
    private Note note;
    private Note[] notes;

    /* JADX WARN: Multi-variable type inference failed */
    private void manageNotification(SharedPreferences sharedPreferences) {
        if ("action_dismiss".equals(getIntent().getAction())) {
            setNextRecurrentReminder(this.note);
            finish();
        } else if ("action_snooze".equals(getIntent().getAction())) {
            updateNoteReminder(Calendar.getInstance().getTimeInMillis() + ((long) (Integer.parseInt(sharedPreferences.getString("settings_notification_snooze_delay", "10")) * 60000)), this.note);
            finish();
        } else if ("action_postpone".equals(getIntent().getAction())) {
            postpone(sharedPreferences, Long.valueOf(Long.parseLong(this.note.getAlarm())), this.note.getRecurrenceRule());
        } else {
            Intent intent = new Intent((Context) this, (Class<?>) NotesMainActivity.class);
            intent.putExtra(DbHelper.KEY_ATTACHMENT_NOTE_ID, this.note.get_id());
            intent.setAction("action_notification_click");
            startActivity(intent);
            finish();
        }
        removeNotification(this.note);
    }

    private void postpone(SharedPreferences sharedPreferences, Long l, String str) {
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void removeNotification(Note note) {
        ((NotificationManager) getSystemService("notification")).cancel(String.valueOf(note.get_id()), 0);
    }

    public static void setNextRecurrentReminder(Note note) {
        if (TextUtils.isEmpty(note.getRecurrenceRule())) {
            new SaveNoteTask(false).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, note);
            return;
        }
        long jLongValue = RecurrenceHelper.nextReminderFromRecurrenceRule(Long.parseLong(note.getAlarm()), note.getRecurrenceRule()).longValue();
        if (jLongValue > 0) {
            updateNoteReminder(jLongValue, note, true);
        }
    }

    private static void updateNoteReminder(long j, Note note) {
        updateNoteReminder(j, note, false);
    }

    private static void updateNoteReminder(long j, Note note, boolean z) {
        if (z) {
            note.setAlarm(j);
            new SaveNoteTask(false).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, note);
        } else {
            ReminderHelper.addReminder(OrsoNotes.getAppContext(), note, j);
            ReminderHelper.showReminderMessage(note.getAlarm());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (getIntent().getParcelableExtra("note") != null) {
            this.note = (Note) getIntent().getParcelableExtra("note");
            manageNotification(getSharedPreferences(Constants.PREFS_NAME, 4));
        } else {
            Object[] objArr = (Object[]) getIntent().getExtras().get("note");
            this.notes = (Note[]) Arrays.copyOf(objArr, objArr.length, Note[].class);
            postpone(getSharedPreferences(Constants.PREFS_NAME, 4), Long.valueOf(DateUtils.getNextMinute()), null);
        }
    }
}
