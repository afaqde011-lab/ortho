package com.ibm.icu.util;

import androidx.profileinstaller.ProfileVerifier;
import com.ibm.icu.impl.breakiter.DictionaryData;
import java.util.Arrays;

/* JADX INFO: loaded from: classes5.dex */
public final class MutableCodePointTrie extends CodePointMap implements Cloneable {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final byte ALL_SAME = 0;
    private static final int ASCII_I_LIMIT = 8;
    private static final int ASCII_LIMIT = 128;
    private static final int BMP_I_LIMIT = 4096;
    private static final int BMP_LIMIT = 65536;
    private static final byte I3_16 = 2;
    private static final byte I3_18 = 3;
    private static final byte I3_BMP = 1;
    private static final byte I3_NULL = 0;
    private static final int INDEX_3_18BIT_BLOCK_LENGTH = 36;
    private static final int INITIAL_DATA_LENGTH = 16384;
    private static final int I_LIMIT = 69632;
    private static final int MAX_DATA_LENGTH = 1114112;
    private static final int MAX_UNICODE = 1114111;
    private static final int MEDIUM_DATA_LENGTH = 131072;
    private static final byte MIXED = 1;
    private static final byte SAME_AS = 2;
    private static final int SMALL_DATA_BLOCKS_PER_BMP_BLOCK = 4;
    private static final int UNICODE_LIMIT = 1114112;
    private int dataLength;
    private int errorValue;
    private int highStart;
    private int highValue;
    private char[] index16;
    private int initialValue;
    private int origInitialValue;
    private byte[] flags = new byte[I_LIMIT];
    private int[] index = new int[4096];
    private int index3NullOffset = -1;
    private int[] data = new int[16384];
    private int dataNullOffset = -1;

