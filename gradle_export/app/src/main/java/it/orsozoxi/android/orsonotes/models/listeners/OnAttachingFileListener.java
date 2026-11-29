package it.orsozoxi.android.orsonotes.models.listeners;

import it.orsozoxi.android.orsonotes.models.Attachment;

/* JADX INFO: loaded from: classes5.dex */
public interface OnAttachingFileListener {
    void onAttachingFileErrorOccurred(Attachment attachment);

    void onAttachingFileFinished(Attachment attachment);
}
