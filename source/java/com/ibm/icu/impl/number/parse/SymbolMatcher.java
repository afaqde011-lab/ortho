package com.ibm.icu.impl.number.parse;

import com.ibm.icu.impl.StaticUnicodeSets;
import com.ibm.icu.impl.StringSegment;
import com.ibm.icu.text.UnicodeSet;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public abstract class SymbolMatcher implements NumberParseMatcher {
    protected final String string;
    protected final UnicodeSet uniSet;

    protected SymbolMatcher(StaticUnicodeSets.Key key) {
        this.string = "";
        this.uniSet = StaticUnicodeSets.get(key);
    }

    protected SymbolMatcher(String str, UnicodeSet unicodeSet) {
        this.string = str;
        this.uniSet = unicodeSet;
    }

    protected abstract void accept(StringSegment stringSegment, ParsedNumber parsedNumber);

    public UnicodeSet getSet() {
        return this.uniSet;
    }

    protected abstract boolean isDisabled(ParsedNumber parsedNumber);

    @Override // com.ibm.icu.impl.number.parse.NumberParseMatcher
    public boolean match(StringSegment stringSegment, ParsedNumber parsedNumber) {
        int commonPrefixLength;
        if (isDisabled(parsedNumber)) {
            return false;
        }
        if (this.string.isEmpty()) {
            commonPrefixLength = 0;
        } else {
            commonPrefixLength = stringSegment.getCommonPrefixLength(this.string);
            if (commonPrefixLength == this.string.length()) {
                stringSegment.adjustOffset(this.string.length());
                accept(stringSegment, parsedNumber);
                return false;
            }
        }
        if (!stringSegment.startsWith(this.uniSet)) {
            return commonPrefixLength == stringSegment.length();
        }
        stringSegment.adjustOffsetByCodePoint();
        accept(stringSegment, parsedNumber);
        return false;
    }

    @Override // com.ibm.icu.impl.number.parse.NumberParseMatcher
    public void postProcess(ParsedNumber parsedNumber) {
    }

    @Override // com.ibm.icu.impl.number.parse.NumberParseMatcher
    public boolean smokeTest(StringSegment stringSegment) {
        return stringSegment.startsWith(this.uniSet) || stringSegment.startsWith(this.string);
    }
}
