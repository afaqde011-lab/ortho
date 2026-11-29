package org.apache.poi.hssf.model;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.apache.poi.hssf.record.Record;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class WorkbookRecordList implements Iterable<Record> {
    private List<Record> records = new ArrayList();
    private int protpos = 0;
    private int bspos = 0;
    private int tabpos = 0;
    private int fontpos = 0;
    private int xfpos = 0;
    private int backuppos = 0;
    private int namepos = 0;
    private int supbookpos = 0;
    private int externsheetPos = 0;
    private int palettepos = -1;

    public void add(int i, Record record) {
        this.records.add(i, record);
        if (getProtpos() >= i) {
            setProtpos(this.protpos + 1);
        }
        if (getBspos() >= i) {
            setBspos(this.bspos + 1);
        }
        if (getTabpos() >= i) {
            setTabpos(this.tabpos + 1);
        }
        if (getFontpos() >= i) {
            setFontpos(this.fontpos + 1);
        }
        if (getXfpos() >= i) {
            setXfpos(this.xfpos + 1);
        }
        if (getBackuppos() >= i) {
            setBackuppos(this.backuppos + 1);
        }
        if (getNamepos() >= i) {
            setNamepos(this.namepos + 1);
        }
        if (getSupbookpos() >= i) {
            setSupbookpos(this.supbookpos + 1);
        }
        if (getPalettepos() != -1 && getPalettepos() >= i) {
            setPalettepos(this.palettepos + 1);
        }
        if (getExternsheetPos() >= i) {
            setExternsheetPos(getExternsheetPos() + 1);
        }
    }

    public Record get(int i) {
        return this.records.get(i);
    }

    public int getBackuppos() {
        return this.backuppos;
    }

    public int getBspos() {
        return this.bspos;
    }

    public int getExternsheetPos() {
        return this.externsheetPos;
    }

    public int getFontpos() {
        return this.fontpos;
    }

    public int getNamepos() {
        return this.namepos;
    }

    public int getPalettepos() {
        return this.palettepos;
    }

    public int getProtpos() {
        return this.protpos;
    }

    public List<Record> getRecords() {
        return this.records;
    }

    public int getSupbookpos() {
        return this.supbookpos;
    }

    public int getTabpos() {
        return this.tabpos;
    }

    public int getXfpos() {
        return this.xfpos;
    }

    @Override // java.lang.Iterable
    public Iterator<Record> iterator() {
        return this.records.iterator();
    }

    public void remove(int i) {
        this.records.remove(i);
        if (getProtpos() >= i) {
            setProtpos(this.protpos - 1);
        }
        if (getBspos() >= i) {
            setBspos(this.bspos - 1);
        }
        if (getTabpos() >= i) {
            setTabpos(this.tabpos - 1);
        }
        if (getFontpos() >= i) {
            setFontpos(this.fontpos - 1);
        }
        if (getXfpos() >= i) {
            setXfpos(this.xfpos - 1);
        }
        if (getBackuppos() >= i) {
            setBackuppos(this.backuppos - 1);
        }
        if (getNamepos() >= i) {
            setNamepos(getNamepos() - 1);
        }
        if (getSupbookpos() >= i) {
            setSupbookpos(getSupbookpos() - 1);
        }
        if (getPalettepos() != -1 && getPalettepos() >= i) {
            setPalettepos(this.palettepos - 1);
        }
        if (getExternsheetPos() >= i) {
            setExternsheetPos(getExternsheetPos() - 1);
        }
    }

    public void remove(Object obj) {
        remove(this.records.indexOf(obj));
    }

    public void setBackuppos(int i) {
        this.backuppos = i;
    }

    public void setBspos(int i) {
        this.bspos = i;
    }

    public void setExternsheetPos(int i) {
        this.externsheetPos = i;
    }

    public void setFontpos(int i) {
        this.fontpos = i;
    }

    public void setNamepos(int i) {
        this.namepos = i;
    }

    public void setPalettepos(int i) {
        this.palettepos = i;
    }

    public void setProtpos(int i) {
        this.protpos = i;
    }

    public void setRecords(List<Record> list) {
        this.records = list;
    }

    public void setSupbookpos(int i) {
        this.supbookpos = i;
    }

    public void setTabpos(int i) {
        this.tabpos = i;
    }

    public void setXfpos(int i) {
        this.xfpos = i;
    }

    public int size() {
        return this.records.size();
    }
}
