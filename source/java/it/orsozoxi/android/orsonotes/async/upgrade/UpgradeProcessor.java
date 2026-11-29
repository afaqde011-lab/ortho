package it.orsozoxi.android.orsonotes.async.upgrade;

import android.content.ContentValues;
import android.net.Uri;
import android.text.TextUtils;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.models.Attachment;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.utils.ReminderHelper;
import it.orsozoxi.android.orsonotes.utils.StorageHelper;
import java.io.File;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.apache.commons.io.FilenameUtils;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class UpgradeProcessor {
    private static final String METHODS_PREFIX = "onUpgradeTo";
    private static UpgradeProcessor instance;

    private UpgradeProcessor() {
    }

    private static UpgradeProcessor getInstance() {
        if (instance == null) {
            instance = new UpgradeProcessor();
        }
        return instance;
    }

    private List<Method> getMethodsToLaunch(int i, int i2) {
        int i3;
        ArrayList arrayList = new ArrayList();
        for (Method method : getInstance().getClass().getDeclaredMethods()) {
            if (method.getName().contains(METHODS_PREFIX) && i <= (i3 = Integer.parseInt(method.getName().replace(METHODS_PREFIX, ""))) && i3 <= i2) {
                arrayList.add(method);
            }
        }
        return arrayList;
    }

    private void onUpgradeTo476() {
        DbHelper dbHelper = DbHelper.getInstance();
        ArrayList<Attachment> allAttachments = dbHelper.getAllAttachments();
        int size = allAttachments.size();
        int i = 0;
        while (i < size) {
            Attachment attachment = allAttachments.get(i);
            i++;
            Attachment attachment2 = attachment;
            if (attachment2.getMime_type() == null) {
                String mimeType = StorageHelper.getMimeType(attachment2.getUri().toString());
                if (TextUtils.isEmpty(mimeType)) {
                    attachment2.setMime_type("file/*");
                } else {
                    String strReplaceFirst = mimeType.replaceFirst("/.*", "");
                    strReplaceFirst.getClass();
                    strReplaceFirst.hashCode();
                    switch (strReplaceFirst) {
                        case "audio":
                            attachment2.setMime_type("audio/amr");
                            break;
                        case "image":
                            attachment2.setMime_type("image/jpeg");
                            break;
                        case "video":
                            attachment2.setMime_type("video/mp4");
                            break;
                        default:
                            attachment2.setMime_type("file/*");
                            break;
                    }
                    dbHelper.updateAttachment(attachment2);
                }
            }
        }
    }

    private void onUpgradeTo480() {
        DbHelper dbHelper = DbHelper.getInstance();
        ArrayList<Attachment> allAttachments = dbHelper.getAllAttachments();
        int size = allAttachments.size();
        int i = 0;
        while (i < size) {
            Attachment attachment = allAttachments.get(i);
            i++;
            Attachment attachment2 = attachment;
            if ("audio/3gp".equals(attachment2.getMime_type()) || "audio/3gpp".equals(attachment2.getMime_type())) {
                File file = new File(attachment2.getUriPath());
                FilenameUtils.getExtension(file.getName());
                File file2 = new File(file.getParent(), file.getName().replace(FilenameUtils.getExtension(file.getName()), ".amr"));
                file.renameTo(file2);
                attachment2.setUri(Uri.fromFile(file2));
                attachment2.setMime_type("audio/amr");
                dbHelper.updateAttachment(attachment2);
            }
        }
    }

    private void onUpgradeTo482() {
        Iterator<Note> it2 = DbHelper.getInstance().getNotesWithReminderNotFired().iterator();
        while (it2.hasNext()) {
            ReminderHelper.addReminder(OrsoNotes.getAppContext(), it2.next());
        }
    }

    private void onUpgradeTo501() {
        ArrayList arrayList = new ArrayList();
        for (Note note : DbHelper.getInstance().getAllNotes(Boolean.FALSE)) {
            if (arrayList.contains(note.getCreation())) {
                ContentValues contentValues = new ContentValues();
                contentValues.put("creation", Long.valueOf(note.getCreation().longValue() + ((long) (Math.random() * 999.0d))));
                DbHelper.getInstance().getDatabase().update("notes", contentValues, "title = ? AND creation = ? AND content = ?", new String[]{note.getTitle(), String.valueOf(note.getCreation()), note.getContent()});
            }
            arrayList.add(note.getCreation());
        }
    }

    public static void process(int i, int i2) {
        try {
            for (Method method : getInstance().getMethodsToLaunch(i, i2)) {
                LogDelegate.d("Running upgrade processing method: " + method.getName());
                method.invoke(getInstance(), null);
            }
        } catch (IllegalAccessException | SecurityException | InvocationTargetException e) {
            LogDelegate.e("Explosion processing upgrade!", e);
            throw e;
        }
    }
}
