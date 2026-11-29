package com.ibm.icu.text;

import com.ibm.icu.impl.IllegalIcuArgumentException;
import com.ibm.icu.impl.PatternProps;
import com.ibm.icu.impl.Utility;
import com.ibm.icu.lang.UCharacter;
import java.text.ParsePosition;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import kotlin.text.Typography;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
class TransliteratorParser {
    private static final char ALT_FORWARD_RULE_OP = 8594;
    private static final char ALT_FUNCTION = 8710;
    private static final char ALT_FWDREV_RULE_OP = 8596;
    private static final char ALT_REVERSE_RULE_OP = 8592;
    private static final char ANCHOR_START = '^';
    private static final char CONTEXT_ANTE = '{';
    private static final char CONTEXT_POST = '}';
    private static final char CURSOR_OFFSET = '@';
    private static final char CURSOR_POS = '|';
    private static final char DOT = '.';
    private static final String DOT_SET = "[^[:Zp:][:Zl:]\\r\\n$]";
    private static final char END_OF_RULE = ';';
    private static final char ESCAPE = '\\';
    private static final char FORWARD_RULE_OP = '>';
    private static final char FUNCTION = '&';
    private static final char FWDREV_RULE_OP = '~';
    private static final String HALF_ENDERS = "=><←→↔;";
    private static final String ID_TOKEN = "::";
    private static final int ID_TOKEN_LEN = 2;
    private static final char KLEENE_STAR = '*';
    private static final char ONE_OR_MORE = '+';
    private static final String OPERATORS = "=><←→↔";
    private static final char QUOTE = '\'';
    private static final char REVERSE_RULE_OP = '<';
    private static final char RULE_COMMENT_CHAR = '#';
    private static final char SEGMENT_CLOSE = ')';
    private static final char SEGMENT_OPEN = '(';
    private static final char VARIABLE_DEF_OP = '=';
    private static final char ZERO_OR_ONE = '?';
    public UnicodeSet compoundFilter;
    private RuleBasedTransliterator.Data curData;
    public List<RuleBasedTransliterator.Data> dataVector;
    private int direction;
    private int dotStandIn = -1;
    public List<String> idBlockVector;
    private ParseData parseData;
    private List<StringMatcher> segmentObjects;
    private StringBuffer segmentStandins;
    private String undefinedVariableName;
    private char variableLimit;
    private Map<String, char[]> variableNames;
    private char variableNext;
    private List<Object> variablesVector;
    private static UnicodeSet ILLEGAL_TOP = new UnicodeSet("[\\)]");
    private static UnicodeSet ILLEGAL_SEG = new UnicodeSet("[\\{\\}\\|\\@]");
    private static UnicodeSet ILLEGAL_FUNC = new UnicodeSet("[\\^\\(\\.\\*\\+\\?\\{\\}\\|\\@]");

    private class ParseData implements SymbolTable {
        private ParseData() {
        }

        public boolean isMatcher(int i) {
            int i2 = i - TransliteratorParser.this.curData.variablesBase;
            if (i2 < 0 || i2 >= TransliteratorParser.this.variablesVector.size()) {
                return true;
            }
            return TransliteratorParser.this.variablesVector.get(i2) instanceof UnicodeMatcher;
        }

        public boolean isReplacer(int i) {
            int i2 = i - TransliteratorParser.this.curData.variablesBase;
            if (i2 < 0 || i2 >= TransliteratorParser.this.variablesVector.size()) {
                return true;
            }
            return TransliteratorParser.this.variablesVector.get(i2) instanceof UnicodeReplacer;
        }

        @Override // com.ibm.icu.text.SymbolTable
        public char[] lookup(String str) {
            return (char[]) TransliteratorParser.this.variableNames.get(str);
        }

        @Override // com.ibm.icu.text.SymbolTable
        public UnicodeMatcher lookupMatcher(int i) {
            int i2 = i - TransliteratorParser.this.curData.variablesBase;
            if (i2 < 0 || i2 >= TransliteratorParser.this.variablesVector.size()) {
                return null;
            }
            return (UnicodeMatcher) TransliteratorParser.this.variablesVector.get(i2);
        }

        @Override // com.ibm.icu.text.SymbolTable
        public String parseReference(String str, ParsePosition parsePosition, int i) {
            int index = parsePosition.getIndex();
            int i2 = index;
            while (i2 < i) {
                char cCharAt = str.charAt(i2);
                if ((i2 == index && !UCharacter.isUnicodeIdentifierStart(cCharAt)) || !UCharacter.isUnicodeIdentifierPart(cCharAt)) {
                    break;
                }
                i2++;
            }
            if (i2 == index) {
                return null;
            }
            parsePosition.setIndex(i2);
            return str.substring(index, i2);
        }
    }

    private static class RuleArray extends RuleBody {
        String[] array;
        int i;

        public RuleArray(String[] strArr) {
            super();
            this.array = strArr;
            this.i = 0;
        }

        @Override // com.ibm.icu.text.TransliteratorParser.RuleBody
        public String handleNextLine() {
            int i = this.i;
            String[] strArr = this.array;
            if (i >= strArr.length) {
                return null;
            }
            this.i = i + 1;
            return strArr[i];
        }

        @Override // com.ibm.icu.text.TransliteratorParser.RuleBody
        public void reset() {
            this.i = 0;
        }
    }

    private static abstract class RuleBody {
        private RuleBody() {
        }

        abstract String handleNextLine();

        String nextLine() {
            String strHandleNextLine;
            String strHandleNextLine2 = handleNextLine();
            if (strHandleNextLine2 == null || strHandleNextLine2.length() <= 0 || strHandleNextLine2.charAt(strHandleNextLine2.length() - 1) != '\\') {
                return strHandleNextLine2;
            }
            StringBuilder sb = new StringBuilder(strHandleNextLine2);
            do {
                sb.deleteCharAt(sb.length() - 1);
                strHandleNextLine = handleNextLine();
                if (strHandleNextLine != null) {
                    sb.append(strHandleNextLine);
                    if (strHandleNextLine.length() <= 0) {
                        break;
                    }
                } else {
                    break;
                }
            } while (strHandleNextLine.charAt(strHandleNextLine.length() - 1) == '\\');
            return sb.toString();
        }

        abstract void reset();
    }

    private static class RuleHalf {
        public boolean anchorEnd;
        public boolean anchorStart;
        public int ante;
        public int cursor;
        public int cursorOffset;
        private int cursorOffsetPos;
        private int nextSegmentNumber;
        public int post;
        public String text;

