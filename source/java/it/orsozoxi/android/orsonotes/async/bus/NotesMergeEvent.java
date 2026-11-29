package it.orsozoxi.android.orsonotes.async.bus;

import it.orsozoxi.android.orsonotes.helpers.LogDelegate;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class NotesMergeEvent {
    public final boolean keepMergedNotes;

    public NotesMergeEvent(boolean z) {
        LogDelegate.d(getClass().getName());
        this.keepMergedNotes = z;
    }
}
