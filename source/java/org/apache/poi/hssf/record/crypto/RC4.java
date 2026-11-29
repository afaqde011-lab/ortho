package org.apache.poi.hssf.record.crypto;

import org.apache.poi.hssf.record.formula.eval.FunctionEval;
import org.apache.poi.util.HexDump;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
final class RC4 {
    private int _i;
    private int _j;
    private final byte[] _s = new byte[256];

    public RC4(byte[] bArr) {
        int length = bArr.length;
        for (int i = 0; i < 256; i++) {
            this._s[i] = (byte) i;
        }
        int i2 = 0;
        for (int i3 = 0; i3 < 256; i3++) {
            int i4 = i2 + bArr[i3 % length];
            byte[] bArr2 = this._s;
            byte b = bArr2[i3];
            i2 = (i4 + b) & FunctionEval.FunctionID.EXTERNAL_FUNC;
            bArr2[i3] = bArr2[i2];
            bArr2[i2] = b;
        }
        this._i = 0;
        this._j = 0;
    }

    public void encrypt(byte[] bArr) {
        for (int i = 0; i < bArr.length; i++) {
            bArr[i] = (byte) (bArr[i] ^ output());
        }
    }

    public void encrypt(byte[] bArr, int i, int i2) {
        int i3 = i2 + i;
        while (i < i3) {
            bArr[i] = (byte) (bArr[i] ^ output());
            i++;
        }
    }

    public byte output() {
        int i = (this._i + 1) & FunctionEval.FunctionID.EXTERNAL_FUNC;
        this._i = i;
        int i2 = this._j;
        byte[] bArr = this._s;
        byte b = bArr[i];
        int i3 = (i2 + b) & FunctionEval.FunctionID.EXTERNAL_FUNC;
        this._j = i3;
        bArr[i] = bArr[i3];
        bArr[i3] = b;
        return bArr[(bArr[i] + b) & FunctionEval.FunctionID.EXTERNAL_FUNC];
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(getClass().getName()).append(" [i=");
        stringBuffer.append(this._i);
        stringBuffer.append(" j=").append(this._j);
        stringBuffer.append("]\n");
        stringBuffer.append(HexDump.dump(this._s, 0L, 0));
        return stringBuffer.toString();
    }
}
