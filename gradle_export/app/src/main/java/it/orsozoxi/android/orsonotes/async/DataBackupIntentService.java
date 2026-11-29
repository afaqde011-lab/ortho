package it.orsozoxi.android.orsonotes.async;

import android.app.IntentService;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import com.lazygeniouz.dfc.file.DocumentFileCompat;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.BackupHelper;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.helpers.SpringImportHelper;
import it.orsozoxi.android.orsonotes.models.Attachment;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.models.listeners.OnAttachingFileListener;
import it.orsozoxi.android.orsonotes.utils.ReminderHelper;
import it.orsozoxi.android.orsonotes.utils.StorageHelper;
import it.orsozoxi.android.orsonotes.utils.notifications.NotificationChannels$NotificationChannelNames;
import it.orsozoxi.android.orsonotes.utils.notifications.NotificationsHelper;
import java.io.File;
import java.util.Iterator;
import net.zetetic.database.sqlcipher.SQLiteDatabase;
import rx.Observable;
import rx.functions.Func1;

/* JADX INFO: loaded from: classes5.dex */
public class DataBackupIntentService extends IntentService implements OnAttachingFileListener {
    private NotificationsHelper mNotificationsHelper;
    private SharedPreferences prefs;

    @Override // it.orsozoxi.android.orsonotes.models.listeners.OnAttachingFileListener
    public void onAttachingFileErrorOccurred(Attachment attachment) {
    }

    @Override // it.orsozoxi.android.orsonotes.models.listeners.OnAttachingFileListener
    public void onAttachingFileFinished(Attachment attachment) {
    }

    public DataBackupIntentService() {
        super("DataBackupIntentService");
    }

    @Override // android.app.IntentService
    protected void onHandleIntent(Intent intent) throws Throwable {
        this.prefs = getSharedPreferences("OrsoNotes", 4);
        this.mNotificationsHelper = new NotificationsHelper(this).start(NotificationChannels$NotificationChannelNames.Backups, R.drawable.ic_content_save_white_24dp, getString(R.string.working));
        if ("action_data_export".equals(intent.getAction())) {
            exportData(intent);
            return;
        }
        if ("action_data_import".equals(intent.getAction()) || "action_data_import_legacy".equals(intent.getAction())) {
            try {
                importData(intent);
                return;
            } catch (ClassNotFoundException e) {
                e.printStackTrace();
                return;
            }
        }
        if ("action_data_import_springpad".equals(intent.getAction())) {
            importDataFromSpringpad(intent, this.mNotificationsHelper);
        } else if ("action_data_delete".equals(intent.getAction())) {
            deleteData(intent);
        }
    }

    private void importDataFromSpringpad(Intent intent, NotificationsHelper notificationsHelper) {
        new SpringImportHelper(OrsoNotes.getAppContext()).importDataFromSpringpad(intent, notificationsHelper);
        createNotification(intent, this, getString(R.string.data_import_completed), getString(R.string.click_to_refresh_application), null);
    }

    private synchronized void exportData(Intent intent) {
        String stringExtra = intent.getStringExtra("backup_name");
        DocumentFileCompat documentFileCompatCreateDirectory = DocumentFileCompat.INSTANCE.fromTreeUri(getBaseContext(), Uri.parse(this.prefs.getString("backup_folder", null))).createDirectory(stringExtra);
        BackupHelper.exportNotes(documentFileCompatCreateDirectory);
        BackupHelper.exportAttachments(documentFileCompatCreateDirectory, this.mNotificationsHelper);
        this.mNotificationsHelper.finish(getString(R.string.data_export_completed), BackupHelper.getBackupFolderPath() + "/" + stringExtra);
    }

