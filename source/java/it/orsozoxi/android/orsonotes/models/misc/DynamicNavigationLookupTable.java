package it.orsozoxi.android.orsonotes.models.misc;

import de.greenrobot.event.EventBus;
import it.orsozoxi.android.orsonotes.async.bus.DynamicNavigationReadyEvent;
import it.orsozoxi.android.orsonotes.async.bus.NotesUpdatedEvent;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.models.Note;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class DynamicNavigationLookupTable {
    private static DynamicNavigationLookupTable instance;
    int archived;
    int reminders;
    int trashed;
    int uncategorized;

    private DynamicNavigationLookupTable() {
        EventBus.getDefault().register(this);
        update();
    }

    public static DynamicNavigationLookupTable getInstance() {
        if (instance == null) {
            instance = new DynamicNavigationLookupTable();
        }
        return instance;
    }

    public int getArchived() {
        return this.archived;
    }

    public int getReminders() {
        return this.reminders;
    }

    public int getTrashed() {
        return this.trashed;
    }

    public int getUncategorized() {
        return this.uncategorized;
    }

    /* JADX INFO: renamed from: lambda$update$0$it-orsozoxi-android-orsonotes-models-misc-DynamicNavigationLookupTable, reason: not valid java name */
    /* synthetic */ void m170x1643da40() {
        this.reminders = 0;
        this.uncategorized = 0;
        this.trashed = 0;
        this.archived = 0;
        List<Note> allNotes = DbHelper.getInstance().getAllNotes(Boolean.FALSE);
        for (int i = 0; i < allNotes.size(); i++) {
            if (allNotes.get(i).isTrashed().booleanValue()) {
                this.trashed++;
            } else if (allNotes.get(i).isArchived().booleanValue()) {
                this.archived++;
            } else if (allNotes.get(i).getAlarm() != null) {
                this.reminders++;
            }
            if (allNotes.get(i).getCategory() == null || allNotes.get(i).getCategory().getId().equals(0L)) {
                this.uncategorized++;
            }
        }
        EventBus.getDefault().post(new DynamicNavigationReadyEvent());
        LogDelegate.d("Dynamic menu finished counting items");
    }

    public void onEventAsync(NotesUpdatedEvent notesUpdatedEvent) {
        update();
    }

    public void update() {
        new Runnable() { // from class: it.orsozoxi.android.orsonotes.models.misc.DynamicNavigationLookupTable$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m170x1643da40();
            }
        }.run();
    }
}
