package com.ibm.icu.impl.coll;

import com.ibm.icu.impl.Normalizer2Impl;

/* JADX INFO: loaded from: classes4.dex */
public final class CollationFastLatin {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    static final int BAIL_OUT = 1;
    public static final int BAIL_OUT_RESULT = -2;
    static final int CASE_AND_TERTIARY_MASK = 31;
    static final int CASE_MASK = 24;
    static final int COMMON_SEC = 160;
    static final int COMMON_SEC_PLUS_OFFSET = 192;
    static final int COMMON_TER = 0;
    static final int COMMON_TER_PLUS_OFFSET = 32;
    static final int CONTRACTION = 1024;
    static final int CONTR_CHAR_MASK = 511;
    static final int CONTR_LENGTH_SHIFT = 9;
    static final int EOS = 2;
    static final int EXPANSION = 2048;
    static final int INDEX_MASK = 1023;
    public static final int LATIN_LIMIT = 384;
    public static final int LATIN_MAX = 383;
    static final int LATIN_MAX_UTF8_LEAD = 197;
    static final int LONG_INC = 8;
    static final int LONG_PRIMARY_MASK = 65528;
    static final int LOWER_CASE = 8;
    static final int MAX_LONG = 4088;
    static final int MAX_SEC_AFTER = 352;
    static final int MAX_SEC_BEFORE = 128;
    static final int MAX_SEC_HIGH = 992;
    static final int MAX_SHORT = 64512;
    static final int MAX_TER_AFTER = 7;
    static final int MERGE_WEIGHT = 3;
    static final int MIN_LONG = 3072;
    static final int MIN_SEC_AFTER = 192;
    static final int MIN_SEC_BEFORE = 0;
    static final int MIN_SEC_HIGH = 384;
    static final int MIN_SHORT = 4096;
    static final int NUM_FAST_CHARS = 448;
    static final int PUNCT_LIMIT = 8256;
    static final int PUNCT_START = 8192;
    static final int SECONDARY_MASK = 992;
    static final int SEC_INC = 32;
    static final int SEC_OFFSET = 32;
    static final int SHORT_INC = 1024;
    static final int SHORT_PRIMARY_MASK = 64512;
    static final int TERTIARY_MASK = 7;
    static final int TER_OFFSET = 32;
    static final int TWO_CASES_MASK = 1572888;
    static final int TWO_COMMON_SEC_PLUS_OFFSET = 12583104;
    static final int TWO_COMMON_TER_PLUS_OFFSET = 2097184;
    static final int TWO_LONG_PRIMARIES_MASK = -458760;
    static final int TWO_LOWER_CASES = 524296;
    static final int TWO_SECONDARIES_MASK = 65012704;
    static final int TWO_SEC_OFFSETS = 2097184;
    static final int TWO_SHORT_PRIMARIES_MASK = -67044352;
    static final int TWO_TERTIARIES_MASK = 458759;
    static final int TWO_TER_OFFSETS = 2097184;
    public static final int VERSION = 2;

    private static int getCases(int i, boolean z, int i2) {
        if (i2 > 65535) {
            int i3 = 65535 & i2;
            if (i3 >= 4096) {
                return (z && ((-67108864) & i2) == 0) ? i2 & 24 : TWO_CASES_MASK & i2;
            }
            if (i3 > i) {
                return TWO_LOWER_CASES;
            }
            return 0;
        }
        if (i2 >= 4096) {
            int i4 = i2 & 24;
            return (z || (i2 & 992) < 384) ? i4 : i4 | 524288;
        }
        if (i2 > i) {
            return 8;
        }
        if (i2 >= 3072) {
            return 0;
        }
        return i2;
    }

    static int getCharIndex(char c) {
        if (c <= 383) {
            return c;
        }
        if (8192 > c || c >= PUNCT_LIMIT) {
            return -1;
        }
        return c - 7808;
    }

