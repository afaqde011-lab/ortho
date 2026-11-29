package it.gmariotti.changelibs.library.internal;

import java.util.LinkedList;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class ChangeLog {
    private boolean bulletedList;
    private LinkedList<ChangeLogRow> rows = new LinkedList<>();

    public void addRow(ChangeLogRow changeLogRow) {
        if (changeLogRow != null) {
            if (this.rows == null) {
                this.rows = new LinkedList<>();
            }
            this.rows.add(changeLogRow);
        }
    }

    public void clearAllRows() {
        this.rows = new LinkedList<>();
    }

    public LinkedList<ChangeLogRow> getRows() {
        return this.rows;
    }

    public boolean isBulletedList() {
        return this.bulletedList;
    }

    public void setBulletedList(boolean z) {
        this.bulletedList = z;
    }

    public void setRows(LinkedList<ChangeLogRow> linkedList) {
        this.rows = linkedList;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("bulletedList=" + this.bulletedList);
        sb.append("\n");
        LinkedList<ChangeLogRow> linkedList = this.rows;
        if (linkedList != null) {
            for (ChangeLogRow changeLogRow : linkedList) {
                sb.append("row=[");
                sb.append(changeLogRow.toString());
                sb.append("]\n");
            }
        } else {
            sb.append("rows:none");
        }
        return sb.toString();
    }
}
