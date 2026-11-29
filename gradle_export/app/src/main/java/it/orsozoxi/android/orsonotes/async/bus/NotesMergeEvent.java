package it.orsozoxi.android.orsonotes.async.bus;

import it.orsozoxi.android.orsonotes.helpers.LogDelegate;

/* JADX INFO: loaded from: classes5.dex */
public class NotesMergeEvent {
    public final boolean keepMergedNotes;

    public NotesMergeEvent(boolean z) {
        LogDelegate.d(getClass().getName());
        this.keepMergedNotes = z;
    }
}