    private static int getPrimaries(int i, int i2) {
        int i3;
        int i4 = 65535 & i2;
        if (i4 >= 4096) {
            i3 = TWO_SHORT_PRIMARIES_MASK;
        } else {
            if (i4 <= i) {
                if (i4 >= 3072) {
                    return 0;
                }
                return i2;
            }
            i3 = TWO_LONG_PRIMARIES_MASK;
        }
        return i3 & i2;
    }

    private static int getQuaternaries(int i, int i2) {
        int i3;
        if (i2 <= 65535) {
            if (i2 >= 4096) {
                return (i2 & 992) >= 384 ? TWO_SHORT_PRIMARIES_MASK : Normalizer2Impl.MIN_NORMAL_MAYBE_YES;
            }
            if (i2 > i) {
                return Normalizer2Impl.MIN_NORMAL_MAYBE_YES;
            }
            if (i2 < 3072) {
                return i2;
            }
            i3 = LONG_PRIMARY_MASK;
        } else {
            if ((65535 & i2) > i) {
                return TWO_SHORT_PRIMARIES_MASK;
            }
            i3 = TWO_LONG_PRIMARIES_MASK;
        }
        return i3 & i2;
    }

    private static int getSecondariesFromOneShortCE(int i) {
        int i2 = i & 992;
        return i2 < 384 ? i2 + 32 : ((i2 + 32) << 16) | 192;
    }

    private static int getTertiaries(int i, boolean z, int i2) {
        if (i2 > 65535) {
            int i3 = 65535 & i2;
            if (i3 >= 4096) {
                return (z ? 2031647 & i2 : i2 & TWO_TERTIARIES_MASK) + 2097184;
            }
            if (i3 <= i) {
                return 0;
            }
            int i4 = (i2 & TWO_TERTIARIES_MASK) + 2097184;
            return z ? i4 | TWO_LOWER_CASES : i4;
        }
        if (i2 >= 4096) {
            if (z) {
                int i5 = (i2 & 31) + 32;
                return (i2 & 992) >= 384 ? 2621440 | i5 : i5;
            }
            int i6 = (i2 & 7) + 32;
            return (i2 & 992) >= 384 ? 2097152 | i6 : i6;
        }
        if (i2 > i) {
            int i7 = (i2 & 7) + 32;
            return z ? i7 | 8 : i7;
        }
        if (i2 >= 3072) {
            return 0;
        }
        return i2;
    }

