package com.ibm.icu.impl.breakiter;

import java.text.CharacterIterator;

/* JADX INFO: loaded from: classes4.dex */
public interface LanguageBreakEngine {
    int findBreaks(CharacterIterator characterIterator, int i, int i2, DictionaryBreakEngine.DequeI dequeI, boolean z);

    boolean handles(int i);
}
