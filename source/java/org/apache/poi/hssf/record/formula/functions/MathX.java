package org.apache.poi.hssf.record.formula.functions;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
final class MathX {
    private MathX() {
    }

    public static double acosh(double d) {
        return Math.log(Math.sqrt(Math.pow(d, 2.0d) - 1.0d) + d);
    }

    public static double asinh(double d) {
        return Math.log(Math.sqrt((d * d) + 1.0d) + d);
    }

    public static double atanh(double d) {
        return Math.log((d + 1.0d) / (1.0d - d)) / 2.0d;
    }

    public static double average(double[] dArr) {
        double d = 0.0d;
        for (double d2 : dArr) {
            d += d2;
        }
        return d / ((double) dArr.length);
    }

    public static double ceiling(double d, double d2) {
        if (d < 0.0d && d2 > 0.0d) {
            return Double.NaN;
        }
        if (d > 0.0d && d2 < 0.0d) {
            return Double.NaN;
        }
        if (d == 0.0d || d2 == 0.0d) {
            return 0.0d;
        }
        return Math.ceil(d / d2) * d2;
    }

    public static double cosh(double d) {
        return (Math.pow(2.718281828459045d, d) + Math.pow(2.718281828459045d, -d)) / 2.0d;
    }

    public static double factorial(int i) {
        if (i < 0) {
            return Double.NaN;
        }
        if (i > 170) {
            return Double.POSITIVE_INFINITY;
        }
        double d = 1.0d;
        for (int i2 = 1; i2 <= i; i2++) {
            d *= (double) i2;
        }
        return d;
    }

    public static double floor(double d, double d2) {
        if (d < 0.0d && d2 > 0.0d) {
            return Double.NaN;
        }
        if (d > 0.0d && d2 < 0.0d) {
            return Double.NaN;
        }
        if (d2 == 0.0d && d != 0.0d) {
            return Double.NaN;
        }
        if (d == 0.0d || d2 == 0.0d) {
            return 0.0d;
        }
        return Math.floor(d / d2) * d2;
    }

    public static double max(double[] dArr) {
        double dMax = Double.NEGATIVE_INFINITY;
        for (double d : dArr) {
            dMax = Math.max(dMax, d);
        }
        return dMax;
    }

    public static double min(double[] dArr) {
        double dMin = Double.POSITIVE_INFINITY;
        for (double d : dArr) {
            dMin = Math.min(dMin, d);
        }
        return dMin;
    }

    public static double mod(double d, double d2) {
        if (d2 == 0.0d) {
            return Double.NaN;
        }
        return sign(d) == sign(d2) ? d % d2 : ((d % d2) + d2) % d2;
    }

    public static double nChooseK(int i, int i2) {
        if (i < 0 || i2 < 0 || i < i2) {
            return Double.NaN;
        }
        int i3 = i - i2;
        int iMin = Math.min(i3, i2);
        int iMax = Math.max(i3, i2);
        double d = 1.0d;
        while (iMax < i) {
            iMax++;
            d *= (double) iMax;
        }
        return d / factorial(iMin);
    }

    public static double product(double[] dArr) {
        if (dArr == null || dArr.length <= 0) {
            return 0.0d;
        }
        double d = 1.0d;
        for (double d2 : dArr) {
            d *= d2;
        }
        return d;
    }

    public static double round(double d, int i) {
        if (Double.isNaN(d) || Double.isInfinite(d)) {
            return Double.NaN;
        }
        if (i == 0) {
            return Math.round(d);
        }
        double dPow = Math.pow(10.0d, i);
        return Math.round(d * dPow) / dPow;
    }

    public static double roundDown(double d, int i) {
        if (Double.isNaN(d) || Double.isInfinite(d)) {
            return Double.NaN;
        }
        if (i == 0) {
            return (long) d;
        }
        double dPow = Math.pow(10.0d, i);
        return (((long) sign(d)) * Math.round((Math.abs(d) * dPow) - 0.5d)) / dPow;
    }

    public static double roundUp(double d, int i) {
        if (Double.isNaN(d) || Double.isInfinite(d)) {
            return Double.NaN;
        }
        if (i != 0) {
            double dPow = Math.pow(10.0d, i);
            double dAbs = Math.abs(d * dPow);
            double dSign = sign(d);
            if (dAbs != ((long) dAbs)) {
                dAbs = Math.round(dAbs + 0.5d);
            }
            return dSign * (dAbs / dPow);
        }
        double dAbs2 = Math.abs(d);
        double dSign2 = sign(d);
        long j = (long) dAbs2;
        if (dAbs2 != j) {
            dAbs2 = j + 1;
        }
        return dSign2 * dAbs2;
    }

    public static short sign(double d) {
        int i;
        if (d == 0.0d) {
            i = 0;
        } else {
            i = d < 0.0d ? -1 : 1;
        }
        return (short) i;
    }

    public static double sinh(double d) {
        return (Math.pow(2.718281828459045d, d) - Math.pow(2.718281828459045d, -d)) / 2.0d;
    }

    public static double sum(double[] dArr) {
        double d = 0.0d;
        for (double d2 : dArr) {
            d += d2;
        }
        return d;
    }

    public static double sumsq(double[] dArr) {
        double d = 0.0d;
        for (double d2 : dArr) {
            d += d2 * d2;
        }
        return d;
    }

    public static double tanh(double d) {
        double dPow = Math.pow(2.718281828459045d, d);
        double dPow2 = Math.pow(2.718281828459045d, -d);
        return (dPow - dPow2) / (dPow + dPow2);
    }
}
