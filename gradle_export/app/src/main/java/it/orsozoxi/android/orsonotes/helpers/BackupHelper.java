package it.orsozoxi.android.orsonotes.helpers;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.text.TextUtils;
import android.webkit.MimeTypeMap;
import androidx.autofill.HintConstants;
import com.lazygeniouz.dfc.file.DocumentFileCompat;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.async.DataBackupIntentService;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.models.Attachment;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.utils.BackupAttachmentException;
import it.orsozoxi.android.orsonotes.utils.Constants;
import it.orsozoxi.android.orsonotes.utils.DocumentFileHelper;
import it.orsozoxi.android.orsonotes.utils.Security;
import it.orsozoxi.android.orsonotes.utils.StorageHelper;
import it.orsozoxi.android.orsonotes.utils.TextHelper;
import it.orsozoxi.android.orsonotes.utils.notifications.NotificationsHelper;
import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import org.apache.commons.lang3.StringUtils;
import rx.Observable;
import rx.functions.Action1;
import rx.functions.Func1;

/* JADX INFO: loaded from: classes5.dex */
public abstract class BackupHelper {
    public static void exportNotes(DocumentFileCompat documentFileCompat) {
        Iterator<Note> it2 = DbHelper.getInstance(true).getAllNotes(Boolean.FALSE).iterator();
        while (it2.hasNext()) {
            exportNote(documentFileCompat, it2.next());
        }
    }

    public static void exportNote(DocumentFileCompat documentFileCompat, Note note) {
        SharedPreferences sharedPreferences = OrsoNotes.getAppContext().getSharedPreferences(Constants.PREFS_NAME, 4);
        if (Boolean.TRUE.equals(note.isLocked())) {
            note.setContent(Security.encrypt(note.getContent(), sharedPreferences.getString(HintConstants.AUTOFILL_HINT_PASSWORD, "")));
        }
        try {
            DocumentFileHelper.write(OrsoNotes.getAppContext(), getBackupNoteFile(documentFileCompat, note), note.toJSON());
        } catch (IOException e) {
            LogDelegate.e(String.format("Error on note %s backup: %s", note.get_id(), e.getMessage()));
        }
    }

    public static DocumentFileCompat getBackupNoteFile(DocumentFileCompat documentFileCompat, Note note) {
        return documentFileCompat.createFile("application/json", note.get_id() + (MimeTypeMap.getSingleton().hasMimeType("application/json") ? "" : ".json"));
    }

    public static String getBackupFolderPath() {
        String[] strArrSplit = URI.create(OrsoNotes.getAppContext().getSharedPreferences(Constants.PREFS_NAME, 4).getString("backup_folder", "")).getPath().split(":");
        return strArrSplit[strArrSplit.length - 1];
    }

    public static DocumentFileCompat saveScopedStorageUriInPreferences(Intent intent) {
        Context appContext = OrsoNotes.getAppContext();
        SharedPreferences sharedPreferences = OrsoNotes.getAppContext().getSharedPreferences(Constants.PREFS_NAME, 4);
        appContext.getContentResolver().takePersistableUriPermission(intent.getData(), 0);
        DocumentFileCompat.Companion companion = DocumentFileCompat.INSTANCE;
        DocumentFileCompat documentFileCompatFromTreeUri = companion.fromTreeUri(OrsoNotes.getAppContext(), intent.getData());
        if (Constants.PREFS_NAME.equals(documentFileCompatFromTreeUri.getName())) {
            sharedPreferences.edit().putString("backup_folder", documentFileCompatFromTreeUri.getUri().toString()).apply();
            return documentFileCompatFromTreeUri;
        }
        DocumentFileCompat documentFileCompatFindFile = documentFileCompatFromTreeUri.findFile(Constants.PREFS_NAME);
        if (documentFileCompatFindFile == null || !documentFileCompatFindFile.isDirectory()) {
            documentFileCompatFindFile = companion.fromTreeUri(appContext, intent.getData()).createDirectory(Constants.PREFS_NAME);
        }
        sharedPreferences.edit().putString("backup_folder", documentFileCompatFindFile.getUri().toString()).apply();
        return documentFileCompatFindFile;
    }

