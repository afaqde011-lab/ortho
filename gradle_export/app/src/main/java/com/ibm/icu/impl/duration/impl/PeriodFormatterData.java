package com.ibm.icu.impl.duration.impl;

import com.ibm.icu.impl.duration.TimeUnit;
import java.util.Arrays;
import org.apache.http.message.TokenParser;

/* JADX INFO: loaded from: classes4.dex */
public class PeriodFormatterData {
    private static final int FORM_DUAL = 2;
    private static final int FORM_HALF_SPELLED = 6;
    private static final int FORM_PAUCAL = 3;
    private static final int FORM_PLURAL = 0;
    private static final int FORM_SINGULAR = 1;
    private static final int FORM_SINGULAR_NO_OMIT = 5;
    private static final int FORM_SINGULAR_SPELLED = 4;
    public static boolean trace = false;
    final DataRecord dr;
    String localeName;

    public PeriodFormatterData(String str, DataRecord dataRecord) {
        this.dr = dataRecord;
        this.localeName = str;
        if (str == null) {
            throw new NullPointerException("localename is null");
        }
        if (dataRecord == null) {
            throw new NullPointerException("data record is null");
        }
    }

    public int pluralization() {
        return this.dr.pl;
    }

    public boolean allowZero() {
        return this.dr.allowZero;
    }

    public boolean weeksAloneOnly() {
        return this.dr.weeksAloneOnly;
    }

    public int useMilliseconds() {
        return this.dr.useMilliseconds;
    }

    public boolean appendPrefix(int i, int i2, StringBuffer stringBuffer) {
        String str;
        if (this.dr.scopeData == null) {
            return false;
        }
        DataRecord.ScopeData scopeData = this.dr.scopeData[(i * 3) + i2];
        if (scopeData == null || (str = scopeData.prefix) == null) {
            return false;
        }
        stringBuffer.append(str);
        return scopeData.requiresDigitPrefix;
    }

    public void appendSuffix(int i, int i2, StringBuffer stringBuffer) {
        String str;
        if (this.dr.scopeData != null) {
            DataRecord.ScopeData scopeData = this.dr.scopeData[(i * 3) + i2];
            if (scopeData == null || (str = scopeData.suffix) == null) {
                return;
            }
            if (trace) {
                System.out.println("appendSuffix '" + str + "'");
            }
            stringBuffer.append(str);
        }
    }

    /* JADX WARN: Code duplicated, block: B:64:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:83:0x0115  */
    /* JADX WARN: Code duplicated, block: B:91:0x012d  */
    public boolean appendUnit(TimeUnit timeUnit, int i, int i2, int i3, boolean z, boolean z2, boolean z3, boolean z4, boolean z5, StringBuffer stringBuffer) {
        boolean z6;
        String str;
        int i4;
        String str2;
        int iAppendCount;
        String str3;
        byte b;
        String str4;
        int iOrdinal = timeUnit.ordinal();
        boolean z7 = true;
        if (this.dr.requiresSkipMarker == null || !this.dr.requiresSkipMarker[iOrdinal] || this.dr.skippedUnitMarker == null) {
            z6 = false;
        } else {
            if (!z5 && z4) {
                stringBuffer.append(this.dr.skippedUnitMarker);
            }
            z6 = true;
        }
        if (i3 != 0) {
            boolean z8 = i3 == 1;
            DataRecord dataRecord = this.dr;
            String[] strArr = z8 ? dataRecord.mediumNames : dataRecord.shortNames;
            if (strArr == null || strArr[iOrdinal] == null) {
                strArr = z8 ? this.dr.shortNames : this.dr.mediumNames;
            }
            if (strArr != null && (str4 = strArr[iOrdinal]) != null) {
                appendCount(timeUnit, false, false, i, i2, z, str4, z4, stringBuffer);
                return false;
            }
        }
        int i5 = i;
        int i6 = i2;
        if (i6 == 2 && this.dr.halfSupport != null && ((b = this.dr.halfSupport[iOrdinal]) == 1 || (b == 2 && i5 <= 1000))) {
            i5 = (i5 / 500) * 500;
            i6 = 3;
        }
        int iComputeForm = computeForm(timeUnit, i5, i6, z3 && z4);
        if (iComputeForm == 4) {
            if (this.dr.singularNames == null) {
                str2 = this.dr.pluralNames[iOrdinal][1];
                i4 = 1;
            } else {
                str = this.dr.singularNames[iOrdinal];
            }
            if (str2 == null) {
                str2 = this.dr.pluralNames[iOrdinal][0];
                i4 = 0;
            }
            if (i4 != 4 && i4 != 6 && ((!this.dr.omitSingularCount || i4 != 1) && (!this.dr.omitDualCount || i4 != 2))) {
                z7 = false;
            }
            iAppendCount = appendCount(timeUnit, z7, z2, i5, i6, z, str2, z4, stringBuffer);
            if (z4 && iAppendCount >= 0) {
                if (this.dr.rqdSuffixes != null || iAppendCount >= this.dr.rqdSuffixes.length) {
                    str3 = null;
                } else {
                    str3 = this.dr.rqdSuffixes[iAppendCount];
                }
                if (str3 == null && this.dr.optSuffixes != null && iAppendCount < this.dr.optSuffixes.length) {
                    str3 = this.dr.optSuffixes[iAppendCount];
                }
                if (str3 != null) {
                    stringBuffer.append(str3);
                }
            }
            return z6;
        }
        if (iComputeForm == 5) {
            str = this.dr.pluralNames[iOrdinal][1];
        } else if (iComputeForm == 6) {
            str = this.dr.halfNames[iOrdinal];
        } else {
            try {
                str = this.dr.pluralNames[iOrdinal][iComputeForm];
            } catch (NullPointerException e) {
                System.out.println("Null Pointer in PeriodFormatterData[" + this.localeName + "].au px: " + iOrdinal + " form: " + iComputeForm + " pn: " + Arrays.toString(this.dr.pluralNames));
                throw e;
            }
        }
        String str5 = str;
        i4 = iComputeForm;
        str2 = str5;
        if (str2 == null) {
            str2 = this.dr.pluralNames[iOrdinal][0];
            i4 = 0;
        }
        if (i4 != 4) {
            z7 = false;
        }
        iAppendCount = appendCount(timeUnit, z7, z2, i5, i6, z, str2, z4, stringBuffer);
        if (z4) {
            if (this.dr.rqdSuffixes != null) {
                str3 = null;
            } else {
                str3 = null;
            }
            if (str3 == null) {
                str3 = this.dr.optSuffixes[iAppendCount];
            }
            if (str3 != null) {
                stringBuffer.append(str3);
            }
        }
        return z6;
    }