        private RuleHalf() {
            this.cursor = -1;
            this.ante = -1;
            this.post = -1;
            this.cursorOffset = 0;
            this.cursorOffsetPos = 0;
            this.anchorStart = false;
            this.anchorEnd = false;
            this.nextSegmentNumber = 1;
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
        /* JADX WARN: Code duplicated, block: B:131:0x0272  */
        /* JADX WARN: Code duplicated, block: B:132:0x0277  */
        /* JADX WARN: Code duplicated, block: B:134:0x027d  */
        /* JADX WARN: Code duplicated, block: B:135:0x0282  */
        /* JADX WARN: Code duplicated, block: B:139:0x02a6  */
        /* JADX WARN: Code duplicated, block: B:141:0x02aa  */
        /* JADX WARN: Code duplicated, block: B:142:0x02b0  */
        /* JADX WARN: Code duplicated, block: B:143:0x02b5  */
        /* JADX WARN: Code duplicated, block: B:156:0x0328  */
        /* JADX WARN: Code duplicated, block: B:169:0x0371  */
        /* JADX WARN: Code duplicated, block: B:172:0x037c  */
        /* JADX WARN: Code duplicated, block: B:98:0x0191  */
        private int parseSection(String str, int i, int i2, TransliteratorParser transliteratorParser, StringBuffer stringBuffer, UnicodeSet unicodeSet, boolean z) throws IllegalIcuArgumentException {
            ParsePosition parsePosition;
            int length;
            int i3;
            ParsePosition parsePosition2;
            int i4;
            int i5;
            TransliteratorIDParser.SingleID filterID;
            Transliterator singleID;
            int i6;
            int i7;
            int i8;
            int i9;
            int i10 = 1;
            int[] iArr = new int[1];
            int length2 = stringBuffer.length();
            ParsePosition parsePosition3 = null;
            int i11 = -1;
            int length3 = -1;
            int length4 = -1;
            int length5 = -1;
            int index = i;
            while (index < i2) {
                int i12 = index + 1;
                int i13 = i10;
                char cCharAt = str.charAt(index);
                if (PatternProps.isWhiteSpace(cCharAt)) {
                    index = i12;
                    i10 = i13;
                } else {
                    if (TransliteratorParser.HALF_ENDERS.indexOf(cCharAt) >= 0) {
                        if (!z) {
                            return i12;
                        }
                        TransliteratorParser.syntaxError("Unclosed segment", str, i);
                        return i12;
                    }
                    if (this.anchorEnd) {
                        TransliteratorParser.syntaxError("Malformed variable reference", str, i);
                    }
                    int i14 = i11;
                    if (UnicodeSet.resemblesPattern(str, index)) {
                        if (parsePosition3 == null) {
                            parsePosition3 = new ParsePosition(0);
                        }
                        parsePosition3.setIndex(index);
                        stringBuffer.append(transliteratorParser.parseSet(str, parsePosition3));
                        index = parsePosition3.getIndex();
                    } else if (cCharAt == '\\') {
                        if (i12 == i2) {
                            TransliteratorParser.syntaxError("Trailing backslash", str, i);
                        }
                        int iUnescapeAndLengthAt = Utility.unescapeAndLengthAt(str, i12);
                        if (iUnescapeAndLengthAt < 0) {
                            TransliteratorParser.syntaxError("Malformed escape", str, i);
                        }
                        int iCpFromCodePointAndLength = Utility.cpFromCodePointAndLength(iUnescapeAndLengthAt);
                        index = Utility.lengthFromCodePointAndLength(iUnescapeAndLengthAt) + i12;
                        transliteratorParser.checkVariableRange(iCpFromCodePointAndLength, str, i);
                        UTF16.append(stringBuffer, iCpFromCodePointAndLength);
                    } else if (cCharAt == '\'') {
                        int iIndexOf = str.indexOf(39, i12);
                        if (iIndexOf == i12) {
                            stringBuffer.append(cCharAt);
                            index += 2;
                        } else {
                            length3 = stringBuffer.length();
                            while (true) {
                                if (iIndexOf < 0) {
                                    TransliteratorParser.syntaxError("Unterminated quote", str, i);
                                }
                                stringBuffer.append(str.substring(i12, iIndexOf));
                                i12 = iIndexOf + 1;
                                if (i12 < i2 && str.charAt(i12) == '\'') {
                                    iIndexOf = str.indexOf(39, iIndexOf + 2);
                                }
                            }
                            length4 = stringBuffer.length();
                            for (int i15 = length3; i15 < length4; i15++) {
                                transliteratorParser.checkVariableRange(stringBuffer.charAt(i15), str, i);
                            }
                            index = i12;
                        }
                    } else {
                        transliteratorParser.checkVariableRange(cCharAt, str, i);
                        if (unicodeSet.contains(cCharAt)) {
                            TransliteratorParser.syntaxError("Illegal character '" + cCharAt + TransliteratorParser.QUOTE, str, i);
                        }
                        if (cCharAt == '$') {
                            parsePosition = parsePosition3;
                            length = i14;
                            i3 = i12;
                            length2 = length2;
                            if (i3 == i2) {
                                i5 = 1;
                                this.anchorEnd = true;
                                i10 = i5;
                                index = i3;
                                i11 = length;
                                parsePosition3 = parsePosition;
                            } else {
                                int iDigit = UCharacter.digit(str.charAt(i3), 10);
                                if (iDigit < 1 || iDigit > 9) {
                                    parsePosition2 = parsePosition == null ? new ParsePosition(0) : parsePosition;
                                    parsePosition2.setIndex(i3);
                                    String reference = transliteratorParser.parseData.parseReference(str, parsePosition2, i2);
                                    if (reference == null) {
                                        i10 = 1;
                                        this.anchorEnd = true;
                                        i11 = length;
                                        parsePosition3 = parsePosition2;
                                        index = i3;
                                    } else {
                                        i10 = 1;
                                        int index2 = parsePosition2.getIndex();
                                        length5 = stringBuffer.length();
                                        transliteratorParser.appendVariableDef(reference, stringBuffer);
                                        length = stringBuffer.length();
                                        i4 = index2;
                                    }
                                } else {
                                    iArr[0] = i3;
                                    int number = Utility.parseNumber(str, iArr, 10);
                                    if (number < 0) {
                                        TransliteratorParser.syntaxError("Undefined segment reference", str, i);
                                    }
                                    i4 = iArr[0];
                                    stringBuffer.append(transliteratorParser.getSegmentStandin(number));
                                    parsePosition2 = parsePosition;
                                    i10 = 1;
                                }
                                int i16 = length;
                                parsePosition3 = parsePosition2;
                                index = i4;
                                i11 = i16;
                            }
                        } else if (cCharAt == '&') {
                            ParsePosition parsePosition4 = parsePosition3;
                            length2 = length2;
                            iArr[0] = i12;
                            filterID = TransliteratorIDParser.parseFilterID(str, iArr);
                            if (filterID != null || !Utility.parseChar(str, iArr, TransliteratorParser.SEGMENT_OPEN)) {
                                TransliteratorParser.syntaxError("Invalid function", str, i);
                            }
                            singleID = filterID.getInstance();
                            if (singleID == null) {
                                TransliteratorParser.syntaxError("Invalid function ID", str, i);
                            }
                            int length6 = stringBuffer.length();
                            int section = parseSection(str, iArr[0], i2, transliteratorParser, stringBuffer, TransliteratorParser.ILLEGAL_FUNC, true);
                            FunctionReplacer functionReplacer = new FunctionReplacer(singleID, new StringReplacer(stringBuffer.substring(length6), transliteratorParser.curData));
                            stringBuffer.setLength(length6);
                            stringBuffer.append(transliteratorParser.generateStandInFor(functionReplacer));
                            i11 = i14;
                            index = section;
                            parsePosition3 = parsePosition4;
                            i10 = 1;
                        } else {
                            if (cCharAt == '.') {
                                parsePosition = parsePosition3;
                                length = i14;
                                i3 = i12;
                                length2 = length2;
                                stringBuffer.append(transliteratorParser.getDotStandIn());
                            } else if (cCharAt == '^') {
                                parsePosition = parsePosition3;
                                length = i14;
                                i3 = i12;
                                length2 = length2;
                                if (stringBuffer.length() != 0 || this.anchorStart) {
                                    TransliteratorParser.syntaxError("Misplaced anchor start", str, i);
                                } else {
                                    i5 = 1;
                                    this.anchorStart = true;
                                }
                                i10 = i5;
                                index = i3;
                                i11 = length;
                                parsePosition3 = parsePosition;
                            } else if (cCharAt == 8710) {
                                ParsePosition parsePosition5 = parsePosition3;
                                length2 = length2;
                                iArr[0] = i12;
                                filterID = TransliteratorIDParser.parseFilterID(str, iArr);
                                if (filterID != null) {
                                    TransliteratorParser.syntaxError("Invalid function", str, i);
                                } else {
                                    TransliteratorParser.syntaxError("Invalid function", str, i);
                                }
                                singleID = filterID.getInstance();
                                if (singleID == null) {
                                    TransliteratorParser.syntaxError("Invalid function ID", str, i);
                                }
                                int length7 = stringBuffer.length();
                                int section2 = parseSection(str, iArr[0], i2, transliteratorParser, stringBuffer, TransliteratorParser.ILLEGAL_FUNC, true);
                                FunctionReplacer functionReplacer2 = new FunctionReplacer(singleID, new StringReplacer(stringBuffer.substring(length7), transliteratorParser.curData));
                                stringBuffer.setLength(length7);
                                stringBuffer.append(transliteratorParser.generateStandInFor(functionReplacer2));
                                i11 = i14;
                                index = section2;
                                parsePosition3 = parsePosition5;
                                i10 = 1;
                            } else if (cCharAt == '?') {
                                parsePosition = parsePosition3;
                                length = i14;
                                i3 = i12;
                                if (z || stringBuffer.length() != length2) {
                                    if (stringBuffer.length() == length4) {
                                        i7 = length3;
                                        i6 = length4;
                                    } else if (stringBuffer.length() == length) {
                                        i6 = length;
                                        i7 = length5;
                                    } else {
                                        int length8 = stringBuffer.length();
                                        i6 = length8;
                                        i7 = length8 - 1;
                                    }
                                    try {
                                        StringMatcher stringMatcher = new StringMatcher(stringBuffer.toString(), i7, i6, 0, transliteratorParser.curData);
                                        int i17 = i7;
                                        if (cCharAt != '+') {
                                            i8 = Integer.MAX_VALUE;
                                            i9 = 1;
                                        } else if (cCharAt != '?') {
                                            i8 = Integer.MAX_VALUE;
                                            i9 = 0;
                                        } else {
                                            i9 = 0;
                                            i8 = 1;
                                        }
                                        Quantifier quantifier = new Quantifier(stringMatcher, i9, i8);
                                        stringBuffer.setLength(i17);
                                        stringBuffer.append(transliteratorParser.generateStandInFor(quantifier));
                                    } catch (RuntimeException e) {
                                        throw new IllegalIcuArgumentException("Failure in rule: " + (i3 < 50 ? str.substring(0, i3) : "..." + str.substring(index - 49, i3)) + "$$$" + (i2 - i3 <= 50 ? str.substring(i3, i2) : str.substring(i3, index + 51) + "...")).initCause(e);
                                    }
                                } else {
                                    TransliteratorParser.syntaxError("Misplaced quantifier", str, i);
                                    length2 = length2;
                                }
                            } else {
                                if (cCharAt != '@') {
                                    switch (cCharAt) {
                                        case '(':
                                            int length9 = stringBuffer.length();
                                            int i18 = this.nextSegmentNumber;
                                            this.nextSegmentNumber = i18 + 1;
                                            int section3 = parseSection(str, i12, i2, transliteratorParser, stringBuffer, TransliteratorParser.ILLEGAL_SEG, true);
                                            transliteratorParser.setSegmentObject(i18, new StringMatcher(stringBuffer.substring(length9), i18, transliteratorParser.curData));
                                            stringBuffer.setLength(length9);
                                            stringBuffer.append(transliteratorParser.getSegmentStandin(i18));
                                            i11 = i14;
                                            i10 = i13;
                                            index = section3;
                                            parsePosition3 = parsePosition3;
                                            length2 = length2;
                                            break;
                                        case ')':
                                            return i12;
                                        case '*':
                                        case '+':
                                            parsePosition = parsePosition3;
                                            length = i14;
                                            i3 = i12;
                                            if (z) {
                                            }
                                            if (stringBuffer.length() == length4) {
                                                i7 = length3;
                                                i6 = length4;
                                            } else if (stringBuffer.length() == length) {
                                                i6 = length;
                                                i7 = length5;
                                            } else {
                                                int length10 = stringBuffer.length();
                                                i6 = length10;
                                                i7 = length10 - 1;
                                            }
                                            StringMatcher stringMatcher2 = new StringMatcher(stringBuffer.toString(), i7, i6, 0, transliteratorParser.curData);
                                            int i19 = i7;
                                            if (cCharAt != '+') {
                                                i8 = Integer.MAX_VALUE;
                                                i9 = 1;
                                            } else if (cCharAt != '?') {
                                                i8 = Integer.MAX_VALUE;
                                                i9 = 0;
                                            } else {
                                                i9 = 0;
                                                i8 = 1;
                                            }
                                            Quantifier quantifier2 = new Quantifier(stringMatcher2, i9, i8);
                                            stringBuffer.setLength(i19);
                                            stringBuffer.append(transliteratorParser.generateStandInFor(quantifier2));
                                            break;
                                        default:
                                            switch (cCharAt) {
                                                case '{':
                                                    if (this.ante >= 0) {
                                                        TransliteratorParser.syntaxError("Multiple ante contexts", str, i);
                                                    }
                                                    this.ante = stringBuffer.length();
                                                    break;
                                                case '|':
                                                    if (this.cursor >= 0) {
                                                        TransliteratorParser.syntaxError("Multiple cursors", str, i);
                                                    }
                                                    this.cursor = stringBuffer.length();
                                                    break;
                                                case '}':
                                                    if (this.post >= 0) {
                                                        TransliteratorParser.syntaxError("Multiple post contexts", str, i);
                                                    }
                                                    this.post = stringBuffer.length();
                                                    break;
                                                default:
                                                    if (cCharAt >= '!' && cCharAt <= '~' && ((cCharAt < '0' || cCharAt > '9') && ((cCharAt < 'A' || cCharAt > 'Z') && (cCharAt < 'a' || cCharAt > 'z')))) {
                                                        TransliteratorParser.syntaxError("Unquoted " + cCharAt, str, i);
                                                    }
                                                    stringBuffer.append(cCharAt);
                                                    break;
                                            }
                                            parsePosition = parsePosition3;
                                            i5 = i13;
                                            length = i14;
                                            i3 = i12;
                                            break;
                                    }
                                } else {
                                    parsePosition = parsePosition3;
                                    length = i14;
                                    i3 = i12;
                                    int i20 = this.cursorOffset;
                                    if (i20 < 0) {
                                        if (stringBuffer.length() > 0) {
                                            TransliteratorParser.syntaxError("Misplaced " + cCharAt, str, i);
                                        }
                                        this.cursorOffset--;
                                    } else if (i20 > 0) {
                                        if (stringBuffer.length() != this.cursorOffsetPos || this.cursor >= 0) {
                                            TransliteratorParser.syntaxError("Misplaced " + cCharAt, str, i);
                                        }
                                        this.cursorOffset++;
                                    } else if (this.cursor == 0 && stringBuffer.length() == 0) {
                                        this.cursorOffset = -1;
                                    } else if (this.cursor < 0) {
                                        this.cursorOffsetPos = stringBuffer.length();
                                        i5 = i13;
                                        this.cursorOffset = i5;
                                    } else {
                                        TransliteratorParser.syntaxError("Misplaced " + cCharAt, str, i);
                                        length2 = length2;
                                    }
                                    length2 = length2;
                                    i5 = i13;
                                    i10 = i5;
                                    index = i3;
                                    i11 = length;
                                    parsePosition3 = parsePosition;
                                }
                                length2 = length2;
                                i10 = i5;
                                index = i3;
                                i11 = length;
                                parsePosition3 = parsePosition;
                            }
                            i5 = 1;
                            i10 = i5;
                            index = i3;
                            i11 = length;
                            parsePosition3 = parsePosition;
                        }
                        length2 = length2;
                    }
                    i10 = i13;
                    i11 = i14;
                }
            }
            return index;
        }

        public boolean isValidInput(TransliteratorParser transliteratorParser) {
            int charCount = 0;
            while (charCount < this.text.length()) {
                int iCharAt = UTF16.charAt(this.text, charCount);
                charCount += UTF16.getCharCount(iCharAt);
                if (!transliteratorParser.parseData.isMatcher(iCharAt)) {
                    return false;
                }
            }
            return true;
        }

        public boolean isValidOutput(TransliteratorParser transliteratorParser) {
            int charCount = 0;
            while (charCount < this.text.length()) {
                int iCharAt = UTF16.charAt(this.text, charCount);
                charCount += UTF16.getCharCount(iCharAt);
                if (!transliteratorParser.parseData.isReplacer(iCharAt)) {
                    return false;
                }
            }
            return true;
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
        public int parse(String str, int i, int i2, TransliteratorParser transliteratorParser) throws IllegalIcuArgumentException {
            StringBuffer stringBuffer = new StringBuffer();
            int section = parseSection(str, i, i2, transliteratorParser, stringBuffer, TransliteratorParser.ILLEGAL_TOP, false);
            this.text = stringBuffer.toString();
            if (this.cursorOffset > 0 && this.cursor != this.cursorOffsetPos) {
                TransliteratorParser.syntaxError("Misplaced |", str, i);
            }
            return section;
        }

        void removeContext() {
            String str = this.text;
            int i = this.ante;
            if (i < 0) {
                i = 0;
            }
            int length = this.post;
            if (length < 0) {
                length = str.length();
            }
            this.text = str.substring(i, length);
            this.post = -1;
            this.ante = -1;
            this.anchorEnd = false;
            this.anchorStart = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
    public void appendVariableDef(String str, StringBuffer stringBuffer) throws IllegalIcuArgumentException {
        char[] cArr = this.variableNames.get(str);
        if (cArr != null) {
            stringBuffer.append(cArr);
            return;
        }
        if (this.undefinedVariableName != null) {
            throw new IllegalIcuArgumentException("Undefined variable $" + str);
        }
        this.undefinedVariableName = str;
        char c = this.variableNext;
        char c2 = this.variableLimit;
        if (c >= c2) {
            throw new RuntimeException("Private use variables exhausted");
        }
        char c3 = (char) (c2 - 1);
        this.variableLimit = c3;
        stringBuffer.append(c3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
    public void checkVariableRange(int i, String str, int i2) throws IllegalIcuArgumentException {
        if (i < this.curData.variablesBase || i >= this.variableLimit) {
            return;
        }
        syntaxError("Variable range character in rule", str, i2);
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
    private int parsePragma(String str, int i, int i2) throws IllegalIcuArgumentException {
        int[] iArr = new int[2];
        int i3 = i + 4;
        int pattern = Utility.parsePattern(str, i3, i2, "~variable range # #~;", iArr);
        if (pattern >= 0) {
            setVariableRange(iArr[0], iArr[1]);
            return pattern;
        }
        int pattern2 = Utility.parsePattern(str, i3, i2, "~maximum backup #~;", iArr);
        if (pattern2 >= 0) {
            pragmaMaximumBackup(iArr[0]);
            return pattern2;
        }
        int pattern3 = Utility.parsePattern(str, i3, i2, "~nfd rules~;", (int[]) null);
        if (pattern3 >= 0) {
            pragmaNormalizeRules(Normalizer.NFD);
            return pattern3;
        }
        int pattern4 = Utility.parsePattern(str, i3, i2, "~nfc rules~;", (int[]) null);
        if (pattern4 < 0) {
            return -1;
        }
        pragmaNormalizeRules(Normalizer.NFC);
        return pattern4;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
    /* JADX WARN: Code duplicated, block: B:113:0x019c  */
    /* JADX WARN: Code duplicated, block: B:116:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:121:0x011d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:124:0x0134 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:17:0x0064  */
    /* JADX WARN: Code duplicated, block: B:19:0x0068  */
    /* JADX WARN: Code duplicated, block: B:21:0x006c  */
    /* JADX WARN: Code duplicated, block: B:22:0x006e  */
    /* JADX WARN: Code duplicated, block: B:23:0x0070  */
    /* JADX WARN: Code duplicated, block: B:26:0x0077  */
    /* JADX WARN: Code duplicated, block: B:29:0x0082  */
    /* JADX WARN: Code duplicated, block: B:32:0x008d  */
    /* JADX WARN: Code duplicated, block: B:34:0x0091  */
    /* JADX WARN: Code duplicated, block: B:39:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:48:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:51:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:53:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:56:0x0102  */
    /* JADX WARN: Code duplicated, block: B:60:0x0112  */
    /* JADX WARN: Code duplicated, block: B:62:0x011a  */
    /* JADX WARN: Code duplicated, block: B:67:0x0129  */
    /* JADX WARN: Code duplicated, block: B:69:0x0131  */
    /* JADX WARN: Code duplicated, block: B:72:0x0139  */
    /* JADX WARN: Code duplicated, block: B:74:0x013d  */
    /* JADX WARN: Code duplicated, block: B:75:0x013f  */
    /* JADX WARN: Code duplicated, block: B:77:0x0142  */
    /* JADX WARN: Code duplicated, block: B:78:0x0144  */
    /* JADX WARN: Code duplicated, block: B:80:0x0147 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:84:0x014d  */
    /* JADX WARN: Code duplicated, block: B:86:0x0154  */
    /* JADX WARN: Code duplicated, block: B:89:0x0160  */
    /* JADX WARN: Code duplicated, block: B:92:0x0166  */
    /* JADX WARN: Instruction removed from duplicated block: B:53:0x00e1, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    private int parseRule(String str, int i, int i2) throws IllegalIcuArgumentException {
        char cCharAt;
        int i3;
        char c;
        int i4;
        int i5;
        int i6;
        Object[] objArr;
        Object[] objArr2;
        int i7;
        this.segmentStandins = new StringBuffer();
        this.segmentObjects = new ArrayList();
        UnicodeMatcher[] unicodeMatcherArr = null;
        RuleHalf ruleHalf = new RuleHalf();
        RuleHalf ruleHalf2 = new RuleHalf();
        this.undefinedVariableName = null;
        int i8 = ruleHalf.parse(str, i, i2, this);
        if (i8 != i2) {
            i8--;
            cCharAt = str.charAt(i8);
            if (OPERATORS.indexOf(cCharAt) < 0) {
            }
            i3 = i8 + 1;
            c = '<';
            if (cCharAt == '<' && i3 < i2 && str.charAt(i3) == '>') {
                i3 = i8 + 2;
                cCharAt = '~';
            }
            if (cCharAt != 8592) {
                if (cCharAt != 8594) {
                    c = '>';
                } else if (cCharAt != 8596) {
                    c = cCharAt;
                } else {
                    c = '~';
                }
            }
            i4 = ruleHalf2.parse(str, i3, i2, this);
            if (i4 < i2) {
                i7 = i4 - 1;
                if (str.charAt(i7) != ';') {
                    syntaxError("Unquoted operator", str, i);
                    i4 = i7;
                }
            }
            if (c == '=') {
                if (this.undefinedVariableName == null) {
                    syntaxError("Missing '$' or duplicate definition", str, i);
                }
                if (ruleHalf.text.length() == 1 || ruleHalf.text.charAt(0) != this.variableLimit) {
                    syntaxError("Malformed LHS", str, i);
                }
                if (ruleHalf.anchorStart || ruleHalf.anchorEnd || ruleHalf2.anchorStart || ruleHalf2.anchorEnd) {
                    syntaxError("Malformed variable def", str, i);
                }
                int length = ruleHalf2.text.length();
                char[] cArr = new char[length];
                ruleHalf2.text.getChars(0, length, cArr, 0);
                this.variableNames.put(this.undefinedVariableName, cArr);
                this.variableLimit = (char) (this.variableLimit + 1);
                return i4;
            }
            if (this.undefinedVariableName != null) {
                syntaxError("Undefined variable $" + this.undefinedVariableName, str, i);
            }
            if (this.segmentStandins.length() > this.segmentObjects.size()) {
                syntaxError("Undefined segment reference", str, i);
            }
            for (i5 = 0; i5 < this.segmentStandins.length(); i5++) {
                if (this.segmentStandins.charAt(i5) == 0) {
                    syntaxError("Internal error", str, i);
                }
            }
            for (i6 = 0; i6 < this.segmentObjects.size(); i6++) {
                if (this.segmentObjects.get(i6) == null) {
                    syntaxError("Internal error", str, i);
                }
            }
            if (c != '~') {
                if (this.direction == 0) {
                    objArr = true;
                } else {
                    objArr = false;
                }
                if (c == '>') {
                    objArr2 = true;
                } else {
                    objArr2 = false;
                }
                if (objArr != objArr2) {
                    return i4;
                }
            }
            if (this.direction != 1) {
                ruleHalf2 = ruleHalf;
                ruleHalf = ruleHalf2;
            }
            if (c == '~') {
                ruleHalf.removeContext();
                ruleHalf2.cursor = -1;
                ruleHalf2.cursorOffset = 0;
            }
            if (ruleHalf2.ante < 0) {
                ruleHalf2.ante = 0;
            }
            if (ruleHalf2.post < 0) {
                ruleHalf2.post = ruleHalf2.text.length();
            }
            if (ruleHalf.ante < 0 || ruleHalf.post >= 0 || ruleHalf2.cursor >= 0 || ((ruleHalf.cursorOffset != 0 && ruleHalf.cursor < 0) || ruleHalf.anchorStart || ruleHalf.anchorEnd || !ruleHalf2.isValidInput(this) || !ruleHalf.isValidOutput(this) || ruleHalf2.ante > ruleHalf2.post)) {
                syntaxError("Malformed rule", str, i);
            }
            if (this.segmentObjects.size() > 0) {
                unicodeMatcherArr = new UnicodeMatcher[this.segmentObjects.size()];
                this.segmentObjects.toArray(unicodeMatcherArr);
            }
            this.curData.ruleSet.addRule(new TransliterationRule(ruleHalf2.text, ruleHalf2.ante, ruleHalf2.post, ruleHalf.text, ruleHalf.cursor, ruleHalf.cursorOffset, unicodeMatcherArr, ruleHalf2.anchorStart, ruleHalf2.anchorEnd, this.curData));
            return i4;
        }
        cCharAt = 0;
        syntaxError("No operator pos=" + i8, str, i);
        i3 = i8 + 1;
        c = '<';
        if (cCharAt == '<') {
            i3 = i8 + 2;
            cCharAt = '~';
        }
        if (cCharAt != 8592) {
            if (cCharAt != 8594) {
                c = '>';
            } else if (cCharAt != 8596) {
                c = cCharAt;
            } else {
                c = '~';
            }
        }
        i4 = ruleHalf2.parse(str, i3, i2, this);
        if (i4 < i2) {
            i7 = i4 - 1;
            if (str.charAt(i7) != ';') {
                syntaxError("Unquoted operator", str, i);
                i4 = i7;
            }
        }
        if (c == '=') {
            if (this.undefinedVariableName == null) {
                syntaxError("Missing '$' or duplicate definition", str, i);
            }
            if (ruleHalf.text.length() == 1) {
                syntaxError("Malformed LHS", str, i);
            } else {
                syntaxError("Malformed LHS", str, i);
            }
            if (ruleHalf.anchorStart) {
                syntaxError("Malformed variable def", str, i);
            } else {
                syntaxError("Malformed variable def", str, i);
            }
            int length2 = ruleHalf2.text.length();
            char[] cArr2 = new char[length2];
            ruleHalf2.text.getChars(0, length2, cArr2, 0);
            this.variableNames.put(this.undefinedVariableName, cArr2);
            this.variableLimit = (char) (this.variableLimit + 1);
            return i4;
        }
        if (this.undefinedVariableName != null) {
            syntaxError("Undefined variable $" + this.undefinedVariableName, str, i);
        }
        if (this.segmentStandins.length() > this.segmentObjects.size()) {
            syntaxError("Undefined segment reference", str, i);
        }
        while (i5 < this.segmentStandins.length()) {
            if (this.segmentStandins.charAt(i5) == 0) {
                syntaxError("Internal error", str, i);
            }
        }
        while (i6 < this.segmentObjects.size()) {
            if (this.segmentObjects.get(i6) == null) {
                syntaxError("Internal error", str, i);
            }
        }
        if (c != '~') {
            if (this.direction == 0) {
                objArr = true;
            } else {
                objArr = false;
            }
            if (c == '>') {
                objArr2 = true;
            } else {
                objArr2 = false;
            }
            if (objArr != objArr2) {
                return i4;
            }
        }
        if (this.direction != 1) {
            ruleHalf2 = ruleHalf;
            ruleHalf = ruleHalf2;
        }
        if (c == '~') {
            ruleHalf.removeContext();
            ruleHalf2.cursor = -1;
            ruleHalf2.cursorOffset = 0;
        }
        if (ruleHalf2.ante < 0) {
            ruleHalf2.ante = 0;
        }
        if (ruleHalf2.post < 0) {
            ruleHalf2.post = ruleHalf2.text.length();
        }
        if (ruleHalf.ante < 0) {
            syntaxError("Malformed rule", str, i);
        } else {
            syntaxError("Malformed rule", str, i);
        }
        if (this.segmentObjects.size() > 0) {
            unicodeMatcherArr = new UnicodeMatcher[this.segmentObjects.size()];
            this.segmentObjects.toArray(unicodeMatcherArr);
        }
        this.curData.ruleSet.addRule(new TransliterationRule(ruleHalf2.text, ruleHalf2.ante, ruleHalf2.post, ruleHalf.text, ruleHalf.cursor, ruleHalf.cursorOffset, unicodeMatcherArr, ruleHalf2.anchorStart, ruleHalf2.anchorEnd, this.curData));
        return i4;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final char parseSet(String str, ParsePosition parsePosition) {
        UnicodeSet unicodeSet = new UnicodeSet(str, parsePosition, this.parseData);
        if (this.variableNext >= this.variableLimit) {
            throw new RuntimeException("Private use variables exhausted");
        }
        unicodeSet.compact();
        return generateStandInFor(unicodeSet);
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
    private void pragmaMaximumBackup(int i) throws IllegalIcuArgumentException {
        throw new IllegalIcuArgumentException("use maximum backup pragma not implemented yet");
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
    private void pragmaNormalizeRules(Normalizer.Mode mode) throws IllegalIcuArgumentException {
        throw new IllegalIcuArgumentException("use normalize rules pragma not implemented yet");
    }

    static boolean resemblesPragma(String str, int i, int i2) {
        return Utility.parsePattern(str, i, i2, "use ", (int[]) null) >= 0;
    }

    static final int ruleEnd(String str, int i, int i2) {
        int iQuotedIndexOf = Utility.quotedIndexOf(str, i, i2, ";");
        return iQuotedIndexOf < 0 ? i2 : iQuotedIndexOf;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
    private void setVariableRange(int i, int i2) throws IllegalIcuArgumentException {
        if (i > i2 || i < 0 || i2 > 65535) {
            throw new IllegalIcuArgumentException("Invalid variable range " + i + ", " + i2);
        }
        char c = (char) i;
        this.curData.variablesBase = c;
        if (this.dataVector.size() == 0) {
            this.variableNext = c;
            this.variableLimit = (char) (i2 + 1);
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
    static final void syntaxError(String str, String str2, int i) throws IllegalIcuArgumentException {
        throw new IllegalIcuArgumentException(str + " in \"" + Utility.escape(str2.substring(i, ruleEnd(str2, i, str2.length()))) + Typography.quote);
    }

    char generateStandInFor(Object obj) {
        for (int i = 0; i < this.variablesVector.size(); i++) {
            if (this.variablesVector.get(i) == obj) {
                return (char) (this.curData.variablesBase + i);
            }
        }
        if (this.variableNext >= this.variableLimit) {
            throw new RuntimeException("Variable range exhausted");
        }
        this.variablesVector.add(obj);
        char c = this.variableNext;
        this.variableNext = (char) (c + 1);
        return c;
    }

    char getDotStandIn() {
        if (this.dotStandIn == -1) {
            this.dotStandIn = generateStandInFor(new UnicodeSet(DOT_SET));
        }
        return (char) this.dotStandIn;
    }

    public char getSegmentStandin(int i) {
        if (this.segmentStandins.length() < i) {
            this.segmentStandins.setLength(i);
        }
        int i2 = i - 1;
        char cCharAt = this.segmentStandins.charAt(i2);
        if (cCharAt != 0) {
            return cCharAt;
        }
        char c = this.variableNext;
        if (c >= this.variableLimit) {
            throw new RuntimeException("Variable range exhausted");
        }
        this.variableNext = (char) (c + 1);
        this.variablesVector.add(null);
        this.segmentStandins.setCharAt(i2, c);
        return c;
    }

    public void parse(String str, int i) {
        parseRules(new RuleArray(new String[]{str}), i);
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.impl.IllegalIcuArgumentException */
    /* JADX WARN: Code duplicated, block: B:102:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:103:0x01bd  */
    /* JADX WARN: Code duplicated, block: B:107:0x01cb A[LOOP:2: B:105:0x01c3->B:107:0x01cb, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:111:0x01fb A[Catch: IllegalArgumentException -> 0x0245, TryCatch #0 {IllegalArgumentException -> 0x0245, blocks: (B:109:0x01f7, B:111:0x01fb, B:117:0x0207, B:118:0x020e, B:120:0x0210, B:122:0x0218, B:123:0x0228, B:125:0x0231, B:127:0x023f), top: B:147:0x01f7 }] */
    /* JADX WARN: Code duplicated, block: B:122:0x0218 A[Catch: IllegalArgumentException -> 0x0245, LOOP:3: B:120:0x0210->B:122:0x0218, LOOP_END, TryCatch #0 {IllegalArgumentException -> 0x0245, blocks: (B:109:0x01f7, B:111:0x01fb, B:117:0x0207, B:118:0x020e, B:120:0x0210, B:122:0x0218, B:123:0x0228, B:125:0x0231, B:127:0x023f), top: B:147:0x01f7 }] */
    /* JADX WARN: Code duplicated, block: B:125:0x0231 A[Catch: IllegalArgumentException -> 0x0245, TryCatch #0 {IllegalArgumentException -> 0x0245, blocks: (B:109:0x01f7, B:111:0x01fb, B:117:0x0207, B:118:0x020e, B:120:0x0210, B:122:0x0218, B:123:0x0228, B:125:0x0231, B:127:0x023f), top: B:147:0x01f7 }] */
    /* JADX WARN: Code duplicated, block: B:133:0x0252  */
    /* JADX WARN: Code duplicated, block: B:135:0x025c  */
    /* JADX WARN: Code duplicated, block: B:138:0x026a A[LOOP:5: B:136:0x0264->B:138:0x026a, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:142:0x0284 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:143:0x0285  */
    /* JADX WARN: Code duplicated, block: B:155:0x017e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:0x012b  */
    /* JADX WARN: Code duplicated, block: B:71:0x012d A[Catch: IllegalArgumentException -> 0x0129, TryCatch #3 {IllegalArgumentException -> 0x0129, blocks: (B:21:0x0084, B:25:0x0092, B:28:0x009a, B:29:0x00a1, B:31:0x00a7, B:33:0x00ab, B:35:0x00af, B:37:0x00ba, B:36:0x00b5, B:39:0x00bd, B:41:0x00c7, B:43:0x00cd, B:45:0x00d1, B:65:0x0123, B:46:0x00da, B:47:0x00ef, B:49:0x00fb, B:51:0x0101, B:55:0x0108, B:60:0x0111, B:62:0x0115, B:63:0x011a, B:64:0x011e, B:71:0x012d, B:73:0x0131, B:75:0x0144, B:74:0x013b, B:80:0x0160, B:82:0x0166, B:84:0x016c, B:85:0x0172), top: B:152:0x0084 }] */
    /* JADX WARN: Code duplicated, block: B:73:0x0131 A[Catch: IllegalArgumentException -> 0x0129, TryCatch #3 {IllegalArgumentException -> 0x0129, blocks: (B:21:0x0084, B:25:0x0092, B:28:0x009a, B:29:0x00a1, B:31:0x00a7, B:33:0x00ab, B:35:0x00af, B:37:0x00ba, B:36:0x00b5, B:39:0x00bd, B:41:0x00c7, B:43:0x00cd, B:45:0x00d1, B:65:0x0123, B:46:0x00da, B:47:0x00ef, B:49:0x00fb, B:51:0x0101, B:55:0x0108, B:60:0x0111, B:62:0x0115, B:63:0x011a, B:64:0x011e, B:71:0x012d, B:73:0x0131, B:75:0x0144, B:74:0x013b, B:80:0x0160, B:82:0x0166, B:84:0x016c, B:85:0x0172), top: B:152:0x0084 }] */
    /* JADX WARN: Code duplicated, block: B:74:0x013b A[Catch: IllegalArgumentException -> 0x0129, TryCatch #3 {IllegalArgumentException -> 0x0129, blocks: (B:21:0x0084, B:25:0x0092, B:28:0x009a, B:29:0x00a1, B:31:0x00a7, B:33:0x00ab, B:35:0x00af, B:37:0x00ba, B:36:0x00b5, B:39:0x00bd, B:41:0x00c7, B:43:0x00cd, B:45:0x00d1, B:65:0x0123, B:46:0x00da, B:47:0x00ef, B:49:0x00fb, B:51:0x0101, B:55:0x0108, B:60:0x0111, B:62:0x0115, B:63:0x011a, B:64:0x011e, B:71:0x012d, B:73:0x0131, B:75:0x0144, B:74:0x013b, B:80:0x0160, B:82:0x0166, B:84:0x016c, B:85:0x0172), top: B:152:0x0084 }] */
    /* JADX WARN: Code duplicated, block: B:82:0x0166 A[Catch: IllegalArgumentException -> 0x0129, TryCatch #3 {IllegalArgumentException -> 0x0129, blocks: (B:21:0x0084, B:25:0x0092, B:28:0x009a, B:29:0x00a1, B:31:0x00a7, B:33:0x00ab, B:35:0x00af, B:37:0x00ba, B:36:0x00b5, B:39:0x00bd, B:41:0x00c7, B:43:0x00cd, B:45:0x00d1, B:65:0x0123, B:46:0x00da, B:47:0x00ef, B:49:0x00fb, B:51:0x0101, B:55:0x0108, B:60:0x0111, B:62:0x0115, B:63:0x011a, B:64:0x011e, B:71:0x012d, B:73:0x0131, B:75:0x0144, B:74:0x013b, B:80:0x0160, B:82:0x0166, B:84:0x016c, B:85:0x0172), top: B:152:0x0084 }] */
    /* JADX WARN: Code duplicated, block: B:84:0x016c A[Catch: IllegalArgumentException -> 0x0129, TryCatch #3 {IllegalArgumentException -> 0x0129, blocks: (B:21:0x0084, B:25:0x0092, B:28:0x009a, B:29:0x00a1, B:31:0x00a7, B:33:0x00ab, B:35:0x00af, B:37:0x00ba, B:36:0x00b5, B:39:0x00bd, B:41:0x00c7, B:43:0x00cd, B:45:0x00d1, B:65:0x0123, B:46:0x00da, B:47:0x00ef, B:49:0x00fb, B:51:0x0101, B:55:0x0108, B:60:0x0111, B:62:0x0115, B:63:0x011a, B:64:0x011e, B:71:0x012d, B:73:0x0131, B:75:0x0144, B:74:0x013b, B:80:0x0160, B:82:0x0166, B:84:0x016c, B:85:0x0172), top: B:152:0x0084 }] */
    /* JADX WARN: Code duplicated, block: B:85:0x0172 A[Catch: IllegalArgumentException -> 0x0129, TRY_LEAVE, TryCatch #3 {IllegalArgumentException -> 0x0129, blocks: (B:21:0x0084, B:25:0x0092, B:28:0x009a, B:29:0x00a1, B:31:0x00a7, B:33:0x00ab, B:35:0x00af, B:37:0x00ba, B:36:0x00b5, B:39:0x00bd, B:41:0x00c7, B:43:0x00cd, B:45:0x00d1, B:65:0x0123, B:46:0x00da, B:47:0x00ef, B:49:0x00fb, B:51:0x0101, B:55:0x0108, B:60:0x0111, B:62:0x0115, B:63:0x011a, B:64:0x011e, B:71:0x012d, B:73:0x0131, B:75:0x0144, B:74:0x013b, B:80:0x0160, B:82:0x0166, B:84:0x016c, B:85:0x0172), top: B:152:0x0084 }] */
    /* JADX WARN: Code duplicated, block: B:91:0x018f  */
    /* JADX WARN: Code duplicated, block: B:97:0x01ad A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:98:0x01af  */
    void parseRules(RuleBody ruleBody, int i) throws IllegalIcuArgumentException {
        RuleBasedTransliterator.Data data;
        int i2;
        int size;
        Object cause;
        RuntimeException runtimeException;
        int i3;
        int i4;
        int iRuleEnd;
        boolean z;
        this.dataVector = new ArrayList();
        this.idBlockVector = new ArrayList();
        this.curData = null;
        this.direction = i;
        this.compoundFilter = null;
        this.variablesVector = new ArrayList();
        this.variableNames = new HashMap();
        this.parseData = new ParseData();
        ArrayList arrayList = new ArrayList();
        ruleBody.reset();
        StringBuilder sb = new StringBuilder();
        this.compoundFilter = null;
        boolean z2 = true;
        boolean z3 = true;
        int i5 = 0;
        int i6 = 0;
        int i7 = -1;
        loop0: while (true) {
            String strNextLine = ruleBody.nextLine();
            if (strNextLine == null) {
                break;
            }
            int length = strNextLine.length();
            int i8 = i5;
            boolean z4 = z3;
            int i9 = i8;
            int iIndexOf = 0;
            while (iIndexOf < length) {
                int i10 = iIndexOf + 1;
                char cCharAt = strNextLine.charAt(iIndexOf);
                if (!PatternProps.isWhiteSpace(cCharAt)) {
                    if (cCharAt == '#') {
                        iIndexOf = strNextLine.indexOf("\n", i10) + 1;
                        if (iIndexOf == 0) {
                            break;
                        }
                    } else if (cCharAt != ';') {
                        int i11 = i9 + 1;
                        int i12 = iIndexOf + 2;
                        if (iIndexOf + 3 <= length) {
                            try {
                                if (strNextLine.regionMatches(iIndexOf, ID_TOKEN, 0, 2)) {
                                    try {
                                        char cCharAt2 = strNextLine.charAt(i12);
                                        int i13 = i12;
                                        while (PatternProps.isWhiteSpace(cCharAt2) && i13 < length) {
                                            i13++;
                                            cCharAt2 = strNextLine.charAt(i13);
                                        }
                                        int[] iArr = {i13};
                                        if (!z4) {
                                            RuleBasedTransliterator.Data data2 = this.curData;
                                            if (data2 != null) {
                                                if (this.direction == 0) {
                                                    this.dataVector.add(data2);
                                                } else {
                                                    this.dataVector.add(0, data2);
                                                }
                                                this.curData = null;
                                            }
                                            z4 = true;
                                        }
                                        TransliteratorIDParser.SingleID singleID = TransliteratorIDParser.parseSingleID(strNextLine, iArr, this.direction);
                                        if (iArr[0] == i13 || !Utility.parseChar(strNextLine, iArr, END_OF_RULE)) {
                                            int[] iArr2 = {-1};
                                            UnicodeSet globalFilter = TransliteratorIDParser.parseGlobalFilter(strNextLine, iArr, this.direction, iArr2, null);
                                            if (globalFilter == null || !Utility.parseChar(strNextLine, iArr, END_OF_RULE)) {
                                                syntaxError("Invalid ::ID", strNextLine, i13);
                                            } else if ((this.direction == 0) == (iArr2[0] == 0)) {
                                                if (this.compoundFilter != null) {
                                                    syntaxError("Multiple global filters", strNextLine, i13);
                                                }
                                                this.compoundFilter = globalFilter;
                                                i7 = i11;
                                            }
                                        } else if (this.direction == 0) {
                                            sb.append(singleID.canonID);
                                            sb.append(END_OF_RULE);
                                        } else {
                                            sb.insert(0, singleID.canonID + END_OF_RULE);
                                        }
                                        iRuleEnd = iArr[0];
                                    } catch (IllegalArgumentException e) {
                                        e = e;
                                        iIndexOf = i12;
                                        if (i6 == 30) {
                                            IllegalIcuArgumentException illegalIcuArgumentException = new IllegalIcuArgumentException("\nMore than 30 errors; further messages squelched");
                                            illegalIcuArgumentException.initCause(e);
                                            arrayList.add(illegalIcuArgumentException);
                                            z3 = z4;
                                            i5 = i11;
                                            if (z3) {
                                                if (!z3) {
                                                    if (this.direction == 0) {
                                                        this.dataVector.add(data);
                                                    } else {
                                                        this.dataVector.add(0, data);
                                                    }
                                                }
                                            } else if (!z3) {
                                                if (this.direction == 0) {
                                                    this.dataVector.add(data);
                                                } else {
                                                    this.dataVector.add(0, data);
                                                }
                                            }
                                            for (i2 = 0; i2 < this.dataVector.size(); i2++) {
                                                RuleBasedTransliterator.Data data3 = this.dataVector.get(i2);
                                                data3.variables = new Object[this.variablesVector.size()];
                                                this.variablesVector.toArray(data3.variables);
                                                data3.variableNames = new HashMap();
                                                data3.variableNames.putAll(this.variableNames);
                                            }
                                            this.variablesVector = null;
                                            if (this.compoundFilter != null) {
                                                throw new IllegalIcuArgumentException("Compound filters misplaced");
                                            }
                                            for (i3 = 0; i3 < this.dataVector.size(); i3++) {
                                                this.dataVector.get(i3).ruleSet.freeze();
                                            }
                                            if (this.idBlockVector.size() == 1) {
                                                this.idBlockVector.remove(0);
                                            }
                                            if (arrayList.size() != 0) {
                                                for (size = arrayList.size() - 1; size > 0; size--) {
                                                    cause = arrayList.get(size - 1);
                                                    while (true) {
                                                        runtimeException = (RuntimeException) cause;
                                                        if (runtimeException.getCause() != null) {
                                                            cause = runtimeException.getCause();
                                                        }
                                                    }
                                                    runtimeException.initCause((Throwable) arrayList.get(size));
                                                }
                                                throw ((RuntimeException) arrayList.get(0));
                                            }
                                        }
                                        e.fillInStackTrace();
                                        arrayList.add(e);
                                        i6++;
                                        z = true;
                                        iRuleEnd = ruleEnd(strNextLine, iIndexOf, length) + 1;
                                    }
                                } else {
                                    if (z4) {
                                        if (this.direction == 0) {
                                            this.idBlockVector.add(sb.toString());
                                        } else {
                                            this.idBlockVector.add(0, sb.toString());
                                        }
                                        sb.delete(0, sb.length());
                                        try {
                                            this.curData = new RuleBasedTransliterator.Data();
                                            setVariableRange(61440, 63743);
                                            z4 = false;
                                        } catch (IllegalArgumentException e2) {
                                            e = e2;
                                            z4 = false;
                                            if (i6 == 30) {
                                                IllegalIcuArgumentException illegalIcuArgumentException2 = new IllegalIcuArgumentException("\nMore than 30 errors; further messages squelched");
                                                illegalIcuArgumentException2.initCause(e);
                                                arrayList.add(illegalIcuArgumentException2);
                                                z3 = z4;
                                                i5 = i11;
                                                if (z3) {
                                                    if (!z3) {
                                                        if (this.direction == 0) {
                                                            this.dataVector.add(data);
                                                        } else {
                                                            this.dataVector.add(0, data);
                                                        }
                                                    }
                                                } else if (!z3) {
                                                    if (this.direction == 0) {
                                                        this.dataVector.add(data);
                                                    } else {
                                                        this.dataVector.add(0, data);
                                                    }
                                                }
                                                while (i2 < this.dataVector.size()) {
                                                    RuleBasedTransliterator.Data data4 = this.dataVector.get(i2);
                                                    data4.variables = new Object[this.variablesVector.size()];
                                                    this.variablesVector.toArray(data4.variables);
                                                    data4.variableNames = new HashMap();
                                                    data4.variableNames.putAll(this.variableNames);
                                                }
                                                this.variablesVector = null;
                                                if (this.compoundFilter != null) {
                                                    throw new IllegalIcuArgumentException("Compound filters misplaced");
                                                }
                                                while (i3 < this.dataVector.size()) {
                                                    this.dataVector.get(i3).ruleSet.freeze();
                                                }
                                                if (this.idBlockVector.size() == 1) {
                                                    this.idBlockVector.remove(0);
                                                }
                                                if (arrayList.size() != 0) {
                                                    while (size > 0) {
                                                        cause = arrayList.get(size - 1);
                                                        while (true) {
                                                            runtimeException = (RuntimeException) cause;
                                                            if (runtimeException.getCause() != null) {
                                                                cause = runtimeException.getCause();
                                                            }
                                                        }
                                                        runtimeException.initCause((Throwable) arrayList.get(size));
                                                    }
                                                    throw ((RuntimeException) arrayList.get(0));
                                                }
                                            }
                                            e.fillInStackTrace();
                                            arrayList.add(e);
                                            i6++;
                                            z = true;
                                            iRuleEnd = ruleEnd(strNextLine, iIndexOf, length) + 1;
                                        }
                                    }
                                    if (resemblesPragma(strNextLine, iIndexOf, length)) {
                                        iRuleEnd = parsePragma(strNextLine, iIndexOf, length);
                                        if (iRuleEnd < 0) {
                                            syntaxError("Unrecognized pragma", strNextLine, iIndexOf);
                                        }
                                    } else {
                                        iRuleEnd = parseRule(strNextLine, iIndexOf, length);
                                    }
                                }
                                z = true;
                            } catch (IllegalArgumentException e3) {
                                e = e3;
                            }
                            iIndexOf = iRuleEnd;
                            i9 = i11;
                            z2 = z;
                        } else {
                            if (z4) {
                                if (this.direction == 0) {
                                    this.idBlockVector.add(sb.toString());
                                } else {
                                    this.idBlockVector.add(0, sb.toString());
                                }
                                sb.delete(0, sb.length());
                                this.curData = new RuleBasedTransliterator.Data();
                                setVariableRange(61440, 63743);
                                z4 = false;
                            }
                            if (resemblesPragma(strNextLine, iIndexOf, length)) {
                                iRuleEnd = parsePragma(strNextLine, iIndexOf, length);
                                if (iRuleEnd < 0) {
                                    syntaxError("Unrecognized pragma", strNextLine, iIndexOf);
                                }
                            } else {
                                iRuleEnd = parseRule(strNextLine, iIndexOf, length);
                            }
                            z = true;
                            iIndexOf = iRuleEnd;
                            i9 = i11;
                            z2 = z;
                        }
                    }
                }
                iIndexOf = i10;
            }
            boolean z5 = z2;
            boolean z6 = z4;
            i5 = i9;
            z3 = z6;
            z2 = z5;
        }
        if (z3 || sb.length() <= 0) {
            if (!z3 && (data = this.curData) != null) {
                if (this.direction == 0) {
                    this.dataVector.add(data);
                } else {
                    this.dataVector.add(0, data);
                }
            }
        } else if (this.direction == 0) {
            this.idBlockVector.add(sb.toString());
        } else {
            this.idBlockVector.add(0, sb.toString());
        }
        while (i2 < this.dataVector.size()) {
            RuleBasedTransliterator.Data data5 = this.dataVector.get(i2);
            data5.variables = new Object[this.variablesVector.size()];
            this.variablesVector.toArray(data5.variables);
            data5.variableNames = new HashMap();
            data5.variableNames.putAll(this.variableNames);
        }
        this.variablesVector = null;
        try {
            if (this.compoundFilter != null && (((i4 = this.direction) == 0 && i7 != 1) || (i4 == 1 && i7 != i5))) {
                throw new IllegalIcuArgumentException("Compound filters misplaced");
            }
            while (i3 < this.dataVector.size()) {
                this.dataVector.get(i3).ruleSet.freeze();
            }
            if (this.idBlockVector.size() == 1 && this.idBlockVector.get(0).length() == 0) {
                this.idBlockVector.remove(0);
            }
        } catch (IllegalArgumentException e4) {
            e4.fillInStackTrace();
            arrayList.add(e4);
        }
        if (arrayList.size() != 0) {
            while (size > 0) {
                cause = arrayList.get(size - 1);
                while (true) {
                    runtimeException = (RuntimeException) cause;
                    if (runtimeException.getCause() != null) {
                        cause = runtimeException.getCause();
                    }
                }
                runtimeException.initCause((Throwable) arrayList.get(size));
            }
            throw ((RuntimeException) arrayList.get(0));
        }
    }

    public void setSegmentObject(int i, StringMatcher stringMatcher) {
        while (this.segmentObjects.size() < i) {
            this.segmentObjects.add(null);
        }
        int segmentStandin = getSegmentStandin(i) - this.curData.variablesBase;
        int i2 = i - 1;
        if (this.segmentObjects.get(i2) != null || this.variablesVector.get(segmentStandin) != null) {
            throw new RuntimeException();
        }
        this.segmentObjects.set(i2, stringMatcher);
        this.variablesVector.set(segmentStandin, stringMatcher);
    }
}