    private synchronized void importData(final Intent intent) {
        "action_data_import_legacy".equals(intent.getAction());
        DocumentFileCompat documentFileCompat = (DocumentFileCompat) Observable.from(DocumentFileCompat.INSTANCE.fromTreeUri(getBaseContext(), Uri.parse(this.prefs.getString("backup_folder", null))).listFiles()).filter(new Func1() { // from class: it.orsozoxi.android.orsonotes.async.DataBackupIntentService$$ExternalSyntheticLambda0
            @Override // rx.functions.Func1
            public final Object call(Object obj) {
                return Boolean.valueOf(((DocumentFileCompat) obj).getName().equals(intent.getStringExtra("backup_name")));
            }
        }).toBlocking().single();
        BackupHelper.importNotes(documentFileCompat);
        BackupHelper.importAttachments(documentFileCompat, this.mNotificationsHelper);
        resetReminders();
        this.mNotificationsHelper.cancel();
        createNotification(intent, this, getString(R.string.data_import_completed), getString(R.string.click_to_refresh_application));
    }

    private synchronized void deleteData(Intent intent) throws Throwable {
        try {
            try {
                String stringExtra = intent.getStringExtra("backup_name");
                File backupDir = StorageHelper.getBackupDir(this, stringExtra);
                StorageHelper.delete(this, backupDir.getAbsolutePath());
                createNotification(intent, this, getString(R.string.data_deletion_completed), stringExtra + " " + getString(R.string.deleted), backupDir);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    private void createNotification(Intent intent, Context context, String str, String str2) {
        Intent intent2;
        if ("action_data_import".equals(intent.getAction()) || "action_data_import_springpad".equals(intent.getAction())) {
            intent2 = new Intent(context, Class.forName("com.app.orsozoxi.SplashScreen"));
            intent2.setAction("action_restart_app");
        } else {
            intent2 = new Intent();
        }
        intent2.setFlags(67108864);
        intent2.addFlags(SQLiteDatabase.CREATE_IF_NECESSARY);
        PendingIntent activity = PendingIntent.getActivity(context, 0, intent2, 201326592);
        NotificationsHelper notificationsHelper = new NotificationsHelper(context);
        notificationsHelper.createNotification(NotificationChannels$NotificationChannelNames.Backups, R.drawable.ic_content_save_white_24dp, str, activity).setMessage(str2).setRingtone(this.prefs.getString("settings_notification_ringtone", null)).setLedActive();
        if (this.prefs.getBoolean("settings_notification_vibration", true)) {
            notificationsHelper.setVibration();
        }
        notificationsHelper.show();
    }

    private void createNotification(Intent intent, Context context, String str, String str2, File file) {
        Intent intent2;
        if ("action_data_import".equals(intent.getAction()) || "action_data_import_springpad".equals(intent.getAction())) {
            try {
                intent2 = new Intent(context, Class.forName("com.app.orsozoxi.SplashScreen"));
                intent2.setAction("action_restart_app");
            } catch (ClassNotFoundException e) {
                Intent intent3 = new Intent();
                e.printStackTrace();
                intent2 = intent3;
            }
        } else {
            intent2 = new Intent();
        }
        intent2.setFlags(67108864);
        intent2.addFlags(SQLiteDatabase.CREATE_IF_NECESSARY);
        PendingIntent activity = PendingIntent.getActivity(context, 0, intent2, 201326592);
        NotificationsHelper notificationsHelper = new NotificationsHelper(context);
        notificationsHelper.createNotification(NotificationChannels$NotificationChannelNames.Backups, R.drawable.ic_content_save_white_24dp, str, activity).setMessage(str2).setRingtone(this.prefs.getString("settings_notification_ringtone", null)).setLedActive();
        if (this.prefs.getBoolean("settings_notification_vibration", true)) {
            notificationsHelper.setVibration();
        }
        notificationsHelper.show();
    }

    private void resetReminders() {
        LogDelegate.d("Resettings reminders");
        Iterator<Note> it2 = DbHelper.getInstance().getNotesWithReminderNotFired().iterator();
        while (it2.hasNext()) {
            ReminderHelper.addReminder(OrsoNotes.getAppContext(), it2.next());
        }
    }
}