    /* JADX WARN: Code duplicated, block: B:126:0x016c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:127:0x016d A[RETURN] */
    public int appendCount(TimeUnit timeUnit, boolean z, boolean z2, int i, int i2, boolean z3, String str, boolean z4, StringBuffer stringBuffer) {
        String str2;
        String str3;
        int i3 = 2;
        int i4 = i2;
        if (i4 == 2 && this.dr.halves == null) {
            i4 = 0;
        }
        if (!z && z2 && this.dr.digitPrefix != null) {
            stringBuffer.append(this.dr.digitPrefix);
        }
        int iOrdinal = timeUnit.ordinal();
        if (i4 != 0) {
            if (i4 == 1) {
                int i5 = i / 1000;
                if (timeUnit == TimeUnit.MINUTE && ((this.dr.fiveMinutes != null || this.dr.fifteenMinutes != null) && i5 != 0 && i5 % 5 == 0)) {
                    if (this.dr.fifteenMinutes != null && (i5 == 15 || i5 == 45)) {
                        int i6 = i5 == 15 ? 1 : 3;
                        if (!z) {
                            appendInteger(i6, 1, 10, stringBuffer);
                        }
                        str2 = this.dr.fifteenMinutes;
                        iOrdinal = 8;
                    } else if (this.dr.fiveMinutes != null) {
                        int i7 = i5 / 5;
                        if (!z) {
                            appendInteger(i7, 1, 10, stringBuffer);
                        }
                        str2 = this.dr.fiveMinutes;
                        iOrdinal = 9;
                    }
                    if (!z && z3) {
                        stringBuffer.append(this.dr.countSep);
                    }
                    if (!z && this.dr.measures != null && iOrdinal < this.dr.measures.length && (str3 = this.dr.measures[iOrdinal]) != null) {
                        stringBuffer.append(str3);
                    }
                    stringBuffer.append(str2);
                    if (z4) {
                        return iOrdinal;
                    }
                    return -1;
                }
                if (!z) {
                    appendInteger(i5, 1, 10, stringBuffer);
                }
            } else if (i4 != 2) {
                if (i4 != 4) {
                    i3 = i4 != 5 ? 1 : 3;
                }
                if (!z) {
                    appendCountValue(i, 1, i3, stringBuffer);
                }
            } else {
                int i8 = i / 500;
                if (i8 != 1 && !z) {
                    appendCountValue(i, 1, 0, stringBuffer);
                }
                if ((i8 & 1) == 1) {
                    if (i8 == 1 && this.dr.halfNames != null && this.dr.halfNames[iOrdinal] != null) {
                        stringBuffer.append(str);
                        if (!z4) {
                            return -1;
                        }
                    } else {
                        int i9 = i8 == 1 ? 0 : 1;
                        if (this.dr.genders != null && this.dr.halves.length > 2 && this.dr.genders[iOrdinal] == 1) {
                            i9 += 2;
                        }
                        byte b = this.dr.halfPlacements != null ? this.dr.halfPlacements[i9 & 1] : (byte) 0;
                        String str4 = this.dr.halves[i9];
                        String str5 = this.dr.measures == null ? null : this.dr.measures[iOrdinal];
                        if (b == 0) {
                            stringBuffer.append(str4);
                        } else if (b != 1) {
                            if (b == 2) {
                                if (str5 != null) {
                                    stringBuffer.append(str5);
                                }
                                if (z3 && !z) {
                                    stringBuffer.append(this.dr.countSep);
                                }
                                stringBuffer.append(str);
                                stringBuffer.append(str4);
                                if (!z4) {
                                    return -1;
                                }
                            }
                        } else {
                            if (str5 != null) {
                                stringBuffer.append(str5);
                                stringBuffer.append(str4);
                                if (z3 && !z) {
                                    stringBuffer.append(this.dr.countSep);
                                }
                                stringBuffer.append(str);
                                return -1;
                            }
                            stringBuffer.append(str);
                            stringBuffer.append(str4);
                            if (!z4) {
                                return -1;
                            }
                        }
                    }
                    return iOrdinal;
                }
            }
        } else if (!z) {
            appendInteger(i / 1000, 1, 10, stringBuffer);
        }
        str2 = str;
        if (!z) {
            stringBuffer.append(this.dr.countSep);
        }
        if (!z) {
            stringBuffer.append(str3);
        }
        stringBuffer.append(str2);
        if (z4) {
            return iOrdinal;
        }
        return -1;
    }