    public static void exportAttachments(DocumentFileCompat documentFileCompat, NotificationsHelper notificationsHelper) {
        exportAttachments(notificationsHelper, documentFileCompat.createDirectory(StorageHelper.getAttachmentDir().getName()), DbHelper.getInstance().getAllAttachments(), null);
    }

    public static boolean exportAttachments(NotificationsHelper notificationsHelper, final DocumentFileCompat documentFileCompat, final List<Attachment> list, List<Attachment> list2) {
        if (list2 == null) {
            list2 = Collections.EMPTY_LIST;
        }
        Iterator<Attachment> it2 = list.iterator();
        boolean z = true;
        String str = "";
        int i = 0;
        int i2 = 0;
        while (it2.hasNext()) {
            try {
                exportAttachment(documentFileCompat, it2.next());
                i++;
            } catch (BackupAttachmentException unused) {
                i2++;
                str = " (" + i2 + " " + OrsoNotes.getAppContext().getString(R.string.failed) + ")";
                z = false;
            }
            notifyAttachmentBackup(notificationsHelper, list, i, str);
        }
        Observable.from(list2).filter(new Func1() { // from class: it.orsozoxi.android.orsonotes.helpers.BackupHelper$$ExternalSyntheticLambda5
            @Override // rx.functions.Func1
            public final Object call(Object obj) {
                return Boolean.valueOf(!list.contains((Attachment) obj));
            }
        }).forEach(new Action1() { // from class: it.orsozoxi.android.orsonotes.helpers.BackupHelper$$ExternalSyntheticLambda6
            @Override // rx.functions.Action1
            public final void call(Object obj) {
                documentFileCompat.findFile(((Attachment) obj).getUri().getLastPathSegment()).delete();
            }
        });
        return z;
    }

    private static void notifyAttachmentBackup(NotificationsHelper notificationsHelper, List<Attachment> list, int i, String str) {
        if (notificationsHelper != null) {
            notificationsHelper.updateMessage(TextHelper.capitalize(OrsoNotes.getAppContext().getString(R.string.attachment)) + " " + i + "/" + list.size() + str);
        }
    }

    private static void exportAttachment(DocumentFileCompat documentFileCompat, Attachment attachment) throws BackupAttachmentException {
        try {
            DocumentFileHelper.copyFileTo(OrsoNotes.getAppContext(), new File(attachment.getUri().getPath()), documentFileCompat.createFile("", attachment.getUri().getLastPathSegment()));
        } catch (Exception e) {
            LogDelegate.e("Error during attachment backup: " + attachment.getUriPath(), e);
            throw new BackupAttachmentException(e);
        }
    }

    public static List<Note> importNotes(DocumentFileCompat documentFileCompat) {
        return (List) Observable.from(documentFileCompat.listFiles()).filter(new Func1() { // from class: it.orsozoxi.android.orsonotes.helpers.BackupHelper$$ExternalSyntheticLambda0
            @Override // rx.functions.Func1
            public final Object call(Object obj) {
                return Boolean.valueOf(((DocumentFileCompat) obj).getName().matches("\\d{13}.json"));
            }
        }).map(new Func1() { // from class: it.orsozoxi.android.orsonotes.helpers.BackupHelper$$ExternalSyntheticLambda1
            @Override // rx.functions.Func1
            public final Object call(Object obj) {
                return BackupHelper.importNote((DocumentFileCompat) obj);
            }
        }).filter(new Func1() { // from class: it.orsozoxi.android.orsonotes.helpers.BackupHelper$$ExternalSyntheticLambda2
            @Override // rx.functions.Func1
            public final Object call(Object obj) {
                return Boolean.valueOf(((Note) obj) != null);
            }
        }).toList().toBlocking().single();
    }