    public MutableCodePointTrie(int i, int i2) {
        this.origInitialValue = i;
        this.initialValue = i;
        this.errorValue = i2;
        this.highValue = i;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public MutableCodePointTrie m7604clone() {
        try {
            MutableCodePointTrie mutableCodePointTrie = (MutableCodePointTrie) super.clone();
            int i = this.highStart;
            mutableCodePointTrie.index = new int[i <= 65536 ? 4096 : I_LIMIT];
            mutableCodePointTrie.flags = new byte[I_LIMIT];
            int i2 = i >> 4;
            for (int i3 = 0; i3 < i2; i3++) {
                mutableCodePointTrie.index[i3] = this.index[i3];
                mutableCodePointTrie.flags[i3] = this.flags[i3];
            }
            mutableCodePointTrie.index3NullOffset = this.index3NullOffset;
            mutableCodePointTrie.data = (int[]) this.data.clone();
            mutableCodePointTrie.dataLength = this.dataLength;
            mutableCodePointTrie.dataNullOffset = this.dataNullOffset;
            mutableCodePointTrie.origInitialValue = this.origInitialValue;
            mutableCodePointTrie.initialValue = this.initialValue;
            mutableCodePointTrie.errorValue = this.errorValue;
            mutableCodePointTrie.highStart = this.highStart;
            mutableCodePointTrie.highValue = this.highValue;
            return mutableCodePointTrie;
        } catch (CloneNotSupportedException unused) {
            return null;
        }
    }

    public static MutableCodePointTrie fromCodePointMap(CodePointMap codePointMap) {
        int i = codePointMap.get(-1);
        int i2 = codePointMap.get(1114111);
        MutableCodePointTrie mutableCodePointTrie = new MutableCodePointTrie(i2, i);
        CodePointMap.Range range = new CodePointMap.Range();
        int i3 = 0;
        while (codePointMap.getRange(i3, null, range)) {
            int end = range.getEnd();
            int value = range.getValue();
            if (value != i2) {
                if (i3 == end) {
                    mutableCodePointTrie.set(i3, value);
                } else {
                    mutableCodePointTrie.setRange(i3, end, value);
                }
            }
            i3 = end + 1;
        }
        return mutableCodePointTrie;
    }

    private void clear() {
        this.dataNullOffset = -1;
        this.index3NullOffset = -1;
        this.dataLength = 0;
        int i = this.origInitialValue;
        this.initialValue = i;
        this.highValue = i;
        this.highStart = 0;
        this.index16 = null;
    }

    @Override // com.ibm.icu.util.CodePointMap
    public int get(int i) {
        if (i < 0 || 1114111 < i) {
            return this.errorValue;
        }
        if (i >= this.highStart) {
            return this.highValue;
        }
        int i2 = i >> 4;
        if (this.flags[i2] == 0) {
            return this.index[i2];
        }
        return this.data[this.index[i2] + (i & 15)];
    }

    private static final int maybeFilterValue(int i, int i2, int i3, CodePointMap.ValueFilter valueFilter) {
        if (i == i2) {
            return i3;
        }
        return valueFilter != null ? valueFilter.apply(i) : i;
    }

    /* JADX WARN: Code duplicated, block: B:43:0x007f  */
    /* JADX WARN: Code duplicated, block: B:70:0x009a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:71:0x0098 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:0x0086 A[SYNTHETIC] */
    @Override // com.ibm.icu.util.CodePointMap
    public boolean getRange(int i, CodePointMap.ValueFilter valueFilter, CodePointMap.Range range) {
        int i2;
        boolean z = false;
        if (i < 0 || 1114111 < i) {
            return false;
        }
        if (i >= this.highStart) {
            int iApply = this.highValue;
            if (valueFilter != null) {
                iApply = valueFilter.apply(iApply);
            }
            range.set(i, 1114111, iApply);
            return true;
        }
        int iApply2 = this.initialValue;
        if (valueFilter != null) {
            iApply2 = valueFilter.apply(iApply2);
        }
        int i3 = i;
        int iMaybeFilterValue = 0;
        int i4 = i >> 4;
        int i5 = 0;
        do {
            if (this.flags[i4] == 0) {
                int i6 = this.index[i4];
                if (z) {
                    if (i6 != i5) {
                        if (valueFilter == null || maybeFilterValue(i6, this.initialValue, iApply2, valueFilter) != iMaybeFilterValue) {
                            range.set(i, i3 - 1, iMaybeFilterValue);
                            return true;
                        }
                    }
                    i3 = (i3 + 16) & (-16);
                } else {
                    iMaybeFilterValue = maybeFilterValue(i6, this.initialValue, iApply2, valueFilter);
                    z = true;
                }
                i5 = i6;
                i3 = (i3 + 16) & (-16);
            } else {
                int i7 = this.index[i4] + (i3 & 15);
                int i8 = this.data[i7];
                if (z) {
                    if (i8 != i5) {
                        if (valueFilter == null || maybeFilterValue(i8, this.initialValue, iApply2, valueFilter) != iMaybeFilterValue) {
                            range.set(i, i3 - 1, iMaybeFilterValue);
                            return true;
                        }
                    }
                    while (true) {
                        i3++;
                        if ((i3 & 15) != 0) {
                            i3 = i3;
                            break;
                        }
                        i7++;
                        i2 = this.data[i7];
                        if (i2 == i5) {
                            if (valueFilter != null || maybeFilterValue(i2, this.initialValue, iApply2, valueFilter) != iMaybeFilterValue) {
                                range.set(i, i3, iMaybeFilterValue);
                                return true;
                            }
                            i5 = i2;
                        }
                    }
                } else {
                    iMaybeFilterValue = maybeFilterValue(i8, this.initialValue, iApply2, valueFilter);
                    z = true;
                }
                i5 = i8;
                while (true) {
                    i3++;
                    if ((i3 & 15) != 0) {
                        i3 = i3;
                        break;
                    }
                    i7++;
                    i2 = this.data[i7];
                    if (i2 == i5) {
                        if (valueFilter != null) {
                        }
                        range.set(i, i3, iMaybeFilterValue);
                        return true;
                    }
                }
            }
            i4++;
        } while (i3 < this.highStart);
        if (maybeFilterValue(this.highValue, this.initialValue, iApply2, valueFilter) != iMaybeFilterValue) {
            range.set(i, i3 - 1, iMaybeFilterValue);
        } else {
            range.set(i, 1114111, iMaybeFilterValue);
        }
        return true;
    }

    private void writeBlock(int i, int i2) {
        Arrays.fill(this.data, i, i + 16, i2);
    }

    public void set(int i, int i2) {
        if (i < 0 || 1114111 < i) {
            throw new IllegalArgumentException("invalid code point");
        }
        ensureHighStart(i);
        this.data[getDataBlock(i >> 4) + (i & 15)] = i2;
    }

    private void fillBlock(int i, int i2, int i3, int i4) {
        Arrays.fill(this.data, i2 + i, i + i3, i4);
    }

    public void setRange(int i, int i2, int i3) {
        if (i < 0 || 1114111 < i || i2 < 0 || 1114111 < i2 || i > i2) {
            throw new IllegalArgumentException("invalid code point range");
        }
        ensureHighStart(i2);
        int i4 = i2 + 1;
        int i5 = i & 15;
        if (i5 != 0) {
            int dataBlock = getDataBlock(i >> 4);
            i = (i + 15) & (-16);
            if (i <= i4) {
                fillBlock(dataBlock, i5, 16, i3);
            } else {
                fillBlock(dataBlock, i5, i4 & 15, i3);
                return;
            }
        }
        int i6 = i4 & 15;
        int i7 = i4 & (-16);
        while (i < i7) {
            int i8 = i >> 4;
            if (this.flags[i8] == 0) {
                this.index[i8] = i3;
            } else {
                fillBlock(this.index[i8], 0, 16, i3);
            }
            i += 16;
        }
        if (i6 > 0) {
            fillBlock(getDataBlock(i >> 4), 0, i6, i3);
        }
    }

    public CodePointTrie buildImmutable(CodePointTrie.Type type, CodePointTrie.ValueWidth valueWidth) {
        if (type == null || valueWidth == null) {
            throw new IllegalArgumentException("The type and valueWidth must be specified.");
        }
        try {
            return build(type, valueWidth);
        } finally {
            clear();
        }
    }

    private void ensureHighStart(int i) {
        int i2 = this.highStart;
        if (i >= i2) {
            int i3 = (i + 512) & (-512);
            int i4 = i2 >> 4;
            int i5 = i3 >> 4;
            if (i5 > this.index.length) {
                int[] iArr = new int[I_LIMIT];
                for (int i6 = 0; i6 < i4; i6++) {
                    iArr[i6] = this.index[i6];
                }
                this.index = iArr;
            }
            do {
                this.flags[i4] = 0;
                this.index[i4] = this.initialValue;
                i4++;
            } while (i4 < i5);
            this.highStart = i3;
        }
    }

    private int allocDataBlock(int i) {
        int i2 = this.dataLength;
        int i3 = i + i2;
        int[] iArr = this.data;
        if (i3 > iArr.length) {
            int i4 = 131072;
            if (iArr.length >= 131072) {
                i4 = 1114112;
                if (iArr.length >= 1114112) {
                    throw new AssertionError();
                }
            }
            int[] iArr2 = new int[i4];
            for (int i5 = 0; i5 < this.dataLength; i5++) {
                iArr2[i5] = this.data[i5];
            }
            this.data = iArr2;
        }
        this.dataLength = i3;
        return i2;
    }

    private int getDataBlock(int i) {
        if (this.flags[i] == 1) {
            return this.index[i];
        }
        if (i < 4096) {
            int iAllocDataBlock = allocDataBlock(64);
            int i2 = i & (-4);
            int i3 = i2 + 4;
            while (true) {
                writeBlock(iAllocDataBlock, this.index[i2]);
                this.flags[i2] = 1;
                int[] iArr = this.index;
                int i4 = i2 + 1;
                iArr[i2] = iAllocDataBlock;
                iAllocDataBlock += 16;
                if (i4 >= i3) {
                    return iArr[i];
                }
                i2 = i4;
            }
        } else {
            int iAllocDataBlock2 = allocDataBlock(16);
            if (iAllocDataBlock2 < 0) {
                return iAllocDataBlock2;
            }
            writeBlock(iAllocDataBlock2, this.index[i]);
            this.flags[i] = 1;
            this.index[i] = iAllocDataBlock2;
            return iAllocDataBlock2;
        }
    }

    private void maskValues(int i) {
        this.initialValue &= i;
        this.errorValue &= i;
        this.highValue &= i;
        int i2 = this.highStart >> 4;
        for (int i3 = 0; i3 < i2; i3++) {
            if (this.flags[i3] == 0) {
                int[] iArr = this.index;
                iArr[i3] = iArr[i3] & i;
            }
        }
        for (int i4 = 0; i4 < this.dataLength; i4++) {
            int[] iArr2 = this.data;
            iArr2[i4] = iArr2[i4] & i;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean equalBlocks(int[] iArr, int i, int[] iArr2, int i2, int i3) {
        while (i3 > 0 && iArr[i] == iArr2[i2]) {
            i++;
            i2++;
            i3--;
        }
        return i3 == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean equalBlocks(char[] cArr, int i, int[] iArr, int i2, int i3) {
        while (i3 > 0 && cArr[i] == iArr[i2]) {
            i++;
            i2++;
            i3--;
        }
        return i3 == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean equalBlocks(char[] cArr, int i, char[] cArr2, int i2, int i3) {
        while (i3 > 0 && cArr[i] == cArr2[i2]) {
            i++;
            i2++;
            i3--;
        }
        return i3 == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean allValuesSameAs(int[] iArr, int i, int i2, int i3) {
        int i4 = i2 + i;
        while (i < i4 && iArr[i] == i3) {
            i++;
        }
        return i == i4;
    }

    private static int findSameBlock(char[] cArr, int i, int i2, char[] cArr2, int i3, int i4) {
        int i5 = i2 - i4;
        while (i <= i5) {
            if (equalBlocks(cArr, i, cArr2, i3, i4)) {
                return i;
            }
            i++;
        }
        return -1;
    }

    private static int findAllSameBlock(int[] iArr, int i, int i2, int i3, int i4) {
        int i5 = i2 - i4;
        while (i <= i5) {
            if (iArr[i] == i3) {
                for (int i6 = 1; i6 != i4; i6++) {
                    int i7 = i + i6;
                    if (iArr[i7] != i3) {
                        i = i7;
                    }
                }
                return i;
            }
            i++;
        }
        return -1;
    }

    private static int getOverlap(int[] iArr, int i, int[] iArr2, int i2, int i3) {
        int i4 = i3 - 1;
        while (i4 > 0 && !equalBlocks(iArr, i - i4, iArr2, i2, i4)) {
            i4--;
        }
        return i4;
    }

    private static int getOverlap(char[] cArr, int i, int[] iArr, int i2, int i3) {
        int i4 = i3 - 1;
        while (i4 > 0 && !equalBlocks(cArr, i - i4, iArr, i2, i4)) {
            i4--;
        }
        return i4;
    }

    private static int getOverlap(char[] cArr, int i, char[] cArr2, int i2, int i3) {
        int i4 = i3 - 1;
        while (i4 > 0 && !equalBlocks(cArr, i - i4, cArr2, i2, i4)) {
            i4--;
        }
        return i4;
    }

    private static int getAllSameOverlap(int[] iArr, int i, int i2, int i3) {
        int i4 = i - (i3 - 1);
        int i5 = i;
        while (i4 < i5 && iArr[i5 - 1] == i2) {
            i5--;
        }
        return i - i5;
    }

    private static boolean isStartOfSomeFastBlock(int i, int[] iArr, int i2) {
        for (int i3 = 0; i3 < i2; i3 += 4) {
            if (iArr[i3] == i) {
                return true;
            }
        }
        return false;
    }

    private int findHighStart() {
        int i = this.highStart >> 4;
        while (true) {
            if (i <= 0) {
                return 0;
            }
            int i2 = i - 1;
            if (this.flags[i2] == 0) {
                if (this.index[i2] != this.highValue) {
                    return i << 4;
                }
                i = i2;
            } else {
                int i3 = this.index[i2];
                for (int i4 = 0; i4 != 16; i4++) {
                    if (this.data[i3 + i4] != this.highValue) {
                        return i << 4;
                    }
                }
                i = i2;
            }
        }
    }

    private static final class AllSameBlocks {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private static final int CAPACITY = 32;
        static final int NEW_UNIQUE = -1;
        static final int OVERFLOW = -2;
        private int length;
        private int[] indexes = new int[32];
        private int[] values = new int[32];
        private int[] refCounts = new int[32];
        private int mostRecent = -1;

        AllSameBlocks() {
        }

        int findOrAdd(int i, int i2, int i3) {
            int i4 = this.mostRecent;
            if (i4 >= 0 && this.values[i4] == i3) {
                int[] iArr = this.refCounts;
                iArr[i4] = iArr[i4] + i2;
                return this.indexes[i4];
            }
            int i5 = 0;
            while (true) {
                int i6 = this.length;
                if (i5 >= i6) {
                    if (i6 == 32) {
                        return -2;
                    }
                    this.mostRecent = i6;
                    this.indexes[i6] = i;
                    this.values[i6] = i3;
                    int[] iArr2 = this.refCounts;
                    this.length = i6 + 1;
                    iArr2[i6] = i2;
                    return -1;
                }
                if (this.values[i5] == i3) {
                    this.mostRecent = i5;
                    int[] iArr3 = this.refCounts;
                    iArr3[i5] = iArr3[i5] + i2;
                    return this.indexes[i5];
                }
                i5++;
            }
        }

        void add(int i, int i2, int i3) {
            int i4 = -1;
            int i5 = MutableCodePointTrie.I_LIMIT;
            for (int i6 = 0; i6 < this.length; i6++) {
                int i7 = this.refCounts[i6];
                if (i7 < i5) {
                    i4 = i6;
                    i5 = i7;
                }
            }
            this.mostRecent = i4;
            this.indexes[i4] = i;
            this.values[i4] = i3;
            this.refCounts[i4] = i2;
        }

        int findMostUsed() {
            if (this.length == 0) {
                return -1;
            }
            int i = -1;
            int i2 = 0;
            for (int i3 = 0; i3 < this.length; i3++) {
                int i4 = this.refCounts[i3];
                if (i4 > i2) {
                    i = i3;
                    i2 = i4;
                }
            }
            return this.indexes[i];
        }
    }

    private static final class MixedBlocks {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private int blockLength;
        private int length;
        private int mask;
        private int shift;
        private int[] table;

        private MixedBlocks() {
        }

        /* synthetic */ MixedBlocks(AnonymousClass1 anonymousClass1) {
            this();
        }

        void init(int i, int i2) {
            int i3;
            int i4 = (i - i2) + 1;
            if (i4 <= 4095) {
                this.shift = 12;
                this.mask = 4095;
                i3 = 6007;
            } else if (i4 <= 32767) {
                this.shift = 15;
                this.mask = 32767;
                i3 = 50021;
            } else if (i4 <= 131071) {
                this.shift = 17;
                this.mask = 131071;
                i3 = 200003;
            } else {
                this.shift = 21;
                this.mask = DictionaryData.TRANSFORM_OFFSET_MASK;
                i3 = 1500007;
            }
            int[] iArr = this.table;
            if (iArr == null || i3 > iArr.length) {
                this.table = new int[i3];
            } else {
                Arrays.fill(iArr, 0, i3, 0);
            }
            this.length = i3;
            this.blockLength = i2;
        }

        void extend(int[] iArr, int i, int i2, int i3) {
            int i4 = this.blockLength;
            int i5 = i2 - i4;
            if (i5 >= i) {
                i = i5 + 1;
            }
            int i6 = i3 - i4;
            for (int i7 = i; i7 <= i6; i7++) {
                addEntry(iArr, null, i7, makeHashCode(iArr, i7), i7);
            }
        }

        void extend(char[] cArr, int i, int i2, int i3) {
            int i4 = this.blockLength;
            int i5 = i2 - i4;
            if (i5 >= i) {
                i = i5 + 1;
            }
            int i6 = i3 - i4;
            for (int i7 = i; i7 <= i6; i7++) {
                addEntry(null, cArr, i7, makeHashCode(cArr, i7), i7);
            }
        }

        int findBlock(int[] iArr, int[] iArr2, int i) {
            int iFindEntry = findEntry(iArr, null, iArr2, null, i, makeHashCode(iArr2, i));
            if (iFindEntry >= 0) {
                return (this.table[iFindEntry] & this.mask) - 1;
            }
            return -1;
        }

        int findBlock(char[] cArr, int[] iArr, int i) {
            int iFindEntry = findEntry(null, cArr, iArr, null, i, makeHashCode(iArr, i));
            if (iFindEntry >= 0) {
                return (this.table[iFindEntry] & this.mask) - 1;
            }
            return -1;
        }

        int findBlock(char[] cArr, char[] cArr2, int i) {
            int iFindEntry = findEntry(null, cArr, null, cArr2, i, makeHashCode(cArr2, i));
            if (iFindEntry >= 0) {
                return (this.table[iFindEntry] & this.mask) - 1;
            }
            return -1;
        }

        int findAllSameBlock(int[] iArr, int i) {
            int iFindEntry = findEntry(iArr, i, makeHashCode(i));
            if (iFindEntry >= 0) {
                return (this.table[iFindEntry] & this.mask) - 1;
            }
            return -1;
        }

        private int makeHashCode(int[] iArr, int i) {
            int i2 = this.blockLength + i;
            int i3 = i + 1;
            int i4 = iArr[i];
            while (true) {
                int i5 = i3 + 1;
                i4 = (i4 * 37) + iArr[i3];
                if (i5 >= i2) {
                    return i4;
                }
                i3 = i5;
            }
        }

        private int makeHashCode(char[] cArr, int i) {
            int i2 = this.blockLength + i;
            int i3 = i + 1;
            int i4 = cArr[i];
            while (true) {
                int i5 = i3 + 1;
                int i6 = (i4 * 37) + cArr[i3];
                if (i5 >= i2) {
                    return i6;
                }
                i3 = i5;
                i4 = i6;
            }
        }

        private int makeHashCode(int i) {
            int i2 = i;
            for (int i3 = 1; i3 < this.blockLength; i3++) {
                i2 = (i2 * 37) + i;
            }
            return i2;
        }

        private void addEntry(int[] iArr, char[] cArr, int i, int i2, int i3) {
            int iFindEntry = findEntry(iArr, cArr, iArr, cArr, i, i2);
            if (iFindEntry < 0) {
                this.table[~iFindEntry] = (i2 << this.shift) | (i3 + 1);
            }
        }

        private int findEntry(int[] iArr, char[] cArr, int[] iArr2, char[] cArr2, int i, int i2) {
            int i3 = i2 << this.shift;
            int iModulo = modulo(i2, this.length - 1) + 1;
            int iNextIndex = iModulo;
            while (true) {
                int i4 = this.table[iNextIndex];
                if (i4 == 0) {
                    return ~iNextIndex;
                }
                int i5 = this.mask;
                if (((~i5) & i4) == i3) {
                    int i6 = (i4 & i5) - 1;
                    if (iArr != null) {
                        if (MutableCodePointTrie.equalBlocks(iArr, i6, iArr2, i, this.blockLength)) {
                            return iNextIndex;
                        }
                    } else if (iArr2 != null) {
                        if (MutableCodePointTrie.equalBlocks(cArr, i6, iArr2, i, this.blockLength)) {
                            return iNextIndex;
                        }
                    } else if (MutableCodePointTrie.equalBlocks(cArr, i6, cArr2, i, this.blockLength)) {
                        return iNextIndex;
                    }
                }
                iNextIndex = nextIndex(iModulo, iNextIndex);
            }
        }

        private int findEntry(int[] iArr, int i, int i2) {
            int i3 = i2 << this.shift;
            int iModulo = modulo(i2, this.length - 1) + 1;
            int iNextIndex = iModulo;
            while (true) {
                int i4 = this.table[iNextIndex];
                if (i4 == 0) {
                    return ~iNextIndex;
                }
                int i5 = this.mask;
                if (((~i5) & i4) == i3 && MutableCodePointTrie.allValuesSameAs(iArr, (i4 & i5) - 1, this.blockLength, i)) {
                    return iNextIndex;
                }
                iNextIndex = nextIndex(iModulo, iNextIndex);
            }
        }

        private int nextIndex(int i, int i2) {
            return (i2 + i) % this.length;
        }

        private int modulo(int i, int i2) {
            int i3 = i % i2;
            return i3 < 0 ? i3 + i2 : i3;
        }
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0057  */
    /* JADX WARN: Code duplicated, block: B:28:0x005f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:29:0x0061  */
    /* JADX WARN: Code duplicated, block: B:32:0x0068  */
    /* JADX WARN: Code duplicated, block: B:37:0x0078  */
    /* JADX WARN: Code duplicated, block: B:45:0x005b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:0x0074 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    private int compactWholeDataBlocks(int i, AllSameBlocks allSameBlocks) {
        int iFindOrAdd;
        int i2;
        int i3;
        int i4 = this.highStart >> 4;
        int i5 = 148;
        int i6 = 64;
        int i7 = 4;
        for (int i8 = 0; i8 < i4; i8 += i7) {
            if (i8 == i) {
                i6 = 16;
                i7 = 1;
            }
            int i9 = this.index[i8];
            if (this.flags[i8] == 1) {
                int[] iArr = this.data;
                int i10 = iArr[i9];
                if (allValuesSameAs(iArr, i9 + 1, i6 - 1, i10)) {
                    this.flags[i8] = 0;
                    this.index[i8] = i10;
                    i9 = i10;
                    iFindOrAdd = allSameBlocks.findOrAdd(i8, i7, i9);
                    if (iFindOrAdd == -2) {
                        i2 = 4;
                        i3 = 0;
                        while (true) {
                            if (i3 == i8) {
                                allSameBlocks.add(i8, i7, i9);
                                break;
                            }
                            if (i3 == i) {
                                i2 = 1;
                            }
                            if (this.flags[i3] != 0 && this.index[i3] == i9) {
                                allSameBlocks.add(i3, i2 + i7, i9);
                                iFindOrAdd = i3;
                                break;
                            }
                            i3 += i2;
                        }
                    }
                    if (iFindOrAdd >= 0) {
                        this.flags[i8] = 2;
                        this.index[i8] = iFindOrAdd;
                    }
                }
            } else {
                if (i7 > 1) {
                    int i11 = i8 + i7;
                    int i12 = i8 + 1;
                    while (true) {
                        if (i12 < i11) {
                            if (this.index[i12] == i9) {
                                i12++;
                            } else if (getDataBlock(i8) < 0) {
                                return -1;
                            }
                        } else {
                            iFindOrAdd = allSameBlocks.findOrAdd(i8, i7, i9);
                            if (iFindOrAdd == -2) {
                                i2 = 4;
                                i3 = 0;
                                while (true) {
                                    if (i3 == i8) {
                                        allSameBlocks.add(i8, i7, i9);
                                        break;
                                    }
                                    if (i3 == i) {
                                        i2 = 1;
                                    }
                                    if (this.flags[i3] != 0) {
                                    }
                                    i3 += i2;
                                }
                            }
                            if (iFindOrAdd >= 0) {
                                this.flags[i8] = 2;
                                this.index[i8] = iFindOrAdd;
                            }
                        }
                    }
                } else {
                    iFindOrAdd = allSameBlocks.findOrAdd(i8, i7, i9);
                    if (iFindOrAdd == -2) {
                        i2 = 4;
                        i3 = 0;
                        while (true) {
                            if (i3 == i8) {
                                allSameBlocks.add(i8, i7, i9);
                                break;
                            }
                            if (i3 == i) {
                                i2 = 1;
                            }
                            if (this.flags[i3] != 0) {
                            }
                            i3 += i2;
                        }
                    }
                    if (iFindOrAdd >= 0) {
                        this.flags[i8] = 2;
                        this.index[i8] = iFindOrAdd;
                    }
                }
            }
            i5 += i6;
        }
        return i5;
    }

    private int compactData(int i, int[] iArr, int i2, MixedBlocks mixedBlocks) {
        int i3;
        int i4;
        int i5 = 0;
        int i6 = 0;
        int i7 = 0;
        while (true) {
            i3 = 4;
            if (i6 >= 128) {
                break;
            }
            this.index[i7] = i6;
            i6 += 64;
            i7 += 4;
        }
        int i8 = 64;
        mixedBlocks.init(iArr.length, 64);
        mixedBlocks.extend(iArr, 0, 0, i6);
        int i9 = this.highStart >> 4;
        int i10 = 0;
        for (int i11 = 8; i11 < i9; i11 += i3) {
            if (i11 == i) {
                mixedBlocks.init(iArr.length, 16);
                mixedBlocks.extend(iArr, i5, i5, i6);
                i10 = i6;
                i8 = 16;
                i3 = 1;
            }
            byte b = this.flags[i11];
            if (b == 0) {
                int i12 = this.index[i11];
                int iFindAllSameBlock = mixedBlocks.findAllSameBlock(iArr, i12);
                while (iFindAllSameBlock >= 0 && i11 == i2 && i11 >= i && iFindAllSameBlock < i10 && isStartOfSomeFastBlock(iFindAllSameBlock, this.index, i)) {
                    iFindAllSameBlock = findAllSameBlock(iArr, iFindAllSameBlock + 1, i6, i12, i8);
                }
                if (iFindAllSameBlock >= 0) {
                    this.index[i11] = iFindAllSameBlock;
                } else {
                    int allSameOverlap = getAllSameOverlap(iArr, i6, i12, i8);
                    this.index[i11] = i6 - allSameOverlap;
                    i4 = i6;
                    while (allSameOverlap < i8) {
                        iArr[i4] = i12;
                        allSameOverlap++;
                        i4++;
                    }
                    mixedBlocks.extend(iArr, i5, i6, i4);
                    i6 = i4;
                }
            } else if (b == 1) {
                int i13 = this.index[i11];
                int iFindBlock = mixedBlocks.findBlock(iArr, this.data, i13);
                if (iFindBlock >= 0) {
                    this.index[i11] = iFindBlock;
                } else {
                    int overlap = getOverlap(iArr, i6, this.data, i13, i8);
                    this.index[i11] = i6 - overlap;
                    i4 = i6;
                    while (overlap < i8) {
                        iArr[i4] = this.data[overlap + i13];
                        i4++;
                        overlap++;
                        i5 = 0;
                    }
                    mixedBlocks.extend(iArr, i5, i6, i4);
                    i6 = i4;
                }
            } else {
                int[] iArr2 = this.index;
                iArr2[i11] = iArr2[iArr2[i11]];
            }
        }
        return i6;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private int compactIndex(int i, MixedBlocks mixedBlocks) {
        byte b;
        int i2;
        byte b2;
        int iFindSameBlock;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        char[] cArr;
        int i8;
        int overlap;
        int iFindBlock;
        int i9;
        int i10;
        int overlap2;
        int[] iArr;
        byte b3;
        int i11;
        int i12;
        int i13 = i >> 2;
        if ((this.highStart >> 6) <= i13) {
            this.index3NullOffset = 32767;
            return i13;
        }
        char[] cArr2 = new char[i13];
        byte b4 = 0;
        int i14 = -1;
        int i15 = 0;
        int i16 = 0;
        while (true) {
            b = 1;
            if (i15 >= i) {
                break;
            }
            int i17 = this.index[i15];
            cArr2[i16] = (char) i17;
            if (i17 != this.dataNullOffset) {
                i14 = -1;
            } else if (i14 < 0) {
                i14 = i16;
            } else if (this.index3NullOffset < 0 && (i16 - i14) + 1 == 32) {
                this.index3NullOffset = i14;
            }
            int i18 = i15 + 4;
            while (true) {
                i15++;
                if (i15 < i18) {
                    i17 += 16;
                    this.index[i15] = i17;
                }
            }
            i16++;
        }
        mixedBlocks.init(i13, 32);
        mixedBlocks.extend(cArr2, 0, 0, i13);
        int i19 = this.index3NullOffset;
        int i20 = i < 4096 ? 0 : 4096;
        int i21 = this.highStart >> 4;
        int i22 = 0;
        byte b5 = 0;
        int i23 = i20;
        while (true) {
            i2 = 65535;
            b2 = b4;
            if (i23 >= i21) {
                break;
            }
            int i24 = i23 + 32;
            int i25 = i23;
            byte b6 = b;
            int i26 = b2;
            while (true) {
                iArr = this.index;
                int i27 = iArr[i25];
                b3 = b;
                i11 = i26 | i27;
                if (i27 != this.dataNullOffset) {
                    b6 = b2;
                }
                i12 = i25 + 1;
                if (i12 >= i24) {
                    break;
                }
                i25 = i12;
                i26 = i11;
                b = b3;
            }
            if (b6 != 0) {
                this.flags[i23] = b2;
                if (i19 < 0) {
                    if (i11 <= 65535) {
                        i22 += 32;
                    } else {
                        i22 += 36;
                        b5 = b3;
                    }
                    i19 = b2;
                }
            } else if (i11 <= 65535) {
                int iFindBlock2 = mixedBlocks.findBlock(cArr2, iArr, i23);
                if (iFindBlock2 >= 0) {
                    this.flags[i23] = b3;
                    this.index[i23] = iFindBlock2;
                } else {
                    this.flags[i23] = 2;
                    i22 += 32;
                }
            } else {
                this.flags[i23] = 3;
                i22 += 36;
                b5 = b3;
            }
            i23 = i12;
            b4 = b2;
            b = b3;
        }
        byte b7 = b;
        byte b8 = 2;
        int i28 = (i21 - i20) >> 5;
        int i29 = ((i28 + 31) >> 5) + i13;
        int i30 = i22 + i29 + i28 + 1;
        this.index16 = Arrays.copyOf(cArr2, i30);
        mixedBlocks.init(i30, 32);
        MixedBlocks mixedBlocks2 = null;
        Object[] objArr = 0;
        if (b5 != 0) {
            MixedBlocks mixedBlocks3 = new MixedBlocks(objArr == true ? 1 : 0);
            mixedBlocks3.init(i30, 36);
            mixedBlocks2 = mixedBlocks3;
        }
        char[] cArr3 = new char[i28];
        int i31 = this.index3NullOffset;
        int i32 = i29;
        int i33 = b2;
        while (i20 < i21) {
            byte b9 = this.flags[i20];
            if (b9 == 0 && i31 < 0) {
                b9 = this.dataNullOffset <= i2 ? b8 : (byte) 3;
                i31 = b2;
            }
            if (b9 == 0) {
                iFindBlock = this.index3NullOffset;
            } else {
                if (b9 == b7) {
                    iFindBlock = this.index[i20];
                } else if (b9 == b8) {
                    iFindBlock = mixedBlocks.findBlock(this.index16, this.index, i20);
                    if (iFindBlock >= 0) {
                        i6 = i21;
                    } else {
                        if (i32 == i29) {
                            overlap2 = b2;
                            i10 = 32;
                        } else {
                            i10 = 32;
                            overlap2 = getOverlap(this.index16, i32, this.index, i20, 32);
                        }
                        int i34 = i32 - overlap2;
                        int i35 = i32;
                        while (overlap2 < i10) {
                            this.index16[i35] = (char) this.index[overlap2 + i20];
                            i35++;
                            i21 = i21;
                            overlap2++;
                            i10 = 32;
                        }
                        i6 = i21;
                        mixedBlocks.extend(this.index16, i29, i32, i35);
                        if (b5 != 0) {
                            mixedBlocks2.extend(this.index16, i29, i32, i35);
                        }
                        i32 = i35;
                        iFindBlock = i34;
                    }
                    i7 = i13;
                    b8 = 2;
                } else {
                    i6 = i21;
                    int i36 = i20 + 32;
                    int i37 = i20;
                    int i38 = i32;
                    while (true) {
                        int i39 = i38 + 1;
                        int[] iArr2 = this.index;
                        i7 = i13;
                        int i40 = iArr2[i37];
                        b8 = 2;
                        int i41 = (i40 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) >> 2;
                        int i42 = i38;
                        cArr = this.index16;
                        cArr[i39] = (char) i40;
                        int i43 = iArr2[i37 + 1];
                        int i44 = i41 | ((i43 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) >> 4);
                        cArr[i42 + 2] = (char) i43;
                        int i45 = iArr2[i37 + 2];
                        int i46 = i44 | ((i45 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) >> 6);
                        cArr[i42 + 3] = (char) i45;
                        int i47 = iArr2[i37 + 3];
                        int i48 = i46 | ((i47 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) >> 8);
                        cArr[i42 + 4] = (char) i47;
                        int i49 = iArr2[i37 + 4];
                        int i50 = i48 | ((i49 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) >> 10);
                        cArr[i42 + 5] = (char) i49;
                        int i51 = iArr2[i37 + 5];
                        int i52 = i50 | ((i51 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) >> 12);
                        cArr[i42 + 6] = (char) i51;
                        int i53 = i37 + 7;
                        int i54 = iArr2[i37 + 6];
                        int i55 = i52 | ((i54 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) >> 14);
                        cArr[i42 + 7] = (char) i54;
                        i37 += 8;
                        int i56 = iArr2[i53];
                        int i57 = i55 | ((i56 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) >> 16);
                        int i58 = i42 + 9;
                        cArr[i42 + 8] = (char) i56;
                        cArr[i42] = (char) i57;
                        if (i37 >= i36) {
                            break;
                        }
                        i38 = i58;
                        i13 = i7;
                    }
                    int iFindBlock3 = mixedBlocks2.findBlock(cArr, cArr, i32);
                    if (iFindBlock3 >= 0) {
                        iFindBlock = iFindBlock3 | 32768;
                    } else {
                        if (i32 == i29) {
                            overlap = b2;
                            i8 = 36;
                        } else {
                            char[] cArr4 = this.index16;
                            i8 = 36;
                            overlap = getOverlap(cArr4, i32, cArr4, i32, 36);
                        }
                        iFindBlock = (i32 - overlap) | 32768;
                        if (overlap > 0) {
                            i9 = i32;
                            while (overlap < i8) {
                                char[] cArr5 = this.index16;
                                cArr5[i9] = cArr5[overlap + i32];
                                i9++;
                                overlap++;
                            }
                        } else {
                            i9 = i32 + 36;
                        }
                        mixedBlocks.extend(this.index16, i29, i32, i9);
                        if (b5 != 0) {
                            mixedBlocks2.extend(this.index16, i29, i32, i9);
                        }
                        i32 = i9;
                    }
                }
                if (this.index3NullOffset >= 0 && i31 >= 0) {
                    this.index3NullOffset = iFindBlock;
                }
                cArr3[i33] = (char) iFindBlock;
                i20 += 32;
                i33++;
                i21 = i6;
                i13 = i7;
                i2 = 65535;
                b7 = 1;
            }
            i6 = i21;
            i7 = i13;
            if (this.index3NullOffset >= 0) {
            }
            cArr3[i33] = (char) iFindBlock;
            i20 += 32;
            i33++;
            i21 = i6;
            i13 = i7;
            i2 = 65535;
            b7 = 1;
        }
        int i59 = i13;
        if (this.index3NullOffset < 0) {
            this.index3NullOffset = 32767;
        }
        if (i32 >= 32799) {
            throw new IndexOutOfBoundsException("The trie data exceeds limitations of the data structure.");
        }
        int i60 = b2;
        int i61 = i59;
        int i62 = i32;
        int i63 = 32;
        while (i60 < i33) {
            int i64 = i33 - i60;
            if (i64 >= i63) {
                iFindSameBlock = mixedBlocks.findBlock(this.index16, cArr3, i60);
                int i65 = i29;
                i4 = i60;
                i3 = i65;
                i5 = i63;
            } else {
                int i66 = i60;
                int i67 = i29;
                iFindSameBlock = findSameBlock(this.index16, i67, i62, cArr3, i66, i64);
                i3 = i67;
                i4 = i66;
                i5 = i64;
            }
            int i68 = i62;
            if (iFindSameBlock >= 0) {
                i62 = i68;
            } else {
                int overlap3 = i68 == i3 ? b2 : getOverlap(this.index16, i68, cArr3, i4, i5);
                int i69 = i68 - overlap3;
                int i70 = i68;
                while (overlap3 < i5) {
                    this.index16[i70] = cArr3[overlap3 + i4];
                    overlap3++;
                    i70++;
                }
                mixedBlocks.extend(this.index16, i3, i68, i70);
                iFindSameBlock = i69;
                i62 = i70;
            }
            int i71 = i61 + 1;
            this.index16[i61] = (char) iFindSameBlock;
            int i72 = i4 + i5;
            i29 = i3;
            i60 = i72;
            i63 = i5;
            i61 = i71;
        }
        return i62;
    }

    private int compactTrie(int i) {
        this.highValue = get(1114111);
        int iFindHighStart = (findHighStart() + 511) & (-512);
        if (iFindHighStart == 1114112) {
            this.highValue = this.initialValue;
        }
        int i2 = i << 4;
        if (iFindHighStart < i2) {
            for (int i3 = iFindHighStart >> 4; i3 < i; i3++) {
                this.flags[i3] = 0;
                this.index[i3] = this.highValue;
            }
            this.highStart = i2;
        } else {
            this.highStart = iFindHighStart;
        }
        int[] iArr = new int[128];
        for (int i4 = 0; i4 < 128; i4++) {
            iArr[i4] = get(i4);
        }
        AllSameBlocks allSameBlocks = new AllSameBlocks();
        int[] iArrCopyOf = Arrays.copyOf(iArr, compactWholeDataBlocks(i, allSameBlocks));
        int iFindMostUsed = allSameBlocks.findMostUsed();
        MixedBlocks mixedBlocks = new MixedBlocks(null);
        int iCompactData = compactData(i, iArrCopyOf, iFindMostUsed, mixedBlocks);
        this.data = iArrCopyOf;
        this.dataLength = iCompactData;
        if (iCompactData > 262159) {
            throw new IndexOutOfBoundsException("The trie data exceeds limitations of the data structure.");
        }
        if (iFindMostUsed >= 0) {
            int i5 = this.index[iFindMostUsed];
            this.dataNullOffset = i5;
            this.initialValue = iArrCopyOf[i5];
        } else {
            this.dataNullOffset = 1048575;
        }
        int iCompactIndex = compactIndex(i, mixedBlocks);
        this.highStart = iFindHighStart;
        return iCompactIndex;
    }

    /* JADX INFO: renamed from: com.ibm.icu.util.MutableCodePointTrie$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth;

        static {
            int[] iArr = new int[CodePointTrie.ValueWidth.values().length];
            $SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth = iArr;
            try {
                iArr[CodePointTrie.ValueWidth.BITS_32.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth[CodePointTrie.ValueWidth.BITS_16.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth[CodePointTrie.ValueWidth.BITS_8.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:46:0x00c6 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:47:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:49:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:51:0x00dd A[LOOP:3: B:50:0x00db->B:51:0x00dd, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:98:? A[SYNTHETIC] */
    private CodePointTrie build(CodePointTrie.Type type, CodePointTrie.ValueWidth valueWidth) {
        int[] iArr;
        char[] cArrCopyOf;
        int i = AnonymousClass1.$SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth[valueWidth.ordinal()];
        if (i != 1) {
            if (i == 2) {
                maskValues(65535);
            } else if (i == 3) {
                maskValues(255);
            } else {
                throw new IllegalArgumentException();
            }
        }
        int i2 = type == CodePointTrie.Type.FAST ? 65536 : 4096;
        int iCompactTrie = compactTrie(i2 >> 4);
        if (valueWidth == CodePointTrie.ValueWidth.BITS_32 && (iCompactTrie & 1) != 0) {
            this.index16[iCompactTrie] = 65518;
            iCompactTrie++;
        }
        int i3 = iCompactTrie * 2;
        if (valueWidth == CodePointTrie.ValueWidth.BITS_16) {
            int i4 = this.dataLength;
            if (((iCompactTrie ^ i4) & 1) != 0) {
                int[] iArr2 = this.data;
                this.dataLength = i4 + 1;
                iArr2[i4] = this.errorValue;
            }
            int[] iArr3 = this.data;
            int i5 = this.dataLength;
            int i6 = iArr3[i5 - 1];
            int i7 = this.errorValue;
            if (i6 != i7 || iArr3[i5 - 2] != this.highValue) {
                int i8 = i5 + 1;
                this.dataLength = i8;
                iArr3[i5] = this.highValue;
                this.dataLength = i5 + 2;
                iArr3[i8] = i7;
            }
        } else if (valueWidth == CodePointTrie.ValueWidth.BITS_32) {
            int[] iArr4 = this.data;
            int i9 = this.dataLength;
            int i10 = iArr4[i9 - 1];
            int i11 = this.errorValue;
            if (i10 != i11 || iArr4[i9 - 2] != this.highValue) {
                int i12 = iArr4[i9 - 1];
                int i13 = this.highValue;
                if (i12 != i13) {
                    this.dataLength = i9 + 1;
                    iArr4[i9] = i13;
                }
                int i14 = this.dataLength;
                this.dataLength = i14 + 1;
                iArr4[i14] = i11;
            }
        } else {
            int i15 = this.dataLength;
            int i16 = (i3 + i15) & 3;
            if (i16 == 0) {
                int[] iArr5 = this.data;
                if (iArr5[i15 - 1] != this.errorValue || iArr5[i15 - 2] != this.highValue) {
                    if (i16 == 3) {
                        iArr = this.data;
                        if (iArr[i15 - 1] == this.highValue) {
                            this.dataLength = i15 + 1;
                            iArr[i15] = this.errorValue;
                        } else {
                            while (i16 != 2) {
                                int[] iArr6 = this.data;
                                int i17 = this.dataLength;
                                this.dataLength = i17 + 1;
                                iArr6[i17] = this.highValue;
                                i16 = (i16 + 1) & 3;
                            }
                            int[] iArr7 = this.data;
                            int i18 = this.dataLength;
                            int i19 = i18 + 1;
                            this.dataLength = i19;
                            iArr7[i18] = this.highValue;
                            this.dataLength = i18 + 2;
                            iArr7[i19] = this.errorValue;
                        }
                    } else {
                        while (i16 != 2) {
                            int[] iArr8 = this.data;
                            int i110 = this.dataLength;
                            this.dataLength = i110 + 1;
                            iArr8[i110] = this.highValue;
                            i16 = (i16 + 1) & 3;
                        }
                        int[] iArr9 = this.data;
                        int i111 = this.dataLength;
                        int i112 = i111 + 1;
                        this.dataLength = i112;
                        iArr9[i111] = this.highValue;
                        this.dataLength = i111 + 2;
                        iArr9[i112] = this.errorValue;
                    }
                }
            } else if (i16 == 3) {
                iArr = this.data;
                if (iArr[i15 - 1] == this.highValue) {
                    this.dataLength = i15 + 1;
                    iArr[i15] = this.errorValue;
                } else {
                    while (i16 != 2) {
                        int[] iArr10 = this.data;
                        int i113 = this.dataLength;
                        this.dataLength = i113 + 1;
                        iArr10[i113] = this.highValue;
                        i16 = (i16 + 1) & 3;
                    }
                    int[] iArr11 = this.data;
                    int i114 = this.dataLength;
                    int i115 = i114 + 1;
                    this.dataLength = i115;
                    iArr11[i114] = this.highValue;
                    this.dataLength = i114 + 2;
                    iArr11[i115] = this.errorValue;
                }
            } else {
                while (i16 != 2) {
                    int[] iArr12 = this.data;
                    int i116 = this.dataLength;
                    this.dataLength = i116 + 1;
                    iArr12[i116] = this.highValue;
                    i16 = (i16 + 1) & 3;
                }
                int[] iArr13 = this.data;
                int i117 = this.dataLength;
                int i118 = i117 + 1;
                this.dataLength = i118;
                iArr13[i117] = this.highValue;
                this.dataLength = i117 + 2;
                iArr13[i118] = this.errorValue;
            }
        }
        int i20 = 0;
        if (this.highStart <= i2) {
            cArrCopyOf = new char[iCompactTrie];
            int i21 = 0;
            for (int i22 = 0; i22 < iCompactTrie; i22++) {
                cArrCopyOf[i22] = (char) this.index[i21];
                i21 += 4;
            }
        } else {
            cArrCopyOf = this.index16;
            if (iCompactTrie == cArrCopyOf.length) {
                this.index16 = null;
            } else {
                cArrCopyOf = Arrays.copyOf(cArrCopyOf, iCompactTrie);
            }
        }
        char[] cArr = cArrCopyOf;
        int i23 = AnonymousClass1.$SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth[valueWidth.ordinal()];
        if (i23 == 1) {
            int[] iArrCopyOf = Arrays.copyOf(this.data, this.dataLength);
            return type == CodePointTrie.Type.FAST ? new CodePointTrie.Fast32(cArr, iArrCopyOf, this.highStart, this.index3NullOffset, this.dataNullOffset) : new CodePointTrie.Small32(cArr, iArrCopyOf, this.highStart, this.index3NullOffset, this.dataNullOffset);
        }
        if (i23 == 2) {
            char[] cArr2 = new char[this.dataLength];
            while (i20 < this.dataLength) {
                cArr2[i20] = (char) this.data[i20];
                i20++;
            }
            return type == CodePointTrie.Type.FAST ? new CodePointTrie.Fast16(cArr, cArr2, this.highStart, this.index3NullOffset, this.dataNullOffset) : new CodePointTrie.Small16(cArr, cArr2, this.highStart, this.index3NullOffset, this.dataNullOffset);
        }
        if (i23 == 3) {
            byte[] bArr = new byte[this.dataLength];
            while (i20 < this.dataLength) {
                bArr[i20] = (byte) this.data[i20];
                i20++;
            }
            return type == CodePointTrie.Type.FAST ? new CodePointTrie.Fast8(cArr, bArr, this.highStart, this.index3NullOffset, this.dataNullOffset) : new CodePointTrie.Small8(cArr, bArr, this.highStart, this.index3NullOffset, this.dataNullOffset);
        }
        throw new IllegalArgumentException();
    }
}
