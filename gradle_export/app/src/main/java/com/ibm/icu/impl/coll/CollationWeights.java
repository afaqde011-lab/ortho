package com.ibm.icu.impl.coll;

import java.util.Arrays;
import okhttp3.internal.ws.WebSocketProtocol;

/* JADX INFO: loaded from: classes4.dex */
public final class CollationWeights {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private int middleLength;
    private int rangeCount;
    private int rangeIndex;
    private int[] minBytes = new int[5];
    private int[] maxBytes = new int[5];
    private WeightRange[] ranges = new WeightRange[7];

    private static long decWeightTrail(long j, int i) {
        return j - (1 << ((4 - i) * 8));
    }

    private static int getWeightTrail(long j, int i) {
        return ((int) (j >> ((4 - i) * 8))) & 255;
    }

    private static long incWeightTrail(long j, int i) {
        return j + (1 << ((4 - i) * 8));
    }

    public static int lengthOfWeight(long j) {
        if ((16777215 & j) == 0) {
            return 1;
        }
        if ((WebSocketProtocol.PAYLOAD_SHORT_MAX & j) == 0) {
            return 2;
        }
        return (j & 255) == 0 ? 3 : 4;
    }

    private static long setWeightByte(long j, int i, int i2) {
        int i3 = i * 8;
        int i4 = 32 - i3;
        return (j & ((i3 < 32 ? 4294967295 >> i3 : 0L) | (CollationRootElements.PRIMARY_SENTINEL << i4))) | (((long) i2) << i4);
    }

    private static long setWeightTrail(long j, int i, int i2) {
        int i3 = (4 - i) * 8;
        return (j & (CollationRootElements.PRIMARY_SENTINEL << i3)) | (((long) i2) << i3);
    }

    private static long truncateWeight(long j, int i) {
        return j & (4294967295 << ((4 - i) * 8));
    }

    public void initForPrimary(boolean z) {
        this.middleLength = 1;
        int[] iArr = this.minBytes;
        iArr[1] = 3;
        int[] iArr2 = this.maxBytes;
        iArr2[1] = 255;
        if (z) {
            iArr[2] = 4;
            iArr2[2] = 254;
        } else {
            iArr[2] = 2;
            iArr2[2] = 255;
        }
        iArr[3] = 2;
        iArr2[3] = 255;
        iArr[4] = 2;
        iArr2[4] = 255;
    }

    public void initForSecondary() {
        this.middleLength = 3;
        int[] iArr = this.minBytes;
        iArr[1] = 0;
        int[] iArr2 = this.maxBytes;
        iArr2[1] = 0;
        iArr[2] = 0;
        iArr2[2] = 0;
        iArr[3] = 2;
        iArr2[3] = 255;
        iArr[4] = 2;
        iArr2[4] = 255;
    }

    public void initForTertiary() {
        this.middleLength = 3;
        int[] iArr = this.minBytes;
        iArr[1] = 0;
        int[] iArr2 = this.maxBytes;
        iArr2[1] = 0;
        iArr[2] = 0;
        iArr2[2] = 0;
        iArr[3] = 2;
        iArr2[3] = 63;
        iArr[4] = 2;
        iArr2[4] = 63;
    }

    public boolean allocWeights(long j, long j2, int i) {
        if (!getWeightRanges(j, j2)) {
            return false;
        }
        while (true) {
            int i2 = this.ranges[0].length;
            if (allocWeightsInShortRanges(i, i2)) {
                break;
            }
            if (i2 == 4) {
                return false;
            }
            if (allocWeightsInMinLengthRanges(i, i2)) {
                break;
            }
            for (int i3 = 0; i3 < this.rangeCount && this.ranges[i3].length == i2; i3++) {
                lengthenRange(this.ranges[i3]);
            }
        }
        this.rangeIndex = 0;
        int i4 = this.rangeCount;
        WeightRange[] weightRangeArr = this.ranges;
        if (i4 >= weightRangeArr.length) {
            return true;
        }
        weightRangeArr[i4] = null;
        return true;
    }

    public long nextWeight() {
        int i = this.rangeIndex;
        if (i >= this.rangeCount) {
            return 4294967295L;
        }
        WeightRange weightRange = this.ranges[i];
        long j = weightRange.start;
        int i2 = weightRange.count - 1;
        weightRange.count = i2;
        if (i2 == 0) {
            this.rangeIndex++;
            return j;
        }
        weightRange.start = incWeight(j, weightRange.length);
        return j;
    }

    private static final class WeightRange implements Comparable<WeightRange> {
        int count;
        long end;
        int length;
        long start;

        private WeightRange() {
        }

