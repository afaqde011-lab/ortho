package com.ibm.icu.text;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
interface UnicodeReplacer {
    void addReplacementSetTo(UnicodeSet unicodeSet);

    int replace(Replaceable replaceable, int i, int i2, int[] iArr);

    String toReplacerPattern(boolean z);
}
