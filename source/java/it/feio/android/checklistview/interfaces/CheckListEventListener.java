package it.feio.android.checklistview.interfaces;

import android.view.KeyEvent;
import it.feio.android.checklistview.models.CheckListViewItem;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface CheckListEventListener {
    void onEditorActionPerformed(CheckListViewItem checkListViewItem, int i, KeyEvent keyEvent);

    void onItemChecked(CheckListViewItem checkListViewItem, boolean z);

    void onLineDeleted(CheckListViewItem checkListViewItem);

    void onNewLineItemEdited(CheckListViewItem checkListViewItem);
}
