package com.ibm.icu.impl.number.parse;

import androidx.collection.SieveCacheKt;
import com.ibm.icu.impl.StaticUnicodeSets;
import com.ibm.icu.impl.StringSegment;
import com.ibm.icu.impl.number.DecimalQuantity_DualStorageBCD;
import com.ibm.icu.impl.number.Grouper;
import com.ibm.icu.lang.UCharacter;
import com.ibm.icu.text.DecimalFormatSymbols;
import com.ibm.icu.text.UnicodeSet;

/* JADX INFO: loaded from: classes4.dex */
public class DecimalMatcher implements NumberParseMatcher {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private final String decimalSeparator;
    private final UnicodeSet decimalUniSet;
    private final String[] digitStrings;
    private final int grouping1;
    private final int grouping2;
    private final boolean groupingDisabled;
    private final String groupingSeparator;
    private final UnicodeSet groupingUniSet;
    private final boolean integerOnly;
    private final UnicodeSet leadSet;
    private final boolean requireGroupingMatch;
    private final UnicodeSet separatorSet;

    @Override // com.ibm.icu.impl.number.parse.NumberParseMatcher
    public void postProcess(ParsedNumber parsedNumber) {
    }

    public static DecimalMatcher getInstance(DecimalFormatSymbols decimalFormatSymbols, Grouper grouper, int i) {
        return new DecimalMatcher(decimalFormatSymbols, grouper, i);
    }

    private DecimalMatcher(DecimalFormatSymbols decimalFormatSymbols, Grouper grouper, int i) {
        if ((i & 2) != 0) {
            this.groupingSeparator = decimalFormatSymbols.getMonetaryGroupingSeparatorString();
            this.decimalSeparator = decimalFormatSymbols.getMonetaryDecimalSeparatorString();
        } else {
            this.groupingSeparator = decimalFormatSymbols.getGroupingSeparatorString();
            this.decimalSeparator = decimalFormatSymbols.getDecimalSeparatorString();
        }
        boolean z = (i & 4) != 0;
        StaticUnicodeSets.Key key = z ? StaticUnicodeSets.Key.STRICT_ALL_SEPARATORS : StaticUnicodeSets.Key.ALL_SEPARATORS;
        UnicodeSet unicodeSet = StaticUnicodeSets.get(key);
        this.groupingUniSet = unicodeSet;
        StaticUnicodeSets.Key keyChooseFrom = StaticUnicodeSets.chooseFrom(this.decimalSeparator, z ? StaticUnicodeSets.Key.STRICT_COMMA : StaticUnicodeSets.Key.COMMA, z ? StaticUnicodeSets.Key.STRICT_PERIOD : StaticUnicodeSets.Key.PERIOD);
        if (keyChooseFrom != null) {
            this.decimalUniSet = StaticUnicodeSets.get(keyChooseFrom);
        } else if (!this.decimalSeparator.isEmpty()) {
            this.decimalUniSet = new UnicodeSet().add(this.decimalSeparator.codePointAt(0)).freeze();
        } else {
            this.decimalUniSet = UnicodeSet.EMPTY;
        }
        if (key != null && keyChooseFrom != null) {
            this.separatorSet = unicodeSet;
            this.leadSet = StaticUnicodeSets.get(z ? StaticUnicodeSets.Key.DIGITS_OR_ALL_SEPARATORS : StaticUnicodeSets.Key.DIGITS_OR_STRICT_ALL_SEPARATORS);
        } else {
            this.separatorSet = new UnicodeSet().addAll(unicodeSet).addAll(this.decimalUniSet).freeze();
            this.leadSet = null;
        }
        int codePointZero = decimalFormatSymbols.getCodePointZero();
        if (codePointZero == -1 || !UCharacter.isDigit(codePointZero) || UCharacter.digit(codePointZero) != 0) {
            this.digitStrings = decimalFormatSymbols.getDigitStringsLocal();
        } else {
            this.digitStrings = null;
        }
        this.requireGroupingMatch = (i & 8) != 0;
        this.groupingDisabled = (i & 32) != 0;
        this.integerOnly = (i & 16) != 0;
        this.grouping1 = grouper.getPrimary();
        this.grouping2 = grouper.getSecondary();
    }

