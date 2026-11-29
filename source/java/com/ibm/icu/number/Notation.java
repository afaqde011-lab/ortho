package com.ibm.icu.number;

import com.ibm.icu.text.CompactDecimalFormat;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class Notation {
    private static final ScientificNotation SCIENTIFIC = new ScientificNotation(1, false, 1, NumberFormatter.SignDisplay.AUTO);
    private static final ScientificNotation ENGINEERING = new ScientificNotation(3, false, 1, NumberFormatter.SignDisplay.AUTO);
    private static final CompactNotation COMPACT_SHORT = new CompactNotation(CompactDecimalFormat.CompactStyle.SHORT);
    private static final CompactNotation COMPACT_LONG = new CompactNotation(CompactDecimalFormat.CompactStyle.LONG);
    private static final SimpleNotation SIMPLE = new SimpleNotation();

    Notation() {
    }

    public static CompactNotation compactLong() {
        return COMPACT_LONG;
    }

    public static CompactNotation compactShort() {
        return COMPACT_SHORT;
    }

    public static ScientificNotation engineering() {
        return ENGINEERING;
    }

    public static ScientificNotation scientific() {
        return SCIENTIFIC;
    }

    public static SimpleNotation simple() {
        return SIMPLE;
    }
}
