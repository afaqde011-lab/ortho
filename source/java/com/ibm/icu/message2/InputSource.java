package com.ibm.icu.message2;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
class InputSource {
    final String buffer;
    private int cursor;
    private int lastReadCursor = -1;
    private int lastReadCount = 0;

    InputSource(String str) {
        if (str == null) {
            throw new IllegalArgumentException("Input string should not be null");
        }
        this.buffer = str;
        this.cursor = 0;
    }

    boolean atEnd() {
        return this.cursor >= this.buffer.length();
    }

    void backup(int i) {
        this.cursor -= i;
    }

    int getPosition() {
        return this.cursor;
    }

    void gotoPosition(int i) {
        this.cursor = i;
    }

    int peekChar() {
        if (atEnd()) {
            return -1;
        }
        return this.buffer.charAt(this.cursor);
    }

    int readCodePoint() {
        int i = this.lastReadCursor;
        int i2 = this.cursor;
        if (i != i2) {
            this.lastReadCursor = i2;
            this.lastReadCount = 1;
        } else {
            int i3 = this.lastReadCount + 1;
            this.lastReadCount = i3;
            if (i3 >= 10) {
                throw new RuntimeException("Stuck in a loop!");
            }
        }
        if (atEnd()) {
            return -1;
        }
        String str = this.buffer;
        int i4 = this.cursor;
        this.cursor = i4 + 1;
        char cCharAt = str.charAt(i4);
        if (Character.isHighSurrogate(cCharAt) && !atEnd()) {
            String str2 = this.buffer;
            int i5 = this.cursor;
            this.cursor = i5 + 1;
            char cCharAt2 = str2.charAt(i5);
            if (Character.isLowSurrogate(cCharAt2)) {
                return Character.toCodePoint(cCharAt, cCharAt2);
            }
            this.cursor--;
        }
        return cCharAt;
    }

    void skip(int i) {
        this.cursor += i;
    }
}
