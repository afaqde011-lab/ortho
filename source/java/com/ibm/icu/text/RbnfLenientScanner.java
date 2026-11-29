package com.ibm.icu.text;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Deprecated
public interface RbnfLenientScanner {
    @Deprecated
    boolean allIgnorable(String str);

    @Deprecated
    int[] findText(String str, String str2, int i);

    @Deprecated
    int prefixLength(String str, String str2);
}
