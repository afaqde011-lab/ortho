package org.apache.poi.hssf.util;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class CellReference extends org.apache.poi.ss.util.CellReference {
    public CellReference(int i, int i2) {
        super(i, i2, true, true);
    }

    public CellReference(int i, int i2, boolean z, boolean z2) {
        super(null, i, i2, z, z2);
    }

    public CellReference(String str) {
        super(str);
    }

    public CellReference(String str, int i, int i2, boolean z, boolean z2) {
        super(str, i, i2, z, z2);
    }
}
