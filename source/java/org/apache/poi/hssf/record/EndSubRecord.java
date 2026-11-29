package org.apache.poi.hssf.record;

import org.apache.poi.hssf.record.formula.eval.FunctionEval;
import org.apache.poi.util.LittleEndianInput;
import org.apache.poi.util.LittleEndianOutput;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class EndSubRecord extends SubRecord {
    private static final int ENCODED_SIZE = 0;
    public static final short sid = 0;

    public EndSubRecord() {
    }

    public EndSubRecord(LittleEndianInput littleEndianInput, int i) {
        if ((i & FunctionEval.FunctionID.EXTERNAL_FUNC) == 0) {
            return;
        }
        throw new RecordFormatException("Unexpected size (" + i + ")");
    }

    @Override // org.apache.poi.hssf.record.SubRecord
    public Object clone() {
        return new EndSubRecord();
    }

    @Override // org.apache.poi.hssf.record.SubRecord
    protected int getDataSize() {
        return 0;
    }

    public short getSid() {
        return (short) 0;
    }

    @Override // org.apache.poi.hssf.record.SubRecord
    public boolean isTerminating() {
        return true;
    }

    @Override // org.apache.poi.hssf.record.SubRecord
    public void serialize(LittleEndianOutput littleEndianOutput) {
        littleEndianOutput.writeShort(0);
        littleEndianOutput.writeShort(0);
    }

    public String toString() {
        return "[ftEnd]\n[/ftEnd]\n";
    }
}
