package com.ibm.icu.message2;

import com.ibm.icu.text.ConstrainedFieldPosition;
import com.ibm.icu.text.FormattedValue;
import com.ibm.icu.text.UnicodeSet$;
import java.io.IOException;
import java.text.AttributedCharacterIterator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Deprecated
public class PlainStringFormattedValue implements FormattedValue {
    private final String value;

    @Deprecated
    public PlainStringFormattedValue(String str) {
        if (str == null) {
            throw new IllegalAccessError("Should not try to wrap a null in a formatted value");
        }
        this.value = str;
    }

    @Deprecated
    public <A extends Appendable> A appendTo(A a) {
        try {
            a.append(this.value);
            return a;
        } catch (IOException e) {
            throw UnicodeSet$.ExternalSyntheticApiModelOutline0.m("problem appending", e);
        }
    }

    @Deprecated
    public char charAt(int i) {
        return this.value.charAt(i);
    }

    @Deprecated
    public int length() {
        String str = this.value;
        if (str == null) {
            return 0;
        }
        return str.length();
    }

    @Deprecated
    public boolean nextPosition(ConstrainedFieldPosition constrainedFieldPosition) {
        throw new RuntimeException("nextPosition not yet implemented");
    }

    @Deprecated
    public CharSequence subSequence(int i, int i2) {
        return this.value.subSequence(i, i2);
    }

    @Deprecated
    public AttributedCharacterIterator toCharacterIterator() {
        throw new RuntimeException("toCharacterIterator not yet implemented");
    }

    @Deprecated
    public String toString() {
        return this.value;
    }
}