    @Override // com.ibm.icu.impl.number.parse.NumberParseMatcher
    public boolean match(StringSegment stringSegment, ParsedNumber parsedNumber) {
        return match(stringSegment, parsedNumber, 0);
    }

    /* JADX WARN: Code duplicated, block: B:115:0x0177 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:137:0x01b3 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:139:0x01b6  */
    /* JADX WARN: Code duplicated, block: B:146:0x01c7 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:148:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:151:0x01e6 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:152:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:153:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:154:0x01f0 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:157:0x01fb  */
    /* JADX WARN: Code duplicated, block: B:159:0x01fe  */
    /* JADX WARN: Code duplicated, block: B:163:0x020b A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:167:0x0212  */
    /* JADX WARN: Code duplicated, block: B:168:0x0214  */
    /* JADX WARN: Code duplicated, block: B:172:0x021d  */
    /* JADX WARN: Code duplicated, block: B:175:0x0222  */
    /* JADX WARN: Code duplicated, block: B:177:0x0228  */
    /* JADX WARN: Code duplicated, block: B:189:0x024c  */
    /* JADX WARN: Code duplicated, block: B:190:0x0252  */
    /* JADX WARN: Code duplicated, block: B:191:0x025c  */
    /* JADX WARN: Code duplicated, block: B:193:0x0261  */
    /* JADX WARN: Code duplicated, block: B:196:0x0270 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:206:0x01b1 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:89:0x012b  */
    public boolean match(StringSegment stringSegment, ParsedNumber parsedNumber, int i) {
        int i2;
        int i3;
        boolean zValidateGroup;
        boolean zValidateGroup2;
        boolean z;
        boolean z2;
        int i4;
        byte bDigit;
        String str;
        byte b;
        boolean z3;
        boolean z4;
        boolean z5;
        boolean z6;
        boolean zValidateGroup3;
        if (parsedNumber.seenNumber() && i == 0) {
            return false;
        }
        int offset = stringSegment.getOffset();
        int i5 = 0;
        int i6 = 0;
        int i7 = 0;
        int i8 = 0;
        boolean z7 = false;
        DecimalQuantity_DualStorageBCD decimalQuantity_DualStorageBCD = null;
        String string = null;
        String string2 = null;
        int i9 = -1;
        int i10 = -1;
        int i11 = -1;
        while (true) {
            if (stringSegment.length() > 0) {
                int codePoint = stringSegment.getCodePoint();
                if (UCharacter.isDigit(codePoint)) {
                    stringSegment.adjustOffset(Character.charCount(codePoint));
                    bDigit = (byte) UCharacter.digit(codePoint);
                } else {
                    bDigit = -1;
                }
                DecimalQuantity_DualStorageBCD decimalQuantity_DualStorageBCD2 = decimalQuantity_DualStorageBCD;
                if (bDigit == -1 && this.digitStrings != null) {
                    byte b2 = bDigit;
                    int i12 = 0;
                    z7 = false;
                    while (true) {
                        String[] strArr = this.digitStrings;
                        str = string;
                        if (i12 >= strArr.length) {
                            b = b2;
                            break;
                        }
                        String str2 = strArr[i12];
                        if (!str2.isEmpty()) {
                            int commonPrefixLength = stringSegment.getCommonPrefixLength(str2);
                            if (commonPrefixLength == str2.length()) {
                                stringSegment.adjustOffset(commonPrefixLength);
                                b = (byte) i12;
                                break;
                            }
                            z7 = z7 || commonPrefixLength == stringSegment.length();
                        }
                        i12++;
                        string = str;
                    }
                } else {
                    str = string;
                    b = bDigit;
                    z7 = false;
                }
                if (b >= 0) {
                    decimalQuantity_DualStorageBCD = decimalQuantity_DualStorageBCD2 == null ? new DecimalQuantity_DualStorageBCD() : decimalQuantity_DualStorageBCD2;
                    decimalQuantity_DualStorageBCD.appendDigit(b, 0, true);
                    i7++;
                    if (str != null) {
                        i6++;
                    }
                    string = str;
                } else {
                    if (str != null || this.decimalSeparator.isEmpty()) {
                        string = str;
                        z3 = false;
                    } else {
                        int commonPrefixLength2 = stringSegment.getCommonPrefixLength(this.decimalSeparator);
                        boolean z8 = z7 || commonPrefixLength2 == stringSegment.length();
                        if (commonPrefixLength2 == this.decimalSeparator.length()) {
                            string = this.decimalSeparator;
                            z7 = z8;
                            z3 = true;
                        } else {
                            z7 = z8;
                            string = str;
                            z3 = false;
                        }
                    }
                    if (string2 != null) {
                        int commonPrefixLength3 = stringSegment.getCommonPrefixLength(string2);
                        z4 = z3;
                        z7 = z7 || commonPrefixLength3 == stringSegment.length();
                        z5 = commonPrefixLength3 == string2.length();
                        if (this.groupingDisabled && string2 == null && string == null && !this.groupingSeparator.isEmpty()) {
                            int commonPrefixLength4 = stringSegment.getCommonPrefixLength(this.groupingSeparator);
                            z6 = z5;
                            z7 = z7 || commonPrefixLength4 == stringSegment.length();
                            if (commonPrefixLength4 == this.groupingSeparator.length()) {
                                string2 = this.groupingSeparator;
                                z6 = true;
                            }
                        } else {
                            z6 = z5;
                        }
                        if (!z6 && string == null && this.decimalUniSet.contains(codePoint)) {
                            string = UCharacter.toString(codePoint);
                            z4 = true;
                        }
                        if (!this.groupingDisabled && string2 == null && string == null && this.groupingUniSet.contains(codePoint)) {
                            string2 = UCharacter.toString(codePoint);
                            z6 = true;
                        }
                        if ((!z4 || z6) && ((!z4 || !this.integerOnly) && (i8 != 2 || !z6))) {
                            zValidateGroup3 = validateGroup(i9, i10, false);
                            boolean zValidateGroup4 = validateGroup(i8, i7, true);
                            if (zValidateGroup3 || (z4 && !zValidateGroup4)) {
                                if ((z6 || i7 != 0) && this.requireGroupingMatch) {
                                    i2 = 2;
                                    decimalQuantity_DualStorageBCD = null;
                                }
                                if (i8 == i2 && i7 == 0) {
                                    stringSegment.setOffset(i5);
                                    i8 = i9;
                                    i7 = i10;
                                    i5 = i11;
                                    i3 = -1;
                                    i9 = 0;
                                    i10 = 1;
                                    z7 = true;
                                } else {
                                    i3 = i11;
                                }
                                zValidateGroup = validateGroup(i9, i10, false);
                                zValidateGroup2 = validateGroup(i8, i7, true);
                                if (!this.requireGroupingMatch) {
                                    if (!zValidateGroup) {
                                        stringSegment.setOffset(i3);
                                        i4 = i10 + i7;
                                    } else if (!zValidateGroup2 || (i9 == 0 && i10 == 0)) {
                                        i4 = 0;
                                    } else {
                                        stringSegment.setOffset(i5);
                                        i4 = i7;
                                        z7 = true;
                                    }
                                    if (i4 != 0) {
                                        decimalQuantity_DualStorageBCD.adjustMagnitude(-i4);
                                        decimalQuantity_DualStorageBCD.truncate();
                                    }
                                    zValidateGroup = true;
                                    zValidateGroup2 = true;
                                }
                                if (i8 != 2 && (!zValidateGroup || !zValidateGroup2)) {
                                    decimalQuantity_DualStorageBCD = null;
                                }
                                if (decimalQuantity_DualStorageBCD == null) {
                                    if (!z7 || stringSegment.length() == 0) {
                                        z2 = true;
                                    } else {
                                        z2 = false;
                                    }
                                    stringSegment.setOffset(offset);
                                    return z2;
                                }
                                decimalQuantity_DualStorageBCD.adjustMagnitude(-i6);
                                if (i == 0 && stringSegment.getOffset() != offset) {
                                    if (decimalQuantity_DualStorageBCD.fitsInLong()) {
                                        z = false;
                                        long j = decimalQuantity_DualStorageBCD.toLong(false);
                                        if (j <= SieveCacheKt.NodeLinkMask) {
                                            try {
                                                parsedNumber.quantity.adjustMagnitude(((int) j) * i);
                                            } catch (ArithmeticException unused) {
                                                if (i == -1) {
                                                    parsedNumber.quantity.clear();
                                                } else {
                                                    parsedNumber.quantity = null;
                                                    parsedNumber.flags |= 128;
                                                }
                                            }
                                        }
                                    } else {
                                        z = false;
                                    }
                                    if (i == -1) {
                                        parsedNumber.quantity.clear();
                                    } else {
                                        parsedNumber.quantity = null;
                                        parsedNumber.flags |= 128;
                                    }
                                } else {
                                    z = false;
                                    parsedNumber.quantity = decimalQuantity_DualStorageBCD;
                                }
                                if (string != null) {
                                    parsedNumber.flags |= 32;
                                }
                                parsedNumber.setCharsConsumed(stringSegment);
                                if (stringSegment.length() != 0 || z7) {
                                    return true;
                                }
                                return z;
                            }
                            if (!this.requireGroupingMatch || i7 != 0 || i8 != 1) {
                                i9 = z4 ? -1 : i8;
                                int offset2 = i7 != 0 ? stringSegment.getOffset() : i5;
                                i8 = z6 ? 1 : 2;
                                if (z6) {
                                    stringSegment.adjustOffset(string2.length());
                                } else {
                                    stringSegment.adjustOffset(string.length());
                                }
                                i11 = i5;
                                i10 = i7;
                                decimalQuantity_DualStorageBCD = decimalQuantity_DualStorageBCD2;
                                i7 = 0;
                                i5 = offset2;
                            }
                        }
                        decimalQuantity_DualStorageBCD = decimalQuantity_DualStorageBCD2;
                    } else {
                        z4 = z3;
                    }
                    if (this.groupingDisabled) {
                        z6 = z5;
                    } else {
                        z6 = z5;
                    }
                    if (!z6) {
                        string = UCharacter.toString(codePoint);
                        z4 = true;
                    }
                    if (!this.groupingDisabled) {
                        string2 = UCharacter.toString(codePoint);
                        z6 = true;
                    }
                    if (!z4) {
                        zValidateGroup3 = validateGroup(i9, i10, false);
                        boolean zValidateGroup5 = validateGroup(i8, i7, true);
                        if (zValidateGroup3) {
                        }
                        if (z6) {
                            i2 = 2;
                            decimalQuantity_DualStorageBCD = null;
                        } else {
                            i2 = 2;
                            decimalQuantity_DualStorageBCD = null;
                        }
                    } else {
                        zValidateGroup3 = validateGroup(i9, i10, false);
                        boolean zValidateGroup6 = validateGroup(i8, i7, true);
                        if (zValidateGroup3) {
                        }
                        if (z6) {
                            i2 = 2;
                            decimalQuantity_DualStorageBCD = null;
                        } else {
                            i2 = 2;
                            decimalQuantity_DualStorageBCD = null;
                        }
                    }
                    if (i8 == i2) {
                        i3 = i11;
                    } else {
                        i3 = i11;
                    }
                    zValidateGroup = validateGroup(i9, i10, false);
                    zValidateGroup2 = validateGroup(i8, i7, true);
                    if (!this.requireGroupingMatch) {
                        if (!zValidateGroup) {
                            stringSegment.setOffset(i3);
                            i4 = i10 + i7;
                        } else if (zValidateGroup2) {
                            i4 = 0;
                        } else {
                            i4 = 0;
                        }
                        if (i4 != 0) {
                            decimalQuantity_DualStorageBCD.adjustMagnitude(-i4);
                            decimalQuantity_DualStorageBCD.truncate();
                        }
                        zValidateGroup = true;
                        zValidateGroup2 = true;
                    }
                    if (i8 != 2) {
                        decimalQuantity_DualStorageBCD = null;
                    }
                    if (decimalQuantity_DualStorageBCD == null) {
                        if (z7) {
                            z2 = true;
                        } else {
                            z2 = true;
                        }
                        stringSegment.setOffset(offset);
                        return z2;
                    }
                    decimalQuantity_DualStorageBCD.adjustMagnitude(-i6);
                    if (i == 0) {
                        z = false;
                        parsedNumber.quantity = decimalQuantity_DualStorageBCD;
                    } else {
                        z = false;
                        parsedNumber.quantity = decimalQuantity_DualStorageBCD;
                    }
                    if (string != null) {
                        parsedNumber.flags |= 32;
                    }
                    parsedNumber.setCharsConsumed(stringSegment);
                    if (stringSegment.length() != 0) {
                    }
                    return true;
                }
            }
            i2 = 2;
            if (i8 == i2) {
                i3 = i11;
            } else {
                i3 = i11;
            }
            zValidateGroup = validateGroup(i9, i10, false);
            zValidateGroup2 = validateGroup(i8, i7, true);
            if (!this.requireGroupingMatch) {
                if (!zValidateGroup) {
                    stringSegment.setOffset(i3);
                    i4 = i10 + i7;
                } else if (zValidateGroup2) {
                    i4 = 0;
                } else {
                    i4 = 0;
                }
                if (i4 != 0) {
                    decimalQuantity_DualStorageBCD.adjustMagnitude(-i4);
                    decimalQuantity_DualStorageBCD.truncate();
                }
                zValidateGroup = true;
                zValidateGroup2 = true;
            }
            if (i8 != 2) {
                decimalQuantity_DualStorageBCD = null;
            }
            if (decimalQuantity_DualStorageBCD == null) {
                if (z7) {
                    z2 = true;
                } else {
                    z2 = true;
                }
                stringSegment.setOffset(offset);
                return z2;
            }
            decimalQuantity_DualStorageBCD.adjustMagnitude(-i6);
            if (i == 0) {
                z = false;
                parsedNumber.quantity = decimalQuantity_DualStorageBCD;
            } else {
                z = false;
                parsedNumber.quantity = decimalQuantity_DualStorageBCD;
            }
            if (string != null) {
                parsedNumber.flags |= 32;
            }
            parsedNumber.setCharsConsumed(stringSegment);
            if (stringSegment.length() != 0) {
            }
            return true;
        }
    }