    /* JADX WARN: Code duplicated, block: B:52:0x009c  */
    /* JADX WARN: Code duplicated, block: B:54:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:56:0x00a5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:57:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:58:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:63:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:66:0x00c1 A[LOOP:2: B:64:0x00bd->B:66:0x00c1, LOOP_END] */
    public static int getOptions(CollationData collationData, CollationSettings collationSettings, char[] cArr) {
        char c;
        char c2;
        char c3;
        char[] cArr2;
        int i;
        int i2;
        char c4;
        int i3;
        char c5;
        char[] cArr3 = collationData.fastLatinTableHeader;
        if (cArr3 == null || cArr.length != 384) {
            return -1;
        }
        char c6 = 0;
        if ((collationSettings.options & 12) == 0) {
            c = 3071;
        } else {
            int i4 = cArr3[0] & 255;
            int maxVariable = collationSettings.getMaxVariable() + 1;
            if (maxVariable >= i4) {
                return -1;
            }
            c = cArr3[maxVariable];
        }
        if (collationSettings.hasReordering()) {
            int i5 = 4096;
            long j = 0;
            long j2 = 0;
            long j3 = 0;
            long j4 = 0;
            while (i5 < 4104) {
                char c7 = c6;
                long jReorder = collationSettings.reorder(collationData.getFirstPrimaryForGroup(i5));
                if (i5 == 4100) {
                    j4 = jReorder;
                    j3 = j;
                } else if (jReorder == 0) {
                    continue;
                } else {
                    if (jReorder < j) {
                        return -1;
                    }
                    if (j4 != 0 && j2 == 0 && j == j3) {
                        j2 = jReorder;
                    }
                    j = jReorder;
                }
                i5++;
                c6 = c7;
            }
            c2 = c6;
            long jReorder2 = collationSettings.reorder(collationData.getFirstPrimaryForGroup(25));
            if (jReorder2 < j) {
                return -1;
            }
            if (j2 == 0) {
                j2 = jReorder2;
            }
            if (j3 >= j4 || j4 >= j2) {
                c3 = 1;
            }
            cArr2 = collationData.fastLatinTable;
            for (i = c2; i < 384; i++) {
                c4 = cArr2[i];
                if (c4 >= 4096) {
                    c5 = 64512;
                } else {
                    if (c4 > c) {
                        c5 = 65528;
                    } else {
                        i3 = c2;
                    }
                    cArr[i] = (char) i3;
                }
                i3 = c4 & c5;
                cArr[i] = (char) i3;
            }
            if (c3 == 0 || (collationSettings.options & 2) != 0) {
                for (i2 = 48; i2 <= 57; i2++) {
                    cArr[i2] = c2;
                }
            }
            return (c << 16) | collationSettings.options;
        }
        c2 = 0;
        c3 = c2;
        cArr2 = collationData.fastLatinTable;
        while (i < 384) {
            c4 = cArr2[i];
            if (c4 >= 4096) {
                c5 = 64512;
            } else {
                if (c4 > c) {
                    c5 = 65528;
                } else {
                    i3 = c2;
                }
                cArr[i] = (char) i3;
            }
            i3 = c4 & c5;
            cArr[i] = (char) i3;
        }
        if (c3 == 0) {
            while (i2 <= 57) {
                cArr[i2] = c2;
            }
        } else {
            while (i2 <= 57) {
                cArr[i2] = c2;
            }
        }
        return (c << 16) | collationSettings.options;
    }

