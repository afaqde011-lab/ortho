package com.ibm.icu.impl;

import com.ibm.icu.text.Replaceable;
import com.ibm.icu.text.ReplaceableString;
import com.ibm.icu.text.Transliterator;
import com.ibm.icu.text.UnicodeMatcher;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class UtilityExtensions {
    public static void appendToRule(StringBuffer stringBuffer, UnicodeMatcher unicodeMatcher, boolean z, StringBuffer stringBuffer2) {
        if (unicodeMatcher != null) {
            appendToRule(stringBuffer, unicodeMatcher.toPattern(z), true, z, stringBuffer2);
        }
    }

    public static void appendToRule(StringBuffer stringBuffer, String str, boolean z, boolean z2, StringBuffer stringBuffer2) {
        for (int i = 0; i < str.length(); i++) {
            Utility.appendToRule(stringBuffer, str.charAt(i), z, z2, stringBuffer2);
        }
    }

    public static String formatInput(Replaceable replaceable, Transliterator.Position position) {
        return formatInput((ReplaceableString) replaceable, position);
    }

    public static String formatInput(ReplaceableString replaceableString, Transliterator.Position position) {
        StringBuffer stringBuffer = new StringBuffer();
        formatInput(stringBuffer, replaceableString, position);
        return Utility.escape(stringBuffer.toString());
    }

    public static StringBuffer formatInput(StringBuffer stringBuffer, Replaceable replaceable, Transliterator.Position position) {
        return formatInput(stringBuffer, (ReplaceableString) replaceable, position);
    }

    public static StringBuffer formatInput(StringBuffer stringBuffer, ReplaceableString replaceableString, Transliterator.Position position) {
        if (position.contextStart >= 0 && position.contextStart <= position.start && position.start <= position.limit && position.limit <= position.contextLimit && position.contextLimit <= replaceableString.length()) {
            String strSubstring = replaceableString.substring(position.contextStart, position.start);
            stringBuffer.append(AbstractJsonLexerKt.BEGIN_OBJ).append(strSubstring).append('|').append(replaceableString.substring(position.start, position.limit)).append('|').append(replaceableString.substring(position.limit, position.contextLimit)).append(AbstractJsonLexerKt.END_OBJ);
            return stringBuffer;
        }
        stringBuffer.append("INVALID Position {cs=" + position.contextStart + ", s=" + position.start + ", l=" + position.limit + ", cl=" + position.contextLimit + "} on " + replaceableString);
        return stringBuffer;
    }
}