        @Override // java.lang.Comparable
        public int compareTo(WeightRange weightRange) {
            long j = this.start;
            long j2 = weightRange.start;
            if (j < j2) {
                return -1;
            }
            return j > j2 ? 1 : 0;
        }
    }

    private static int getWeightByte(long j, int i) {
        return getWeightTrail(j, i);
    }

    private int countBytes(int i) {
        return (this.maxBytes[i] - this.minBytes[i]) + 1;
    }

    private long incWeight(long j, int i) {
        while (true) {
            int weightByte = getWeightByte(j, i);
            if (weightByte < this.maxBytes[i]) {
                return setWeightByte(j, i, weightByte + 1);
            }
            j = setWeightByte(j, i, this.minBytes[i]);
            i--;
        }
    }

    private long incWeightByOffset(long j, int i, int i2) {
        while (true) {
            int weightByte = i2 + getWeightByte(j, i);
            if (weightByte <= this.maxBytes[i]) {
                return setWeightByte(j, i, weightByte);
            }
            int i3 = this.minBytes[i];
            int i4 = weightByte - i3;
            j = setWeightByte(j, i, i3 + (i4 % countBytes(i)));
            i2 = i4 / countBytes(i);
            i--;
        }
    }

    private void lengthenRange(WeightRange weightRange) {
        int i = weightRange.length + 1;
        weightRange.start = setWeightTrail(weightRange.start, i, this.minBytes[i]);
        weightRange.end = setWeightTrail(weightRange.end, i, this.maxBytes[i]);
        weightRange.count *= countBytes(i);
        weightRange.length = i;
    }

    private boolean getWeightRanges(long j, long j2) {
        int i;
        int i2;
        int iLengthOfWeight = lengthOfWeight(j);
        int iLengthOfWeight2 = lengthOfWeight(j2);
        if (j >= j2) {
            return false;
        }
        if (iLengthOfWeight < iLengthOfWeight2 && j == truncateWeight(j2, iLengthOfWeight)) {
            return false;
        }
        WeightRange[] weightRangeArr = new WeightRange[5];
        WeightRange weightRange = new WeightRange();
        WeightRange[] weightRangeArr2 = new WeightRange[5];
        while (true) {
            i = this.middleLength;
            if (iLengthOfWeight <= i) {
                break;
            }
            int weightTrail = getWeightTrail(j, iLengthOfWeight);
            if (weightTrail < this.maxBytes[iLengthOfWeight]) {
                WeightRange weightRange2 = new WeightRange();
                weightRangeArr[iLengthOfWeight] = weightRange2;
                weightRange2.start = incWeightTrail(j, iLengthOfWeight);
                weightRangeArr[iLengthOfWeight].end = setWeightTrail(j, iLengthOfWeight, this.maxBytes[iLengthOfWeight]);
                weightRangeArr[iLengthOfWeight].length = iLengthOfWeight;
                weightRangeArr[iLengthOfWeight].count = this.maxBytes[iLengthOfWeight] - weightTrail;
            }
            j = truncateWeight(j, iLengthOfWeight - 1);
            iLengthOfWeight--;
        }
        if (j < 4278190080L) {
            weightRange.start = incWeightTrail(j, i);
        } else {
            weightRange.start = 4294967295L;
        }
        while (true) {
            i2 = this.middleLength;
            if (iLengthOfWeight2 <= i2) {
                break;
            }
            int weightTrail2 = getWeightTrail(j2, iLengthOfWeight2);
            if (weightTrail2 > this.minBytes[iLengthOfWeight2]) {
                WeightRange weightRange3 = new WeightRange();
                weightRangeArr2[iLengthOfWeight2] = weightRange3;
                weightRange3.start = setWeightTrail(j2, iLengthOfWeight2, this.minBytes[iLengthOfWeight2]);
                weightRangeArr2[iLengthOfWeight2].end = decWeightTrail(j2, iLengthOfWeight2);
                weightRangeArr2[iLengthOfWeight2].length = iLengthOfWeight2;
                weightRangeArr2[iLengthOfWeight2].count = weightTrail2 - this.minBytes[iLengthOfWeight2];
            }
            j2 = truncateWeight(j2, iLengthOfWeight2 - 1);
            iLengthOfWeight2--;
        }
        weightRange.end = decWeightTrail(j2, i2);
        weightRange.length = this.middleLength;
        if (weightRange.end >= weightRange.start) {
            weightRange.count = ((int) ((weightRange.end - weightRange.start) >> ((4 - this.middleLength) * 8))) + 1;
        } else {
            int i3 = 4;
            while (true) {
                if (i3 > this.middleLength) {
                    WeightRange weightRange4 = weightRangeArr[i3];
                    if (weightRange4 != null && weightRangeArr2[i3] != null && weightRange4.count > 0 && weightRangeArr2[i3].count > 0) {
                        long j3 = weightRangeArr[i3].end;
                        long j4 = weightRangeArr2[i3].start;
                        if (j3 > j4) {
                            weightRangeArr[i3].end = weightRangeArr2[i3].end;
                            WeightRange weightRange5 = weightRangeArr[i3];
                            weightRange5.count = (getWeightTrail(weightRange5.end, i3) - getWeightTrail(weightRangeArr[i3].start, i3)) + 1;
                        } else if (j3 != j4 && incWeight(j3, i3) == j4) {
                            weightRangeArr[i3].end = weightRangeArr2[i3].end;
                            weightRangeArr[i3].count += weightRangeArr2[i3].count;
                        }
                        weightRangeArr2[i3].count = 0;
                        while (true) {
                            i3--;
                            if (i3 <= this.middleLength) {
                                break;
                            }
                            weightRangeArr2[i3] = null;
                            weightRangeArr[i3] = null;
                        }
                    }
                    i3--;
                }
            }
        }
        this.rangeCount = 0;
        if (weightRange.count > 0) {
            this.ranges[0] = weightRange;
            this.rangeCount = 1;
        }
        for (int i4 = this.middleLength + 1; i4 <= 4; i4++) {
            WeightRange weightRange6 = weightRangeArr2[i4];
            if (weightRange6 != null && weightRange6.count > 0) {
                WeightRange[] weightRangeArr3 = this.ranges;
                int i5 = this.rangeCount;
                this.rangeCount = i5 + 1;
                weightRangeArr3[i5] = weightRangeArr2[i4];
            }
            WeightRange weightRange7 = weightRangeArr[i4];
            if (weightRange7 != null && weightRange7.count > 0) {
                WeightRange[] weightRangeArr4 = this.ranges;
                int i6 = this.rangeCount;
                this.rangeCount = i6 + 1;
                weightRangeArr4[i6] = weightRangeArr[i4];
            }
        }
        return this.rangeCount > 0;
    }

