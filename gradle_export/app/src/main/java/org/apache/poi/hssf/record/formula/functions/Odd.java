package org.apache.poi.hssf.record.formula.functions;

/* JADX INFO: loaded from: classes6.dex */
public final class Odd extends NumericFunction.OneArg {
    private static final long PARITY_MASK = -2;

    private static long calcOdd(double d) {
        double d2 = d + 1.0d;
        long j = ((long) d2) & (-2);
        return ((double) j) == d2 ? j - 1 : j + 1;
    }

    @Override // org.apache.poi.hssf.record.formula.functions.NumericFunction.OneArg
    protected double evaluate(double d) {
        long jCalcOdd;
        if (d == 0.0d) {
            return 1.0d;
        }
        if (d > 0.0d) {
            jCalcOdd = calcOdd(d);
        } else {
            jCalcOdd = -calcOdd(-d);
        }
        return jCalcOdd;
    }
}
