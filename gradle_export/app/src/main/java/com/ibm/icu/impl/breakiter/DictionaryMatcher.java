package com.ibm.icu.impl.breakiter;

import java.text.CharacterIterator;

/* JADX INFO: loaded from: classes4.dex */
abstract class DictionaryMatcher {
    public abstract int getType();

    public abstract int matches(CharacterIterator characterIterator, int i, int[] iArr, int[] iArr2, int i2, int[] iArr3);

    DictionaryMatcher() {
    }

    public int matches(CharacterIterator characterIterator, int i, int[] iArr, int[] iArr2, int i2) {
        return matches(characterIterator, i, iArr, iArr2, i2, null);
    }
}
