package com.ibm.icu.impl.number.parse;

/* JADX INFO: loaded from: classes4.dex */
public class RequireNumberValidator extends ValidationMatcher {
    @Override // com.ibm.icu.impl.number.parse.NumberParseMatcher
    public void postProcess(ParsedNumber parsedNumber) {
        if (parsedNumber.seenNumber()) {
            return;
        }
        parsedNumber.flags |= 256;
    }

    public String toString() {
        return "<RequireNumber>";
    }
}