    public void appendCountValue(int i, int i2, int i3, StringBuffer stringBuffer) {
        int i4 = i / 1000;
        if (i3 == 0) {
            appendInteger(i4, i2, 10, stringBuffer);
            return;
        }
        if (this.dr.requiresDigitSeparator && stringBuffer.length() > 0) {
            stringBuffer.append(TokenParser.SP);
        }
        appendDigits(i4, i2, 10, stringBuffer);
        int i5 = i % 1000;
        if (i3 == 1) {
            i5 /= 100;
        } else if (i3 == 2) {
            i5 /= 10;
        }
        stringBuffer.append(this.dr.decimalSep);
        appendDigits(i5, i3, i3, stringBuffer);
        if (this.dr.requiresDigitSeparator) {
            stringBuffer.append(TokenParser.SP);
        }
    }

    public void appendInteger(int i, int i2, int i3, StringBuffer stringBuffer) {
        PeriodFormatterData periodFormatterData;
        StringBuffer stringBuffer2;
        String str;
        if (this.dr.numberNames != null && i < this.dr.numberNames.length && (str = this.dr.numberNames[i]) != null) {
            stringBuffer.append(str);
            return;
        }
        if (this.dr.requiresDigitSeparator && stringBuffer.length() > 0) {
            stringBuffer.append(TokenParser.SP);
        }
        byte b = this.dr.numberSystem;
        if (b != 0) {
            if (b == 1) {
                stringBuffer.append(Utils.chineseNumber(i, Utils.ChineseDigits.TRADITIONAL));
            } else if (b == 2) {
                stringBuffer.append(Utils.chineseNumber(i, Utils.ChineseDigits.SIMPLIFIED));
            } else if (b == 3) {
                stringBuffer.append(Utils.chineseNumber(i, Utils.ChineseDigits.KOREAN));
            }
            periodFormatterData = this;
            stringBuffer2 = stringBuffer;
        } else {
            periodFormatterData = this;
            stringBuffer2 = stringBuffer;
            periodFormatterData.appendDigits(i, i2, i3, stringBuffer2);
        }
        if (periodFormatterData.dr.requiresDigitSeparator) {
            stringBuffer2.append(TokenParser.SP);
        }
    }

    public void appendDigits(long j, int i, int i2, StringBuffer stringBuffer) {
        char[] cArr = new char[i2];
        int i3 = i2;
        while (i3 > 0 && j > 0) {
            i3--;
            cArr[i3] = (char) (((long) this.dr.zero) + (j % 10));
            j /= 10;
        }
        int i4 = i2 - i;
        while (i3 > i4) {
            i3--;
            cArr[i3] = this.dr.zero;
        }
        stringBuffer.append(cArr, i3, i2 - i3);
    }

    public void appendSkippedUnit(StringBuffer stringBuffer) {
        if (this.dr.skippedUnitMarker != null) {
            stringBuffer.append(this.dr.skippedUnitMarker);
        }
    }

    public boolean appendUnitSeparator(TimeUnit timeUnit, boolean z, boolean z2, boolean z3, StringBuffer stringBuffer) {
        if ((z && this.dr.unitSep != null) || this.dr.shortUnitSep != null) {
            if (z && this.dr.unitSep != null) {
                int i = (z2 ? 2 : 0) + (z3 ? 1 : 0);
                stringBuffer.append(this.dr.unitSep[i]);
                return this.dr.unitSepRequiresDP != null && this.dr.unitSepRequiresDP[i];
            }
            stringBuffer.append(this.dr.shortUnitSep);
        }
        return false;
    }

    /* JADX WARN: Code restructure failed: missing block: B:56:0x00b0, code lost:
    
        if (r8.dr.fractionHandling != 2) goto L57;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private int computeForm(com.ibm.icu.impl.duration.TimeUnit r9, int r10, int r11, boolean r12) {
        /*
            Method dump skipped, instruction units count: 318
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ibm.icu.impl.duration.impl.PeriodFormatterData.computeForm(com.ibm.icu.impl.duration.TimeUnit, int, int, boolean):int");
    }
}