    /* JADX WARN: Code duplicated, block: B:313:0x0393  */
    /* JADX WARN: Code duplicated, block: B:318:0x00db A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:319:0x00e4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:320:0x00f7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:321:0x00ff A[EDGE_INSN: B:321:0x00ff->B:86:0x00ff BREAK  A[LOOP:0: B:3:0x0014->B:325:0x0014], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:323:0x00f0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:324:0x00e7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:329:0x008f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:330:0x009d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:331:0x00c0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:332:0x00c7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x0089  */
    /* JADX WARN: Code duplicated, block: B:41:0x0091  */
    /* JADX WARN: Code duplicated, block: B:43:0x0099  */
    /* JADX WARN: Code duplicated, block: B:46:0x009f  */
    /* JADX WARN: Code duplicated, block: B:52:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:57:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:62:0x00c5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:64:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:66:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:67:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:71:0x00dc A[LOOP:1: B:37:0x0087->B:71:0x00dc, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:77:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:81:0x00f9 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:82:0x00fa A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:84:0x00fc  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v1 */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v3, types: [int] */
    /* JADX WARN: Type inference failed for: r11v42 */
    /* JADX WARN: Type inference failed for: r11v43 */
    /* JADX WARN: Type inference failed for: r11v50 */
    /* JADX WARN: Type inference failed for: r11v53, types: [int] */
    /* JADX WARN: Type inference failed for: r11v55, types: [char] */
    /* JADX WARN: Type inference failed for: r11v58 */
    /* JADX WARN: Type inference failed for: r11v59 */
    /* JADX WARN: Type inference failed for: r11v60 */
    /* JADX WARN: Type inference failed for: r11v61 */
    public static int compareUTF16(char[] cArr, char[] cArr2, int i, CharSequence charSequence, CharSequence charSequence2, int i2) {
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int tertiaries;
        int i8;
        int quaternaries;
        int iLookup;
        char c;
        int i9;
        int iLookup2;
        int i10;
        char cCharAt;
        int iLookup3;
        int i11;
        long jNextPair;
        int i12;
        int iLookup4;
        int i13;
        int i14 = i >> 16;
        int i15 = 65535;
        int i16 = i & 65535;
        int i17 = i2;
        int i18 = i17;
        int primaries = 0;
        char primaries2 = 0;
        while (true) {
            i15 = i15;
            if (primaries != 0) {
                while (primaries2 == 0) {
                    if (i18 == charSequence2.length()) {
                        i10 = i18 + 1;
                        cCharAt = charSequence2.charAt(i18);
                        if (cCharAt <= 383) {
                            primaries2 = cArr2[cCharAt];
                            if (primaries2 != 0) {
                                i18 = i10;
                                break;
                            }
                            if (cCharAt > '9' && cCharAt >= '0' && (i & 2) != 0) {
                                return -2;
                            }
                            iLookup3 = cArr[cCharAt];
                        } else if (8192 > cCharAt && cCharAt < PUNCT_LIMIT) {
                            iLookup3 = cArr[cCharAt - 7808];
                        } else {
                            iLookup3 = lookup(cArr, cCharAt);
                        }
                        if (iLookup3 >= 4096) {
                            i11 = iLookup3 & Normalizer2Impl.MIN_NORMAL_MAYBE_YES;
                        } else if (iLookup3 > i14) {
                            i11 = iLookup3 & LONG_PRIMARY_MASK;
                        } else {
                            jNextPair = nextPair(cArr, cCharAt, iLookup3, charSequence2, i10);
                            if (jNextPair < 0) {
                                i18 += 2;
                                jNextPair = ~jNextPair;
                            } else {
                                i18 = i10;
                            }
                            i12 = (int) jNextPair;
                            if (i12 == 1) {
                                return -2;
                            }
                            primaries2 = getPrimaries(i14, i12);
                        }
                        i18 = i10;
                        primaries2 = i11;
                        break;
                    }
                    primaries2 = 2;
                    break;
                }
                i3 = -1;
                if (primaries == primaries2) {
                    i4 = primaries & i15;
                    i5 = primaries2 & i15;
                    if (i4 != i5) {
                        if (i4 < i5) {
                            return -1;
                        }
                        return 1;
                    }
                    i6 = 1;
                    if (primaries == 2) {
                        break;
                    }
                    primaries >>>= 16;
                    primaries2 >>>= 16;
                } else {
                    if (primaries == 2) {
                        i6 = 1;
                        break;
                    }
                    primaries = 0;
                    primaries2 = 0;
                }
            } else {
                if (i17 == charSequence.length()) {
                    primaries = 2;
                } else {
                    int i19 = i17 + 1;
                    char cCharAt2 = charSequence.charAt(i17);
                    if (cCharAt2 <= 383) {
                        char c2 = cArr2[cCharAt2];
                        if (c2 != 0) {
                            i17 = i19;
                            primaries = c2;
                        } else {
                            if (cCharAt2 <= '9' && cCharAt2 >= '0' && (i & 2) != 0) {
                                return -2;
                            }
                            iLookup4 = cArr[cCharAt2];
                        }
                    } else if (8192 <= cCharAt2 && cCharAt2 < PUNCT_LIMIT) {
                        iLookup4 = cArr[cCharAt2 - 7808];
                    } else {
                        iLookup4 = lookup(cArr, cCharAt2);
                    }
                    if (iLookup4 >= 4096) {
                        i13 = iLookup4 & Normalizer2Impl.MIN_NORMAL_MAYBE_YES;
                    } else if (iLookup4 > i14) {
                        i13 = iLookup4 & LONG_PRIMARY_MASK;
                    } else {
                        long jNextPair2 = nextPair(cArr, cCharAt2, iLookup4, charSequence, i19);
                        if (jNextPair2 < 0) {
                            i17 += 2;
                            jNextPair2 = ~jNextPair2;
                        } else {
                            i17 = i19;
                        }
                        int i20 = (int) jNextPair2;
                        if (i20 == 1) {
                            return -2;
                        }
                        primaries = getPrimaries(i14, i20);
                        primaries2 = primaries2;
                    }
                    i17 = i19;
                    primaries = i13;
                }
                while (primaries2 == 0) {
                    if (i18 == charSequence2.length()) {
                        i10 = i18 + 1;
                        cCharAt = charSequence2.charAt(i18);
                        if (cCharAt <= 383) {
                            primaries2 = cArr2[cCharAt];
                            if (primaries2 != 0) {
                                i18 = i10;
                                break;
                            }
                            if (cCharAt > '9') {
                            }
                            iLookup3 = cArr[cCharAt];
                        } else if (8192 > cCharAt) {
                            iLookup3 = lookup(cArr, cCharAt);
                        } else {
                            iLookup3 = lookup(cArr, cCharAt);
                        }
                        if (iLookup3 >= 4096) {
                            i11 = iLookup3 & Normalizer2Impl.MIN_NORMAL_MAYBE_YES;
                        } else if (iLookup3 > i14) {
                            i11 = iLookup3 & LONG_PRIMARY_MASK;
                        } else {
                            jNextPair = nextPair(cArr, cCharAt, iLookup3, charSequence2, i10);
                            if (jNextPair < 0) {
                                i18 += 2;
                                jNextPair = ~jNextPair;
                            } else {
                                i18 = i10;
                            }
                            i12 = (int) jNextPair;
                            if (i12 == 1) {
                                return -2;
                            }
                            primaries2 = getPrimaries(i14, i12);
                        }
                        i18 = i10;
                        primaries2 = i11;
                        break;
                    }
                    primaries2 = 2;
                    break;
                }
                i3 = -1;
                if (primaries == primaries2) {
                    i4 = primaries & i15;
                    i5 = primaries2 & i15;
                    if (i4 != i5) {
                        if (i4 < i5) {
                            return -1;
                        }
                        return 1;
                    }
                    i6 = 1;
                    if (primaries == 2) {
                        break;
                        break;
                    }
                    primaries >>>= 16;
                    primaries2 >>>= 16;
                } else {
                    if (primaries == 2) {
                        i6 = 1;
                        break;
                    }
                    primaries = 0;
                    primaries2 = 0;
                }
            }
        }
        if (CollationSettings.getStrength(i16) >= i6) {
            int i21 = i2;
            int i22 = i21;
            int secondariesFromOneShortCE = 0;
            int secondariesFromOneShortCE2 = 0;
            while (true) {
                if (secondariesFromOneShortCE == 0) {
                    if (i21 == charSequence.length()) {
                        secondariesFromOneShortCE = 2;
                    } else {
                        int i23 = i21 + 1;
                        char cCharAt3 = charSequence.charAt(i21);
                        if (cCharAt3 <= 383) {
                            iLookup2 = cArr[cCharAt3];
                        } else if (8192 <= cCharAt3 && cCharAt3 < PUNCT_LIMIT) {
                            iLookup2 = cArr[cCharAt3 - 7808];
                        } else {
                            iLookup2 = lookup(cArr, cCharAt3);
                        }
                        if (iLookup2 >= 4096) {
                            i21 = i23;
                            secondariesFromOneShortCE = getSecondariesFromOneShortCE(iLookup2);
                        } else if (iLookup2 > i14) {
                            i21 = i23;
                            secondariesFromOneShortCE = 192;
                        } else {
                            long jNextPair3 = nextPair(cArr, cCharAt3, iLookup2, charSequence, i23);
                            if (jNextPair3 < 0) {
                                i21 += 2;
                                jNextPair3 = ~jNextPair3;
                            } else {
                                i21 = i23;
                            }
                            secondariesFromOneShortCE = getSecondaries(i14, (int) jNextPair3);
                        }
                    }
                }
                while (true) {
                    if (secondariesFromOneShortCE2 == 0) {
                        if (i22 == charSequence2.length()) {
                            secondariesFromOneShortCE2 = 2;
                        } else {
                            int i24 = i22 + 1;
                            char cCharAt4 = charSequence2.charAt(i22);
                            if (cCharAt4 <= 383) {
                                i3 = i3;
                                i9 = cArr[cCharAt4];
                                c = 4096;
                            } else {
                                if (8192 <= cCharAt4 && cCharAt4 < PUNCT_LIMIT) {
                                    iLookup = cArr[cCharAt4 - 7808];
                                } else {
                                    iLookup = lookup(cArr, cCharAt4);
                                }
                                c = 4096;
                                i9 = iLookup;
                            }
                            if (i9 >= c) {
                                i22 = i24;
                                secondariesFromOneShortCE2 = getSecondariesFromOneShortCE(i9);
                                break;
                            }
                            if (i9 > i14) {
                                i22 = i24;
                                secondariesFromOneShortCE2 = 192;
                                break;
                            }
                            long jNextPair4 = nextPair(cArr, cCharAt4, i9, charSequence2, i24);
                            if (jNextPair4 < 0) {
                                i22 += 2;
                                jNextPair4 = ~jNextPair4;
                            } else {
                                i22 = i24;
                            }
                            secondariesFromOneShortCE2 = getSecondaries(i14, (int) jNextPair4);
                            i3 = i3;
                        }
                    }
                    break;
                }
                if (secondariesFromOneShortCE != secondariesFromOneShortCE2) {
                    int i25 = secondariesFromOneShortCE & i15;
                    int i26 = secondariesFromOneShortCE2 & i15;
                    if (i25 != i26) {
                        if ((i & 2048) != 0) {
                            return -2;
                        }
                        if (i25 < i26) {
                            return i3;
                        }
                        return 1;
                    }
                    if (secondariesFromOneShortCE == 2) {
                        break;
                    }
                    secondariesFromOneShortCE >>>= 16;
                    secondariesFromOneShortCE2 >>>= 16;
                    i3 = i3;
                } else {
                    if (secondariesFromOneShortCE == 2) {
                        break;
                    }
                    secondariesFromOneShortCE = 0;
                    secondariesFromOneShortCE2 = 0;
                    i3 = i3;
                }
            }
        } else {
            i3 = -1;
        }
        if ((i & 1024) == 0) {
            i7 = 1;
            break;
        }
        boolean z = CollationSettings.getStrength(i16) == 0;
        int i27 = i2;
        int i28 = i27;
        loop4: while (true) {
            int cases = 0;
            int cases2 = 0;
            while (true) {
                if (cases == 0) {
                    if (i27 == charSequence.length()) {
                        cases = 2;
                    } else {
                        int i29 = i27 + 1;
                        char cCharAt5 = charSequence.charAt(i27);
                        int iLookup5 = cCharAt5 <= 383 ? cArr[cCharAt5] : lookup(cArr, cCharAt5);
                        if (iLookup5 < 3072) {
                            long jNextPair5 = nextPair(cArr, cCharAt5, iLookup5, charSequence, i29);
                            if (jNextPair5 < 0) {
                                i29 = i27 + 2;
                                jNextPair5 = ~jNextPair5;
                            }
                            iLookup5 = (int) jNextPair5;
                        }
                        i27 = i29;
                        cases = getCases(i14, z, iLookup5);
                    }
                }
                while (cases2 == 0) {
                    if (i28 == charSequence2.length()) {
                        cases2 = 2;
                        break;
                    }
                    int i30 = i28 + 1;
                    char cCharAt6 = charSequence2.charAt(i28);
                    int iLookup6 = cCharAt6 <= 383 ? cArr[cCharAt6] : lookup(cArr, cCharAt6);
                    if (iLookup6 < 3072) {
                        long jNextPair6 = nextPair(cArr, cCharAt6, iLookup6, charSequence2, i30);
                        if (jNextPair6 < 0) {
                            i30 = i28 + 2;
                            jNextPair6 = ~jNextPair6;
                        }
                        iLookup6 = (int) jNextPair6;
                    }
                    i28 = i30;
                    cases2 = getCases(i14, z, iLookup6);
                }
                if (cases == cases2) {
                    break;
                }
                int i31 = cases & i15;
                int i32 = cases2 & i15;
                if (i31 != i32) {
                    if ((i & 256) == 0) {
                        if (i31 < i32) {
                            return i3;
                        }
                        return 1;
                    }
                    if (i31 < i32) {
                        return 1;
                    }
                    return i3;
                }
                i7 = 1;
                if (cases == 2) {
                    break loop4;
                }
                cases >>>= 16;
                cases2 >>>= 16;
            }
            if (cases == 2) {
                i7 = 1;
                break;
            }
        }
        if (CollationSettings.getStrength(i16) <= i7) {
            return 0;
        }
        boolean zIsTertiaryWithCaseBits = CollationSettings.isTertiaryWithCaseBits(i16);
        int i33 = i2;
        int i34 = i33;
        loop7: do {
            tertiaries = 0;
            int tertiaries2 = 0;
            while (true) {
                if (tertiaries == 0) {
                    if (i33 == charSequence.length()) {
                        tertiaries = 2;
                    } else {
                        int i35 = i33 + 1;
                        char cCharAt7 = charSequence.charAt(i33);
                        int iLookup7 = cCharAt7 <= 383 ? cArr[cCharAt7] : lookup(cArr, cCharAt7);
                        if (iLookup7 < 3072) {
                            long jNextPair7 = nextPair(cArr, cCharAt7, iLookup7, charSequence, i35);
                            if (jNextPair7 < 0) {
                                i35 = i33 + 2;
                                jNextPair7 = ~jNextPair7;
                            }
                            iLookup7 = (int) jNextPair7;
                        }
                        i33 = i35;
                        tertiaries = getTertiaries(i14, zIsTertiaryWithCaseBits, iLookup7);
                    }
                }
                while (tertiaries2 == 0) {
                    if (i34 == charSequence2.length()) {
                        tertiaries2 = 2;
                        break;
                    }
                    int i36 = i34 + 1;
                    char cCharAt8 = charSequence2.charAt(i34);
                    int iLookup8 = cCharAt8 <= 383 ? cArr[cCharAt8] : lookup(cArr, cCharAt8);
                    if (iLookup8 < 3072) {
                        long jNextPair8 = nextPair(cArr, cCharAt8, iLookup8, charSequence2, i36);
                        if (jNextPair8 < 0) {
                            i36 = i34 + 2;
                            jNextPair8 = ~jNextPair8;
                        }
                        iLookup8 = (int) jNextPair8;
                    }
                    i34 = i36;
                    tertiaries2 = getTertiaries(i14, zIsTertiaryWithCaseBits, iLookup8);
                }
                if (tertiaries == tertiaries2) {
                    break;
                }
                int i37 = tertiaries & i15;
                int i38 = tertiaries2 & i15;
                if (i37 != i38) {
                    if (CollationSettings.sortsTertiaryUpperCaseFirst(i16)) {
                        if (i37 > 3) {
                            i37 ^= 24;
                        }
                        if (i38 > 3) {
                            i38 ^= 24;
                        }
                    }
                    if (i37 < i38) {
                        return i3;
                    }
                    return 1;
                }
                i8 = 2;
                if (tertiaries == 2) {
                    break loop7;
                }
                tertiaries >>>= 16;
                tertiaries2 >>>= 16;
            }
            i8 = 2;
        } while (tertiaries != 2);
        if (CollationSettings.getStrength(i16) <= i8) {
            return 0;
        }
        int i39 = i2;
        int i40 = i39;
        loop10: do {
            quaternaries = 0;
            int quaternaries2 = 0;
            while (true) {
                if (quaternaries == 0) {
                    if (i39 == charSequence.length()) {
                        quaternaries = 2;
                    } else {
                        int i41 = i39 + 1;
                        char cCharAt9 = charSequence.charAt(i39);
                        int iLookup9 = cCharAt9 <= 383 ? cArr[cCharAt9] : lookup(cArr, cCharAt9);
                        if (iLookup9 < 3072) {
                            long jNextPair9 = nextPair(cArr, cCharAt9, iLookup9, charSequence, i41);
                            if (jNextPair9 < 0) {
                                i41 = i39 + 2;
                                jNextPair9 = ~jNextPair9;
                            }
                            iLookup9 = (int) jNextPair9;
                        }
                        i39 = i41;
                        quaternaries = getQuaternaries(i14, iLookup9);
                    }
                }
                while (quaternaries2 == 0) {
                    if (i40 == charSequence2.length()) {
                        quaternaries2 = 2;
                        break;
                    }
                    int i42 = i40 + 1;
                    char cCharAt10 = charSequence2.charAt(i40);
                    int iLookup10 = cCharAt10 <= 383 ? cArr[cCharAt10] : lookup(cArr, cCharAt10);
                    if (iLookup10 < 3072) {
                        long jNextPair10 = nextPair(cArr, cCharAt10, iLookup10, charSequence2, i42);
                        if (jNextPair10 < 0) {
                            i42 = i40 + 2;
                            jNextPair10 = ~jNextPair10;
                        }
                        iLookup10 = (int) jNextPair10;
                    }
                    i40 = i42;
                    quaternaries2 = getQuaternaries(i14, iLookup10);
                }
                if (quaternaries == quaternaries2) {
                    break;
                }
                int i43 = quaternaries & i15;
                int i44 = quaternaries2 & i15;
                if (i43 != i44) {
                    if (i43 < i44) {
                        return i3;
                    }
                    return 1;
                }
                if (quaternaries == 2) {
                    break loop10;
                }
                quaternaries >>>= 16;
                quaternaries2 >>>= 16;
            }
        } while (quaternaries != 2);
        return 0;
    }