    public static Note importNote(DocumentFileCompat documentFileCompat) {
        SharedPreferences sharedPreferences = OrsoNotes.getAppContext().getSharedPreferences(Constants.PREFS_NAME, 4);
        Note importNote = getImportNote(documentFileCompat);
        if (Boolean.TRUE.equals(importNote.isLocked())) {
            if (StringUtils.isEmpty(sharedPreferences.getString(HintConstants.AUTOFILL_HINT_PASSWORD, ""))) {
                return null;
            }
            importNote.setContent(Security.decrypt(importNote.getContent(), sharedPreferences.getString(HintConstants.AUTOFILL_HINT_PASSWORD, "")));
        }
        if (importNote.getCategory() != null) {
            DbHelper.getInstance().updateCategory(importNote.getCategory());
        }
        DbHelper.getInstance().updateNote(importNote, false);
        return importNote;
    }

    public static Note getImportNote(DocumentFileCompat documentFileCompat) {
        try {
            Note note = new Note();
            String content = DocumentFileHelper.readContent(OrsoNotes.getAppContext(), documentFileCompat);
            if (!TextUtils.isEmpty(content)) {
                note.buildFromJson(content);
            }
            return note;
        } catch (IOException unused) {
            LogDelegate.e("Error parsing note json");
            return new Note();
        }
    }

    public static boolean importAttachments(DocumentFileCompat documentFileCompat, final NotificationsHelper notificationsHelper) {
        final AtomicBoolean atomicBoolean = new AtomicBoolean(true);
        final File attachmentDir = StorageHelper.getAttachmentDir();
        DocumentFileCompat documentFileCompatFindFile = documentFileCompat.findFile(attachmentDir.getName());
        if (!documentFileCompatFindFile.exists()) {
            return false;
        }
        final AtomicInteger atomicInteger = new AtomicInteger();
        final ArrayList<Attachment> allAttachments = DbHelper.getInstance().getAllAttachments();
        final List<DocumentFileCompat> listListFiles = documentFileCompatFindFile.listFiles();
        Observable.from(allAttachments).forEach(new Action1() { // from class: it.orsozoxi.android.orsonotes.helpers.BackupHelper$$ExternalSyntheticLambda3
            @Override // rx.functions.Action1
            public final void call(Object obj) {
                BackupHelper.lambda$importAttachments$6(listListFiles, attachmentDir, notificationsHelper, atomicInteger, allAttachments, atomicBoolean, (Attachment) obj);
            }
        });
        return atomicBoolean.get();
    }

    static /* synthetic */ void lambda$importAttachments$6(List list, File file, NotificationsHelper notificationsHelper, AtomicInteger atomicInteger, ArrayList arrayList, AtomicBoolean atomicBoolean, Attachment attachment) {
        try {
            importAttachment(list, file, attachment);
            if (notificationsHelper != null) {
                notificationsHelper.updateMessage(TextHelper.capitalize(OrsoNotes.getAppContext().getString(R.string.attachment)) + " " + atomicInteger.incrementAndGet() + "/" + arrayList.size());
            }
        } catch (BackupAttachmentException unused) {
            atomicBoolean.set(false);
        }
    }

    static void importAttachment(List<DocumentFileCompat> list, File file, Attachment attachment) throws BackupAttachmentException {
        final String lastPathSegment = attachment.getUri().getLastPathSegment();
        try {
            DocumentFileHelper.copyFileTo(OrsoNotes.getAppContext(), (DocumentFileCompat) Observable.from(list).filter(new Func1() { // from class: it.orsozoxi.android.orsonotes.helpers.BackupHelper$$ExternalSyntheticLambda4
                @Override // rx.functions.Func1
                public final Object call(Object obj) {
                    return Boolean.valueOf(lastPathSegment.equals(((DocumentFileCompat) obj).getName()));
                }
            }).toBlocking().single(), new File(file, lastPathSegment));
        } catch (Exception e) {
            LogDelegate.e("Error importing the attachment " + attachment.getUri().getPath(), e);
            throw new BackupAttachmentException(e);
        }
    }

    public static void startBackupService(String str) {
        Intent intent = new Intent(OrsoNotes.getAppContext(), (Class<?>) DataBackupIntentService.class);
        intent.setAction("action_data_export");
        intent.putExtra("backup_name", str);
        OrsoNotes.getAppContext().startService(intent);
    }
}
