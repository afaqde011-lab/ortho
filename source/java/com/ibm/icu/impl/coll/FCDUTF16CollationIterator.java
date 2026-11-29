package com.ibm.icu.impl.coll;

import com.ibm.icu.impl.Normalizer2Impl;
import com.ibm.icu.util.ICUUncheckedIOException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class FCDUTF16CollationIterator extends UTF16CollationIterator {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int rawStart = 0;
    private int checkDir;
    private final Normalizer2Impl nfcImpl;
    private StringBuilder normalized;
    private int rawLimit;
    private CharSequence rawSeq;
    private int segmentLimit;
    private int segmentStart;

    public FCDUTF16CollationIterator(CollationData collationData) {
        super(collationData);
        this.nfcImpl = collationData.nfcImpl;
    }

    public FCDUTF16CollationIterator(CollationData collationData, boolean z, CharSequence charSequence, int i) {
        super(collationData, z, charSequence, i);
        this.rawSeq = charSequence;
        this.segmentStart = i;
        this.rawLimit = charSequence.length();
        this.nfcImpl = collationData.nfcImpl;
        this.checkDir = 1;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUUncheckedIOException */
    private void nextSegment() throws ICUUncheckedIOException {
        int iCharCount;
        int i = this.pos;
        int i2 = 0;
        while (true) {
            int iCodePointAt = Character.codePointAt(this.seq, i);
            iCharCount = Character.charCount(iCodePointAt) + i;
            int fcd16 = this.nfcImpl.getFCD16(iCodePointAt);
            int i3 = fcd16 >> 8;
            if (i3 == 0 && i != this.pos) {
                this.segmentLimit = i;
                this.limit = i;
            } else if (i3 == 0 || (i2 <= i3 && !CollationFCD.isFCD16OfTibetanCompositeVowel(fcd16))) {
                i2 = fcd16 & 255;
                if (iCharCount == this.rawLimit || i2 == 0) {
                    break;
                } else {
                    i = iCharCount;
                }
            } else {
                while (iCharCount != this.rawLimit) {
                    int iCodePointAt2 = Character.codePointAt(this.seq, iCharCount);
                    int iCharCount2 = Character.charCount(iCodePointAt2) + iCharCount;
                    if (this.nfcImpl.getFCD16(iCodePointAt2) <= 255) {
                        break;
                    } else {
                        iCharCount = iCharCount2;
                    }
                }
                normalize(this.pos, iCharCount);
                this.pos = this.start;
            }
            this.checkDir = 0;
        }
        this.segmentLimit = iCharCount;
        this.limit = iCharCount;
        this.checkDir = 0;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUUncheckedIOException */
    private void normalize(int i, int i2) throws ICUUncheckedIOException {
        if (this.normalized == null) {
            this.normalized = new StringBuilder();
        }
        this.nfcImpl.decompose(this.rawSeq, i, i2, this.normalized, i2 - i);
        this.segmentStart = i;
        this.segmentLimit = i2;
        this.seq = this.normalized;
        this.start = 0;
        this.limit = this.start + this.normalized.length();
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUUncheckedIOException */
    private void previousSegment() throws ICUUncheckedIOException {
        int iCharCount;
        int fcd16;
        int i = this.pos;
        int i2 = 0;
        while (true) {
            int iCodePointBefore = Character.codePointBefore(this.seq, i);
            iCharCount = i - Character.charCount(iCodePointBefore);
            fcd16 = this.nfcImpl.getFCD16(iCodePointBefore);
            int i3 = fcd16 & 255;
            if (i3 == 0 && i != this.pos) {
                this.segmentStart = i;
                this.start = i;
            } else {
                if (i3 != 0 && ((i2 != 0 && i3 > i2) || CollationFCD.isFCD16OfTibetanCompositeVowel(fcd16))) {
                    break;
                }
                i2 = fcd16 >> 8;
                if (iCharCount == 0 || i2 == 0) {
                    this.segmentStart = iCharCount;
                    this.start = iCharCount;
                } else {
                    i = iCharCount;
                }
            }
            this.checkDir = 0;
        }
        while (fcd16 > 255 && iCharCount != 0) {
            int iCodePointBefore2 = Character.codePointBefore(this.seq, iCharCount);
            int iCharCount2 = iCharCount - Character.charCount(iCodePointBefore2);
            fcd16 = this.nfcImpl.getFCD16(iCodePointBefore2);
            if (fcd16 == 0) {
                break;
            } else {
                iCharCount = iCharCount2;
            }
        }
        normalize(iCharCount, this.pos);
        this.pos = this.limit;
        this.checkDir = 0;
    }

    private void switchToBackward() {
        if (this.checkDir > 0) {
            int i = this.pos;
            this.segmentLimit = i;
            this.limit = i;
            if (this.pos != this.segmentStart) {
                this.checkDir = 0;
                return;
            } else {
                this.start = 0;
                this.checkDir = -1;
                return;
            }
        }
        CharSequence charSequence = this.seq;
        CharSequence charSequence2 = this.rawSeq;
        if (charSequence != charSequence2) {
            this.seq = charSequence2;
            int i2 = this.segmentStart;
            this.segmentLimit = i2;
            this.limit = i2;
            this.pos = i2;
        }
        this.start = 0;
        this.checkDir = -1;
    }

    private void switchToForward() {
        if (this.checkDir < 0) {
            int i = this.pos;
            this.segmentStart = i;
            this.start = i;
            if (this.pos != this.segmentLimit) {
                this.checkDir = 0;
                return;
            } else {
                this.limit = this.rawLimit;
                this.checkDir = 1;
                return;
            }
        }
        CharSequence charSequence = this.seq;
        CharSequence charSequence2 = this.rawSeq;
        if (charSequence != charSequence2) {
            this.seq = charSequence2;
            int i2 = this.segmentLimit;
            this.segmentStart = i2;
            this.start = i2;
            this.pos = i2;
        }
        this.limit = this.rawLimit;
        this.checkDir = 1;
    }

    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator, com.ibm.icu.impl.coll.CollationIterator
    protected void backwardNumCodePoints(int i) {
        while (i > 0 && previousCodePoint() >= 0) {
            i--;
        }
    }

    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator, com.ibm.icu.impl.coll.CollationIterator
    public boolean equals(Object obj) {
        if ((obj instanceof CollationIterator) && equals(obj) && (obj instanceof FCDUTF16CollationIterator)) {
            FCDUTF16CollationIterator fCDUTF16CollationIterator = (FCDUTF16CollationIterator) obj;
            int i = this.checkDir;
            if (i != fCDUTF16CollationIterator.checkDir) {
                return false;
            }
            if (i == 0) {
                if ((this.seq == this.rawSeq) != (fCDUTF16CollationIterator.seq == fCDUTF16CollationIterator.rawSeq)) {
                    return false;
                }
            }
            if (this.checkDir == 0 && this.seq != this.rawSeq) {
                return this.segmentStart == fCDUTF16CollationIterator.segmentStart && this.pos - this.start == fCDUTF16CollationIterator.pos - fCDUTF16CollationIterator.start;
            }
            if (this.pos == fCDUTF16CollationIterator.pos) {
                return true;
            }
        }
        return false;
    }

    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator, com.ibm.icu.impl.coll.CollationIterator
    protected void forwardNumCodePoints(int i) {
        while (i > 0 && nextCodePoint() >= 0) {
            i--;
        }
    }

    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator, com.ibm.icu.impl.coll.CollationIterator
    public int getOffset() {
        if (this.checkDir != 0 || this.seq == this.rawSeq) {
            return this.pos;
        }
        return this.pos == this.start ? this.segmentStart : this.segmentLimit;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUUncheckedIOException */
    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator, com.ibm.icu.impl.coll.CollationIterator
    protected long handleNextCE32() throws ICUUncheckedIOException {
        char cCharAt;
        while (true) {
            int i = this.checkDir;
            if (i <= 0) {
                if (i == 0 && this.pos != this.limit) {
                    CharSequence charSequence = this.seq;
                    int i2 = this.pos;
                    this.pos = i2 + 1;
                    cCharAt = charSequence.charAt(i2);
                    break;
                }
                switchToForward();
            } else {
                if (this.pos != this.limit) {
                    CharSequence charSequence2 = this.seq;
                    int i3 = this.pos;
                    this.pos = i3 + 1;
                    cCharAt = charSequence2.charAt(i3);
                    if (!CollationFCD.hasTccc(cCharAt) || (!CollationFCD.maybeTibetanCompositeVowel(cCharAt) && (this.pos == this.limit || !CollationFCD.hasLccc(this.seq.charAt(this.pos))))) {
                        break;
                        break;
                        break;
                    }
                    this.pos--;
                    nextSegment();
                    CharSequence charSequence3 = this.seq;
                    int i4 = this.pos;
                    this.pos = i4 + 1;
                    cCharAt = charSequence3.charAt(i4);
                    break;
                }
                return -4294967104L;
            }
        }
        return makeCodePointAndCE32Pair(cCharAt, this.trie.getFromU16SingleLead(cCharAt));
    }

    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator, com.ibm.icu.impl.coll.CollationIterator
    public int hashCode() {
        return 42;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUUncheckedIOException */
    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator, com.ibm.icu.impl.coll.CollationIterator
    public int nextCodePoint() throws ICUUncheckedIOException {
        char cCharAt;
        while (true) {
            int i = this.checkDir;
            if (i <= 0) {
                if (i == 0 && this.pos != this.limit) {
                    CharSequence charSequence = this.seq;
                    int i2 = this.pos;
                    this.pos = i2 + 1;
                    cCharAt = charSequence.charAt(i2);
                    break;
                }
                switchToForward();
            } else {
                if (this.pos != this.limit) {
                    CharSequence charSequence2 = this.seq;
                    int i3 = this.pos;
                    this.pos = i3 + 1;
                    cCharAt = charSequence2.charAt(i3);
                    if (!CollationFCD.hasTccc(cCharAt) || (!CollationFCD.maybeTibetanCompositeVowel(cCharAt) && (this.pos == this.limit || !CollationFCD.hasLccc(this.seq.charAt(this.pos))))) {
                        break;
                        break;
                        break;
                    }
                    this.pos--;
                    nextSegment();
                    CharSequence charSequence3 = this.seq;
                    int i4 = this.pos;
                    this.pos = i4 + 1;
                    cCharAt = charSequence3.charAt(i4);
                    break;
                }
                return -1;
            }
        }
        if (!Character.isHighSurrogate(cCharAt) || this.pos == this.limit) {
            return cCharAt;
        }
        char cCharAt2 = this.seq.charAt(this.pos);
        if (!Character.isLowSurrogate(cCharAt2)) {
            return cCharAt;
        }
        this.pos++;
        return Character.toCodePoint(cCharAt, cCharAt2);
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUUncheckedIOException */
    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator, com.ibm.icu.impl.coll.CollationIterator
    public int previousCodePoint() throws ICUUncheckedIOException {
        char cCharAt;
        while (true) {
            int i = this.checkDir;
            if (i >= 0) {
                if (i == 0 && this.pos != this.start) {
                    CharSequence charSequence = this.seq;
                    int i2 = this.pos - 1;
                    this.pos = i2;
                    cCharAt = charSequence.charAt(i2);
                    break;
                }
                switchToBackward();
            } else {
                if (this.pos != this.start) {
                    CharSequence charSequence2 = this.seq;
                    int i3 = this.pos - 1;
                    this.pos = i3;
                    cCharAt = charSequence2.charAt(i3);
                    if (!CollationFCD.hasLccc(cCharAt) || (!CollationFCD.maybeTibetanCompositeVowel(cCharAt) && (this.pos == this.start || !CollationFCD.hasTccc(this.seq.charAt(this.pos - 1))))) {
                        break;
                        break;
                        break;
                    }
                    this.pos++;
                    previousSegment();
                    CharSequence charSequence3 = this.seq;
                    int i4 = this.pos - 1;
                    this.pos = i4;
                    cCharAt = charSequence3.charAt(i4);
                    break;
                }
                return -1;
            }
        }
        if (!Character.isLowSurrogate(cCharAt) || this.pos == this.start) {
            return cCharAt;
        }
        char cCharAt2 = this.seq.charAt(this.pos - 1);
        if (!Character.isHighSurrogate(cCharAt2)) {
            return cCharAt;
        }
        this.pos--;
        return Character.toCodePoint(cCharAt2, cCharAt);
    }

    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator, com.ibm.icu.impl.coll.CollationIterator
    public void resetToOffset(int i) {
        reset();
        this.seq = this.rawSeq;
        this.pos = i;
        this.segmentStart = i;
        this.start = i;
        this.limit = this.rawLimit;
        this.checkDir = 1;
    }

    @Override // com.ibm.icu.impl.coll.UTF16CollationIterator
    public void setText(boolean z, CharSequence charSequence, int i) {
        super.setText(z, charSequence, i);
        this.rawSeq = charSequence;
        this.segmentStart = i;
        int length = charSequence.length();
        this.limit = length;
        this.rawLimit = length;
        this.checkDir = 1;
    }
}