    private boolean allocWeightsInShortRanges(int i, int i2) {
        for (int i3 = 0; i3 < this.rangeCount && this.ranges[i3].length <= i2 + 1; i3++) {
            if (i <= this.ranges[i3].count) {
                if (this.ranges[i3].length > i2) {
                    this.ranges[i3].count = i;
                }
                int i4 = i3 + 1;
                this.rangeCount = i4;
                if (i4 > 1) {
                    Arrays.sort(this.ranges, 0, i4);
                }
                return true;
            }
            i -= this.ranges[i3].count;
        }
        return false;
    }

    private boolean allocWeightsInMinLengthRanges(int i, int i2) {
        int i3 = 0;
        int i4 = 0;
        while (i3 < this.rangeCount && this.ranges[i3].length == i2) {
            i4 += this.ranges[i3].count;
            i3++;
        }
        int iCountBytes = countBytes(i2 + 1);
        if (i > i4 * iCountBytes) {
            return false;
        }
        long j = this.ranges[0].start;
        long j2 = this.ranges[0].end;
        for (int i5 = 1; i5 < i3; i5++) {
            if (this.ranges[i5].start < j) {
                j = this.ranges[i5].start;
            }
            if (this.ranges[i5].end > j2) {
                j2 = this.ranges[i5].end;
            }
        }
        int i6 = (i - i4) / (iCountBytes - 1);
        int i7 = i4 - i6;
        if (i6 == 0 || (iCountBytes * i6) + i7 < i) {
            i6++;
            i7--;
        }
        this.ranges[0].start = j;
        if (i7 == 0) {
            this.ranges[0].end = j2;
            this.ranges[0].count = i4;
            lengthenRange(this.ranges[0]);
            this.rangeCount = 1;
        } else {
            this.ranges[0].end = incWeightByOffset(j, i2, i7 - 1);
            this.ranges[0].count = i7;
            WeightRange[] weightRangeArr = this.ranges;
            if (weightRangeArr[1] == null) {
                weightRangeArr[1] = new WeightRange();
            }
            WeightRange[] weightRangeArr2 = this.ranges;
            weightRangeArr2[1].start = incWeight(weightRangeArr2[0].end, i2);
            this.ranges[1].end = j2;
            this.ranges[1].length = i2;
            this.ranges[1].count = i6;
            lengthenRange(this.ranges[1]);
            this.rangeCount = 2;
        }
        return true;
    }
}