    private boolean validateGroup(int i, int i2, boolean z) {
        if (!this.requireGroupingMatch) {
            return (i == 1 && i2 == 1) ? false : true;
        }
        if (i == -1) {
            return true;
        }
        if (i == 0) {
            if (z) {
                return true;
            }
            return i2 != 0 && i2 <= this.grouping2;
        }
        if (i != 1) {
            return true;
        }
        if (z) {
            return i2 == this.grouping1;
        }
        return i2 == this.grouping2;
    }

    @Override // com.ibm.icu.impl.number.parse.NumberParseMatcher
    public boolean smokeTest(StringSegment stringSegment) {
        UnicodeSet unicodeSet;
        if (this.digitStrings == null && (unicodeSet = this.leadSet) != null) {
            return stringSegment.startsWith(unicodeSet);
        }
        if (stringSegment.startsWith(this.separatorSet) || UCharacter.isDigit(stringSegment.getCodePoint())) {
            return true;
        }
        if (this.digitStrings == null) {
            return false;
        }
        int i = 0;
        while (true) {
            String[] strArr = this.digitStrings;
            if (i >= strArr.length) {
                return false;
            }
            if (stringSegment.startsWith(strArr[i])) {
                return true;
            }
            i++;
        }
    }

    public String toString() {
        return "<DecimalMatcher>";
    }
}
