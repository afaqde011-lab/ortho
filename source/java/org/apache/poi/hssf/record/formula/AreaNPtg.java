package org.apache.poi.hssf.record.formula;

import org.apache.poi.util.LittleEndianInput;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class AreaNPtg extends Area2DPtgBase {
    public static final short sid = 45;

    public AreaNPtg(LittleEndianInput littleEndianInput) {
        super(littleEndianInput);
    }

    @Override // org.apache.poi.hssf.record.formula.Area2DPtgBase
    protected byte getSid() {
        return (byte) 45;
    }
}
