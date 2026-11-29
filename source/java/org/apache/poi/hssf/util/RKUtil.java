package org.apache.poi.hssf.util;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class RKUtil {
    private RKUtil() {
    }

    public static double decodeNumber(int i) {
        long j = ((long) i) >> 2;
        double dLongBitsToDouble = (i & 2) == 2 ? j : Double.longBitsToDouble(j << 34);
        return (i & 1) == 1 ? dLongBitsToDouble / 100.0d : dLongBitsToDouble;
    }
}
