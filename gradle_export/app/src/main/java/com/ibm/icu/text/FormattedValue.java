package com.ibm.icu.text;

import java.text.AttributedCharacterIterator;

/* JADX INFO: loaded from: classes5.dex */
public interface FormattedValue extends CharSequence {
    <A extends Appendable> A appendTo(A a);

    boolean nextPosition(ConstrainedFieldPosition constrainedFieldPosition);

    AttributedCharacterIterator toCharacterIterator();

    @Override // java.lang.CharSequence
    String toString();
}
