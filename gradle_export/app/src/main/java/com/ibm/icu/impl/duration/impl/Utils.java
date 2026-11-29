package com.ibm.icu.impl.duration.impl;

import androidx.compose.animation.core.AnimationKt;
import com.ibm.icu.impl.locale.BaseLocale;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public class Utils {
    public static final Locale localeFromString(String str) {
        String strSubstring;
        int iIndexOf = str.indexOf(BaseLocale.SEP);
        String strSubstring2 = "";
        if (iIndexOf == -1) {
            strSubstring = "";
        } else {
            strSubstring = str.substring(iIndexOf + 1);
            str = str.substring(0, iIndexOf);
        }
        int iIndexOf2 = strSubstring.indexOf(BaseLocale.SEP);
        if (iIndexOf2 != -1) {
            strSubstring2 = strSubstring.substring(iIndexOf2 + 1);
            strSubstring = strSubstring.substring(0, iIndexOf2);
        }
        return new Locale(str, strSubstring, strSubstring2);
    }

    /* JADX WARN: Code duplicated, block: B:94:0x0149  */
    public static String chineseNumber(long j, ChineseDigits chineseDigits) {
        char c;
        long j2 = j;
        if (j2 < 0) {
            j2 = -j2;
        }
        if (j2 <= 10) {
            if (j2 == 2) {
                return String.valueOf(chineseDigits.liang);
            }
            return String.valueOf(chineseDigits.digits[(int) j2]);
        }
        char[] cArr = new char[40];
        char[] charArray = String.valueOf(j2).toCharArray();
        int length = charArray.length;
        int i = -1;
        int i2 = 40;
        int i3 = -1;
        int i4 = -1;
        boolean z = true;
        boolean z2 = false;
        while (true) {
            length += i;
            if (length < 0) {
                break;
            }
            if (i3 == i) {
                if (i4 != i) {
                    i2--;
                    cArr[i2] = chineseDigits.levels[i4];
                    z2 = false;
                    z = true;
                }
                i3++;
                c = '*';
            } else {
                i2--;
                c = '*';
                int i5 = i3 + 1;
                cArr[i2] = chineseDigits.units[i3];
                if (i5 == 3) {
                    i4++;
                    i3 = -1;
                } else {
                    i3 = i5;
                }
            }
            int i6 = charArray[length] - '0';
            if (i6 == 0) {
                if (i2 < 39 && i3 != 0) {
                    cArr[i2] = c;
                }
                if (z || z2) {
                    i2--;
                    cArr[i2] = c;
                } else {
                    i2--;
                    cArr[i2] = chineseDigits.digits[0];
                    z2 = i3 == 1;
                    z = true;
                }
            } else {
                i2--;
                cArr[i2] = chineseDigits.digits[i6];
                z = false;
            }
            i = -1;
        }
        char c2 = '*';
        if (j2 > AnimationKt.MillisToNanos) {
            int i7 = 37;
            boolean z3 = true;
            while (cArr[i7] != '0') {
                i7 -= 8;
                z3 = !z3;
                if (i7 <= i2) {
                    break;
                }
                c2 = '*';
            }
            int i8 = 33;
            while (true) {
                if (cArr[i8] == chineseDigits.digits[0] && !z3) {
                    cArr[i8] = c2;
                }
                i8 -= 8;
                z3 = !z3;
                if (i8 <= i2) {
                    break;
                }
                c2 = '*';
            }
            if (j2 >= 100000000) {
                int i9 = 32;
                while (true) {
                    int i10 = i9 - 1;
                    int iMax = Math.max(i2 - 1, i9 - 8);
                    while (true) {
                        if (i10 > iMax) {
                            char c3 = c2;
                            if (cArr[i10] != c3) {
                                break;
                            }
                            i10--;
                            c2 = c3;
                        } else {
                            char c4 = c2;
                            char c5 = cArr[i9 + 1];
                            if (c5 != c4 && c5 != chineseDigits.digits[0]) {
                                cArr[i9] = chineseDigits.digits[0];
                                break;
                            }
                            cArr[i9] = c4;
                            break;
                        }
                    }
                    i9 -= 8;
                    if (i9 <= i2) {
                        break;
                    }
                    c2 = '*';
                }
            }
        }
        for (int i11 = i2; i11 < 40; i11++) {
            if (cArr[i11] == chineseDigits.digits[2] && (i11 >= 39 || cArr[i11 + 1] != chineseDigits.units[0])) {
                if (i11 > i2) {
                    int i12 = i11 - 1;
                    if (cArr[i12] != chineseDigits.units[0] && cArr[i12] != chineseDigits.digits[0] && cArr[i12] != '*') {
                        cArr[i11] = chineseDigits.liang;
                    }
                } else {
                    cArr[i11] = chineseDigits.liang;
                }
            }
        }
        if (cArr[i2] == chineseDigits.digits[1] && (chineseDigits.ko || cArr[i2 + 1] == chineseDigits.units[0])) {
            i2++;
        }
        int i13 = i2;
        int i14 = i13;
        while (i13 < 40) {
            char c6 = cArr[i13];
            if (c6 != '*') {
                cArr[i14] = c6;
                i14++;
            }
            i13++;
        }
        return new String(cArr, i2, i14 - i2);
    }

    public static class ChineseDigits {
        final char[] digits;
        final boolean ko;
        final char[] levels;
        final char liang;
        final char[] units;
        public static final ChineseDigits DEBUG = new ChineseDigits("0123456789s", "sbq", "WYZ", 'L', false);
        public static final ChineseDigits TRADITIONAL = new ChineseDigits("零一二三四五六七八九十", "十百千", "萬億兆", 20841, false);
        public static final ChineseDigits SIMPLIFIED = new ChineseDigits("零一二三四五六七八九十", "十百千", "万亿兆", 20004, false);
        public static final ChineseDigits KOREAN = new ChineseDigits("영일이삼사오육칠팔구십", "십백천", "만억?", 51060, true);

        ChineseDigits(String str, String str2, String str3, char c, boolean z) {
            this.digits = str.toCharArray();
            this.units = str2.toCharArray();
            this.levels = str3.toCharArray();
            this.liang = c;
            this.ko = z;
        }
    }
}
