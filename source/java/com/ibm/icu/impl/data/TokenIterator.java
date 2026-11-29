package com.ibm.icu.impl.data;

import com.ibm.icu.impl.PatternProps;
import com.ibm.icu.impl.Utility;
import com.ibm.icu.text.UTF16;
import java.io.IOException;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class TokenIterator {
    private ResourceReader reader;
    private String line = null;
    private boolean done = false;
    private StringBuffer buf = new StringBuffer();
    private int lastpos = -1;
    private int pos = -1;

    public TokenIterator(ResourceReader resourceReader) {
        this.reader = resourceReader;
    }

    private int nextToken(int i) {
        int iSkipWhiteSpace = PatternProps.skipWhiteSpace(this.line, i);
        if (iSkipWhiteSpace == this.line.length()) {
            return -1;
        }
        int iLengthFromCodePointAndLength = iSkipWhiteSpace + 1;
        char cCharAt = this.line.charAt(iSkipWhiteSpace);
        if (cCharAt != '\"') {
            if (cCharAt == '#') {
                return -1;
            }
            if (cCharAt != '\'') {
                this.buf.append(cCharAt);
                cCharAt = 0;
            }
        }
        while (iLengthFromCodePointAndLength < this.line.length()) {
            char cCharAt2 = this.line.charAt(iLengthFromCodePointAndLength);
            if (cCharAt2 == '\\') {
                int iUnescapeAndLengthAt = Utility.unescapeAndLengthAt(this.line, iLengthFromCodePointAndLength + 1);
                if (iUnescapeAndLengthAt < 0) {
                    throw new RuntimeException("Invalid escape at " + this.reader.describePosition() + AbstractJsonLexerKt.COLON + iLengthFromCodePointAndLength);
                }
                UTF16.append(this.buf, Utility.cpFromCodePointAndLength(iUnescapeAndLengthAt));
                iLengthFromCodePointAndLength += Utility.lengthFromCodePointAndLength(iUnescapeAndLengthAt) + 1;
            } else {
                if ((cCharAt != 0 && cCharAt2 == cCharAt) || (cCharAt == 0 && PatternProps.isWhiteSpace(cCharAt2))) {
                    return iLengthFromCodePointAndLength + 1;
                }
                if (cCharAt == 0 && cCharAt2 == '#') {
                    return iLengthFromCodePointAndLength;
                }
                this.buf.append(cCharAt2);
                iLengthFromCodePointAndLength++;
            }
        }
        if (cCharAt != 0) {
            throw new RuntimeException("Unterminated quote at " + this.reader.describePosition() + AbstractJsonLexerKt.COLON + iSkipWhiteSpace);
        }
        return iLengthFromCodePointAndLength;
    }

    public String describePosition() {
        return this.reader.describePosition() + AbstractJsonLexerKt.COLON + (this.lastpos + 1);
    }

    public int getLineNumber() {
        return this.reader.getLineNumber();
    }

    public String next() throws IOException {
        if (this.done) {
            return null;
        }
        while (true) {
            if (this.line == null) {
                String lineSkippingComments = this.reader.readLineSkippingComments();
                this.line = lineSkippingComments;
                if (lineSkippingComments == null) {
                    this.done = true;
                    return null;
                }
                this.pos = 0;
            }
            this.buf.setLength(0);
            int i = this.pos;
            this.lastpos = i;
            int iNextToken = nextToken(i);
            this.pos = iNextToken;
            if (iNextToken >= 0) {
                return this.buf.toString();
            }
            this.line = null;
        }
    }
}