    private static int lookup(char[] cArr, int i) {
        if (8192 <= i && i < PUNCT_LIMIT) {
            return cArr[i - 7808];
        }
        if (i == 65534) {
            return 3;
        }
        return i == 65535 ? 64680 : 1;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x005d  */
    private static long nextPair(char[] cArr, int i, int i2, CharSequence charSequence, int i3) {
        boolean z;
        int i4;
        if (i2 >= 3072 || i2 < 1024) {
            return i2;
        }
        if (i2 >= 2048) {
            int i5 = i2 & 1023;
            return ((long) cArr[i5 + NUM_FAST_CHARS]) | (((long) cArr[i5 + 449]) << 16);
        }
        int i6 = (i2 & 1023) + NUM_FAST_CHARS;
        if (i3 == charSequence.length()) {
            z = false;
        } else {
            int iCharAt = charSequence.charAt(i3);
            if (iCharAt > 383) {
                if (8192 <= iCharAt && iCharAt < PUNCT_LIMIT) {
                    iCharAt -= 7808;
                } else {
                    if (iCharAt != 65534 && iCharAt != 65535) {
                        return 1L;
                    }
                    iCharAt = -1;
                }
            }
            char c = cArr[i6];
            int i7 = i6;
            do {
                i7 += c >> '\t';
                c = cArr[i7];
                i4 = c & 511;
            } while (i4 < iCharAt);
            if (i4 == iCharAt) {
                i6 = i7;
                z = true;
            } else {
                z = false;
            }
        }
        int i8 = cArr[i6] >> '\t';
        if (i8 == 1) {
            return 1L;
        }
        char c2 = cArr[i6 + 1];
        long j = i8 == 2 ? c2 : (((long) cArr[i6 + 2]) << 16) | ((long) c2);
        return z ? ~j : j;
    }

    private static int getSecondaries(int i, int i2) {
        if (i2 > 65535) {
            int i3 = 65535 & i2;
            if (i3 >= 4096) {
                return (TWO_SECONDARIES_MASK & i2) + 2097184;
            }
            if (i3 > i) {
                return TWO_COMMON_SEC_PLUS_OFFSET;
            }
            return 0;
        }
        if (i2 >= 4096) {
            return getSecondariesFromOneShortCE(i2);
        }
        if (i2 > i) {
            return 192;
        }
        if (i2 >= 3072) {
            return 0;
        }
        return i2;
    }

    private CollationFastLatin() {
    }
}
