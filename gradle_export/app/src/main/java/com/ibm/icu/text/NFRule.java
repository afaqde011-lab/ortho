package com.ibm.icu.text;

import com.ibm.icu.impl.PatternProps;
import com.ibm.icu.impl.PatternTokenizer;
import com.ibm.icu.util.ULocale;
import java.text.FieldPosition;
import java.text.ParsePosition;
import java.util.List;
import java.util.Objects;
import kotlin.text.Typography;
import org.apache.commons.io.IOUtils;

/* JADX INFO: loaded from: classes5.dex */
final class NFRule {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    static final int DEFAULT_RULE = -4;
    static final int IMPROPER_FRACTION_RULE = -2;
    static final int INFINITY_RULE = -5;
    static final int NAN_RULE = -6;
    static final int NEGATIVE_NUMBER_RULE = -1;
    static final int PROPER_FRACTION_RULE = -3;
    private long baseValue;
    final RuleBasedNumberFormat formatter;
    private String ruleText;
    static final Long ZERO = 0L;
    private static final String[] RULE_PREFIXES = {"<<", "<%", "<#", "<0", ">>", ">%", ">#", ">0", "=%", "=#", "=0"};
    private int radix = 10;
    private short exponent = 0;
    private char decimalPoint = 0;
    private PluralFormat rulePatternFormat = null;
    private NFSubstitution sub1 = null;
    private NFSubstitution sub2 = null;

    public int hashCode() {
        return 42;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x007a  */
    /* JADX WARN: Code duplicated, block: B:31:0x0085  */
    /* JADX WARN: Code duplicated, block: B:33:0x008d  */
    /* JADX WARN: Code duplicated, block: B:34:0x0095  */
    /* JADX WARN: Code duplicated, block: B:36:0x0099  */
    /* JADX WARN: Code duplicated, block: B:37:0x009e  */
    /* JADX WARN: Code duplicated, block: B:39:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:42:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:45:0x00c5  */
    /* JADX WARN: Code duplicated, block: B:60:0x010e  */
    public static void makeRules(String str, NFRuleSet nFRuleSet, NFRule nFRule, RuleBasedNumberFormat ruleBasedNumberFormat, List<NFRule> list) {
        long j;
        StringBuilder sb;
        NFRule nFRule2;
        long j2;
        int i;
        NFRule nFRule3 = new NFRule(ruleBasedNumberFormat, str);
        String str2 = nFRule3.ruleText;
        int iIndexOf = str2.indexOf(91);
        int iIndexOf2 = iIndexOf < 0 ? -1 : str2.indexOf(93);
        if (iIndexOf2 >= 0 && iIndexOf <= iIndexOf2) {
            long j3 = nFRule3.baseValue;
            if (j3 == -3 || j3 == -1 || j3 == -5 || j3 == -6) {
                j = 0;
                nFRule3.extractSubstitutions(nFRuleSet, str2, nFRule);
            } else {
                StringBuilder sb2 = new StringBuilder();
                int iIndexOf3 = str2.indexOf(124);
                long j4 = nFRule3.baseValue;
                j = 0;
                NFRule nFRule4 = null;
                if (j4 <= 0 || j4 % power(nFRule3.radix, nFRule3.exponent) != 0) {
                    long j5 = nFRule3.baseValue;
                    if (j5 == -2 || j5 == -4) {
                        nFRule2 = new NFRule(ruleBasedNumberFormat, null);
                        j2 = nFRule3.baseValue;
                        if (j2 >= 0) {
                            nFRule2.baseValue = j2;
                            if (!nFRuleSet.isFractionSet()) {
                                nFRule3.baseValue++;
                            }
                        } else if (j2 == -2) {
                            nFRule2.baseValue = -3L;
                        } else if (j2 == -4) {
                            nFRule2.baseValue = j2;
                            nFRule3.baseValue = -2L;
                        }
                        nFRule2.radix = nFRule3.radix;
                        nFRule2.exponent = nFRule3.exponent;
                        sb = sb2;
                        sb.append((CharSequence) str2, 0, iIndexOf);
                        if (iIndexOf3 >= 0) {
                            sb.append((CharSequence) str2, iIndexOf3 + 1, iIndexOf2);
                        }
                        i = iIndexOf2 + 1;
                        if (i < str2.length()) {
                            sb.append((CharSequence) str2, i, str2.length());
                        }
                        nFRule2.extractSubstitutions(nFRuleSet, sb.toString(), nFRule);
                        nFRule4 = nFRule2;
                    } else {
                        sb = sb2;
                    }
                } else {
                    nFRule2 = new NFRule(ruleBasedNumberFormat, null);
                    j2 = nFRule3.baseValue;
                    if (j2 >= 0) {
                        nFRule2.baseValue = j2;
                        if (!nFRuleSet.isFractionSet()) {
                            nFRule3.baseValue++;
                        }
                    } else if (j2 == -2) {
                        nFRule2.baseValue = -3L;
                    } else if (j2 == -4) {
                        nFRule2.baseValue = j2;
                        nFRule3.baseValue = -2L;
                    }
                    nFRule2.radix = nFRule3.radix;
                    nFRule2.exponent = nFRule3.exponent;
                    sb = sb2;
                    sb.append((CharSequence) str2, 0, iIndexOf);
                    if (iIndexOf3 >= 0) {
                        sb.append((CharSequence) str2, iIndexOf3 + 1, iIndexOf2);
                    }
                    i = iIndexOf2 + 1;
                    if (i < str2.length()) {
                        sb.append((CharSequence) str2, i, str2.length());
                    }
                    nFRule2.extractSubstitutions(nFRuleSet, sb.toString(), nFRule);
                    nFRule4 = nFRule2;
                }
                sb.setLength(0);
                sb.append((CharSequence) str2, 0, iIndexOf);
                if (iIndexOf3 >= 0) {
                    sb.append((CharSequence) str2, iIndexOf + 1, iIndexOf3);
                } else {
                    sb.append((CharSequence) str2, iIndexOf + 1, iIndexOf2);
                }
                int i2 = iIndexOf2 + 1;
                if (i2 < str2.length()) {
                    sb.append(str2.substring(i2));
                }
                nFRule3.extractSubstitutions(nFRuleSet, sb.toString(), nFRule);
                if (nFRule4 != null) {
                    if (nFRule4.baseValue >= 0) {
                        list.add(nFRule4);
                    } else {
                        nFRuleSet.setNonNumericalRule(nFRule4);
                    }
                }
            }
        } else {
            j = 0;
            nFRule3.extractSubstitutions(nFRuleSet, str2, nFRule);
        }
        if (nFRule3.baseValue >= j) {
            list.add(nFRule3);
        } else {
            nFRuleSet.setNonNumericalRule(nFRule3);
        }
    }

    public NFRule(RuleBasedNumberFormat ruleBasedNumberFormat, String str) {
        this.ruleText = null;
        this.formatter = ruleBasedNumberFormat;
        this.ruleText = str != null ? parseRuleDescriptor(str) : null;
    }

    /* JADX WARN: Code duplicated, block: B:65:0x010a  */
    /* JADX WARN: Code duplicated, block: B:67:0x0112  */
    /* JADX WARN: Code duplicated, block: B:68:0x0118  */
    /* JADX WARN: Code duplicated, block: B:70:0x011b  */
    /* JADX WARN: Code duplicated, block: B:73:0x012c  */
    /* JADX WARN: Code duplicated, block: B:75:0x012f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:77:0x013d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:78:0x013f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:80:0x014d  */
    /* JADX WARN: Code duplicated, block: B:82:0x0155  */
    /* JADX WARN: Code duplicated, block: B:83:0x015b  */
    /* JADX WARN: Code duplicated, block: B:85:0x0163  */
    private String parseRuleDescriptor(String str) {
        short s;
        String strSubstring = str;
        int iIndexOf = strSubstring.indexOf(":");
        if (iIndexOf != -1) {
            String strSubstring2 = strSubstring.substring(0, iIndexOf);
            int i = iIndexOf + 1;
            while (i < strSubstring.length() && PatternProps.isWhiteSpace(strSubstring.charAt(i))) {
                i++;
            }
            strSubstring = strSubstring.substring(i);
            int length = strSubstring2.length();
            char cCharAt = strSubstring2.charAt(0);
            char cCharAt2 = strSubstring2.charAt(length - 1);
            if (cCharAt >= '0') {
                char c = '9';
                if (cCharAt <= '9' && cCharAt2 != 'x') {
                    int i2 = 0;
                    char cCharAt3 = 0;
                    long j = 0;
                    while (i2 < length) {
                        cCharAt3 = strSubstring2.charAt(i2);
                        if (cCharAt3 >= '0' && cCharAt3 <= '9') {
                            j = (j * 10) + ((long) (cCharAt3 - '0'));
                        } else {
                            if (cCharAt3 == '/' || cCharAt3 == '>') {
                                break;
                            }
                            if (!PatternProps.isWhiteSpace(cCharAt3) && cCharAt3 != ',' && cCharAt3 != '.') {
                                throw new IllegalArgumentException("Illegal character " + cCharAt3 + " in rule descriptor");
                            }
                        }
                        i2++;
                    }
                    setBaseValue(j);
                    if (cCharAt3 == '/') {
                        i2++;
                        long j2 = 0;
                        while (i2 < length) {
                            cCharAt3 = strSubstring2.charAt(i2);
                            if (cCharAt3 >= '0' && cCharAt3 <= c) {
                                j2 = (j2 * 10) + ((long) (cCharAt3 - '0'));
                            } else {
                                if (cCharAt3 == '>') {
                                    break;
                                }
                                if (!PatternProps.isWhiteSpace(cCharAt3) && cCharAt3 != ',' && cCharAt3 != '.') {
                                    throw new IllegalArgumentException("Illegal character " + cCharAt3 + " in rule descriptor");
                                }
                            }
                            i2++;
                            c = '9';
                        }
                        int i3 = (int) j2;
                        this.radix = i3;
                        if (i3 == 0) {
                            throw new IllegalArgumentException("Rule can't have radix of 0");
                        }
                        this.exponent = expectedExponent();
                    }
                    if (cCharAt3 == '>') {
                        while (i2 < length) {
                            if (strSubstring2.charAt(i2) == '>' && (s = this.exponent) > 0) {
                                this.exponent = (short) (s - 1);
                                i2++;
                            } else {
                                throw new IllegalArgumentException("Illegal character in rule descriptor");
                            }
                        }
                    }
                } else if (strSubstring2.equals("-x")) {
                    setBaseValue(-1L);
                } else if (length == 3) {
                    if (cCharAt != '0' && cCharAt2 == 'x') {
                        setBaseValue(-3L);
                        this.decimalPoint = strSubstring2.charAt(1);
                    } else if (cCharAt != 'x' && cCharAt2 == 'x') {
                        setBaseValue(-2L);
                        this.decimalPoint = strSubstring2.charAt(1);
                    } else if (cCharAt != 'x' && cCharAt2 == '0') {
                        setBaseValue(-4L);
                        this.decimalPoint = strSubstring2.charAt(1);
                    } else if (strSubstring2.equals("NaN")) {
                        setBaseValue(-6L);
                    } else if (strSubstring2.equals("Inf")) {
                        setBaseValue(-5L);
                    }
                }
            } else if (strSubstring2.equals("-x")) {
                setBaseValue(-1L);
            } else if (length == 3) {
                if (cCharAt != '0') {
                    if (cCharAt != 'x') {
                        if (cCharAt != 'x') {
                            if (strSubstring2.equals("NaN")) {
                                setBaseValue(-6L);
                            } else if (strSubstring2.equals("Inf")) {
                                setBaseValue(-5L);
                            }
                        } else if (strSubstring2.equals("NaN")) {
                            setBaseValue(-6L);
                        } else if (strSubstring2.equals("Inf")) {
                            setBaseValue(-5L);
                        }
                    } else if (cCharAt != 'x') {
                        if (strSubstring2.equals("NaN")) {
                            setBaseValue(-6L);
                        } else if (strSubstring2.equals("Inf")) {
                            setBaseValue(-5L);
                        }
                    } else if (strSubstring2.equals("NaN")) {
                        setBaseValue(-6L);
                    } else if (strSubstring2.equals("Inf")) {
                        setBaseValue(-5L);
                    }
                } else if (cCharAt != 'x') {
                    if (cCharAt != 'x') {
                        if (strSubstring2.equals("NaN")) {
                            setBaseValue(-6L);
                        } else if (strSubstring2.equals("Inf")) {
                            setBaseValue(-5L);
                        }
                    } else if (strSubstring2.equals("NaN")) {
                        setBaseValue(-6L);
                    } else if (strSubstring2.equals("Inf")) {
                        setBaseValue(-5L);
                    }
                } else if (cCharAt != 'x') {
                    if (strSubstring2.equals("NaN")) {
                        setBaseValue(-6L);
                    } else if (strSubstring2.equals("Inf")) {
                        setBaseValue(-5L);
                    }
                } else if (strSubstring2.equals("NaN")) {
                    setBaseValue(-6L);
                } else if (strSubstring2.equals("Inf")) {
                    setBaseValue(-5L);
                }
            }
        }
        return (strSubstring.isEmpty() || strSubstring.charAt(0) != '\'') ? strSubstring : strSubstring.substring(1);
    }

    private void extractSubstitutions(NFRuleSet nFRuleSet, String str, NFRule nFRule) {
        PluralRules.PluralType pluralType;
        this.ruleText = str;
        NFSubstitution nFSubstitutionExtractSubstitution = extractSubstitution(nFRuleSet, nFRule);
        this.sub1 = nFSubstitutionExtractSubstitution;
        if (nFSubstitutionExtractSubstitution == null) {
            this.sub2 = null;
        } else {
            this.sub2 = extractSubstitution(nFRuleSet, nFRule);
        }
        String str2 = this.ruleText;
        int iIndexOf = str2.indexOf("$(");
        int iIndexOf2 = iIndexOf >= 0 ? str2.indexOf(")$", iIndexOf) : -1;
        if (iIndexOf2 >= 0) {
            int iIndexOf3 = str2.indexOf(44, iIndexOf);
            if (iIndexOf3 < 0) {
                throw new IllegalArgumentException("Rule \"" + str2 + "\" does not have a defined type");
            }
            String strSubstring = this.ruleText.substring(iIndexOf + 2, iIndexOf3);
            if ("cardinal".equals(strSubstring)) {
                pluralType = PluralRules.PluralType.CARDINAL;
            } else if ("ordinal".equals(strSubstring)) {
                pluralType = PluralRules.PluralType.ORDINAL;
            } else {
                throw new IllegalArgumentException(strSubstring + " is an unknown type");
            }
            this.rulePatternFormat = this.formatter.createPluralFormat(pluralType, str2.substring(iIndexOf3 + 1, iIndexOf2));
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0042  */
    private NFSubstitution extractSubstitution(NFRuleSet nFRuleSet, NFRule nFRule) {
        int i;
        int iIndexOfAnyRulePrefix = indexOfAnyRulePrefix(this.ruleText);
        if (iIndexOfAnyRulePrefix == -1) {
            return null;
        }
        if (this.ruleText.startsWith(">>>", iIndexOfAnyRulePrefix)) {
            i = iIndexOfAnyRulePrefix + 2;
        } else {
            char cCharAt = this.ruleText.charAt(iIndexOfAnyRulePrefix);
            int iIndexOf = this.ruleText.indexOf(cCharAt, iIndexOfAnyRulePrefix + 1);
            if (cCharAt != '<' || iIndexOf == -1 || iIndexOf >= this.ruleText.length() - 1) {
                i = iIndexOf;
            } else {
                int i2 = iIndexOf + 1;
                if (this.ruleText.charAt(i2) == cCharAt) {
                    i = i2;
                } else {
                    i = iIndexOf;
                }
            }
        }
        if (i == -1) {
            return null;
        }
        int i3 = i + 1;
        NFSubstitution nFSubstitutionMakeSubstitution = NFSubstitution.makeSubstitution(iIndexOfAnyRulePrefix, this, nFRule, nFRuleSet, this.formatter, this.ruleText.substring(iIndexOfAnyRulePrefix, i3));
        this.ruleText = this.ruleText.substring(0, iIndexOfAnyRulePrefix) + this.ruleText.substring(i3);
        return nFSubstitutionMakeSubstitution;
    }

    final void setBaseValue(long j) {
        this.baseValue = j;
        this.radix = 10;
        if (j >= 1) {
            short sExpectedExponent = expectedExponent();
            this.exponent = sExpectedExponent;
            NFSubstitution nFSubstitution = this.sub1;
            if (nFSubstitution != null) {
                nFSubstitution.setDivisor(this.radix, sExpectedExponent);
            }
            NFSubstitution nFSubstitution2 = this.sub2;
            if (nFSubstitution2 != null) {
                nFSubstitution2.setDivisor(this.radix, this.exponent);
                return;
            }
            return;
        }
        this.exponent = (short) 0;
    }

    private short expectedExponent() {
        if (this.radix == 0) {
            return (short) 0;
        }
        long j = this.baseValue;
        if (j < 1) {
            return (short) 0;
        }
        short sLog = (short) (Math.log(j) / Math.log(this.radix));
        short s = (short) (sLog + 1);
        return power((long) this.radix, s) <= this.baseValue ? s : sLog;
    }

    private static int indexOfAnyRulePrefix(String str) {
        if (str.length() <= 0) {
            return -1;
        }
        int i = -1;
        for (String str2 : RULE_PREFIXES) {
            int iIndexOf = str.indexOf(str2);
            if (iIndexOf != -1 && (i == -1 || iIndexOf < i)) {
                i = iIndexOf;
            }
        }
        return i;
    }

    public boolean equals(Object obj) {
        if (obj instanceof NFRule) {
            NFRule nFRule = (NFRule) obj;
            if (this.baseValue == nFRule.baseValue && this.radix == nFRule.radix && this.exponent == nFRule.exponent && this.ruleText.equals(nFRule.ruleText) && Objects.equals(this.sub1, nFRule.sub1) && Objects.equals(this.sub2, nFRule.sub2)) {
                return true;
            }
        }
        return false;
    }

    public String toString() {
        NFSubstitution nFSubstitution;
        StringBuilder sb = new StringBuilder();
        long j = this.baseValue;
        if (j == -1) {
            sb.append("-x: ");
        } else if (j == -2) {
            sb.append(ULocale.PRIVATE_USE_EXTENSION);
            char c = this.decimalPoint;
            sb.append(c != 0 ? c : '.');
            sb.append("x: ");
        } else if (j == -3) {
            sb.append('0');
            char c2 = this.decimalPoint;
            sb.append(c2 != 0 ? c2 : '.');
            sb.append("x: ");
        } else if (j == -4) {
            sb.append(ULocale.PRIVATE_USE_EXTENSION);
            char c3 = this.decimalPoint;
            sb.append(c3 != 0 ? c3 : '.');
            sb.append("0: ");
        } else if (j == -5) {
            sb.append("Inf: ");
        } else if (j == -6) {
            sb.append("NaN: ");
        } else {
            sb.append(String.valueOf(j));
            if (this.radix != 10) {
                sb.append(IOUtils.DIR_SEPARATOR_UNIX);
                sb.append(this.radix);
            }
            int iExpectedExponent = expectedExponent() - this.exponent;
            for (int i = 0; i < iExpectedExponent; i++) {
                sb.append(Typography.greater);
            }
            sb.append(": ");
        }
        if (this.ruleText.startsWith(" ") && ((nFSubstitution = this.sub1) == null || nFSubstitution.getPos() != 0)) {
            sb.append(PatternTokenizer.SINGLE_QUOTE);
        }
        StringBuilder sb2 = new StringBuilder(this.ruleText);
        NFSubstitution nFSubstitution2 = this.sub2;
        if (nFSubstitution2 != null) {
            sb2.insert(nFSubstitution2.getPos(), this.sub2.toString());
        }
        NFSubstitution nFSubstitution3 = this.sub1;
        if (nFSubstitution3 != null) {
            sb2.insert(nFSubstitution3.getPos(), this.sub1.toString());
        }
        sb.append(sb2.toString());
        sb.append(';');
        return sb.toString();
    }

    public final char getDecimalPoint() {
        return this.decimalPoint;
    }

    public final long getBaseValue() {
        return this.baseValue;
    }

    public long getDivisor() {
        return power(this.radix, this.exponent);
    }

    boolean hasModulusSubstitution() {
        return (this.sub1 instanceof ModulusSubstitution) || (this.sub2 instanceof ModulusSubstitution);
    }

    public void doFormat(long j, StringBuilder sb, int i, int i2) {
        int length;
        int length2 = this.ruleText.length();
        if (this.rulePatternFormat == null) {
            sb.insert(i, this.ruleText);
            length = 0;
        } else {
            length2 = this.ruleText.indexOf("$(");
            int iIndexOf = this.ruleText.indexOf(")$", length2);
            int length3 = sb.length();
            if (iIndexOf < this.ruleText.length() - 1) {
                sb.insert(i, this.ruleText.substring(iIndexOf + 2));
            }
            sb.insert(i, this.rulePatternFormat.format(j / power(this.radix, this.exponent)));
            if (length2 > 0) {
                sb.insert(i, this.ruleText.substring(0, length2));
            }
            length = this.ruleText.length() - (sb.length() - length3);
        }
        int i3 = length2;
        NFSubstitution nFSubstitution = this.sub2;
        if (nFSubstitution != null) {
            nFSubstitution.doSubstitution(j, sb, i - (nFSubstitution.getPos() > i3 ? length : 0), i2);
        }
        NFSubstitution nFSubstitution2 = this.sub1;
        if (nFSubstitution2 != null) {
            nFSubstitution2.doSubstitution(j, sb, i - (nFSubstitution2.getPos() > i3 ? length : 0), i2);
        }
    }

    public void doFormat(double d, StringBuilder sb, int i, int i2) {
        double dPower;
        int length;
        int length2 = this.ruleText.length();
        if (this.rulePatternFormat == null) {
            sb.insert(i, this.ruleText);
            length = 0;
        } else {
            length2 = this.ruleText.indexOf("$(");
            int iIndexOf = this.ruleText.indexOf(")$", length2);
            int length3 = sb.length();
            if (iIndexOf < this.ruleText.length() - 1) {
                sb.insert(i, this.ruleText.substring(iIndexOf + 2));
            }
            if (0.0d <= d && d < 1.0d) {
                dPower = Math.round(power(this.radix, this.exponent) * d);
            } else {
                dPower = d / power(this.radix, this.exponent);
            }
            sb.insert(i, this.rulePatternFormat.format((long) dPower));
            if (length2 > 0) {
                sb.insert(i, this.ruleText.substring(0, length2));
            }
            length = this.ruleText.length() - (sb.length() - length3);
        }
        int i3 = length2;
        NFSubstitution nFSubstitution = this.sub2;
        if (nFSubstitution != null) {
            nFSubstitution.doSubstitution(d, sb, i - (nFSubstitution.getPos() > i3 ? length : 0), i2);
        }
        NFSubstitution nFSubstitution2 = this.sub1;
        if (nFSubstitution2 != null) {
            nFSubstitution2.doSubstitution(d, sb, i - (nFSubstitution2.getPos() > i3 ? length : 0), i2);
        }
    }

    static long power(long j, short s) {
        if (s < 0) {
            throw new IllegalArgumentException("Exponent can not be negative");
        }
        if (j < 0) {
            throw new IllegalArgumentException("Base can not be negative");
        }
        long j2 = 1;
        while (s > 0) {
            if ((s & 1) == 1) {
                j2 *= j;
            }
            j *= j;
            s = (short) (s >> 1);
        }
        return j2;
    }

    public boolean shouldRollBack(long j) {
        NFSubstitution nFSubstitution;
        NFSubstitution nFSubstitution2 = this.sub1;
        if ((nFSubstitution2 != null && nFSubstitution2.isModulusSubstitution()) || ((nFSubstitution = this.sub2) != null && nFSubstitution.isModulusSubstitution())) {
            long jPower = power(this.radix, this.exponent);
            if (j % jPower == 0 && this.baseValue % jPower != 0) {
                return true;
            }
        }
        return false;
    }

    public Number doParse(String str, ParsePosition parsePosition, boolean z, double d, int i, int i2) {
        String str2;
        int i3;
        int i4;
        int i5 = 0;
        ParsePosition parsePosition2 = new ParsePosition(0);
        NFSubstitution nFSubstitution = this.sub1;
        int pos = nFSubstitution != null ? nFSubstitution.getPos() : this.ruleText.length();
        NFSubstitution nFSubstitution2 = this.sub2;
        int pos2 = nFSubstitution2 != null ? nFSubstitution2.getPos() : this.ruleText.length();
        String strStripPrefix = stripPrefix(str, this.ruleText.substring(0, pos), parsePosition2);
        int length = str.length() - strStripPrefix.length();
        if (parsePosition2.getIndex() == 0 && pos != 0) {
            return ZERO;
        }
        long j = this.baseValue;
        if (j == -5) {
            parsePosition.setIndex(parsePosition2.getIndex());
            return Double.valueOf(Double.POSITIVE_INFINITY);
        }
        if (j == -6) {
            parsePosition.setIndex(parsePosition2.getIndex());
            return Double.valueOf(Double.NaN);
        }
        double dMax = Math.max(0L, j);
        double d2 = 0.0d;
        int index = 0;
        String str3 = strStripPrefix;
        int i6 = 0;
        while (true) {
            parsePosition2.setIndex(i5);
            int i7 = index;
            int i8 = pos2;
            String str4 = str3;
            double d3 = dMax;
            ParsePosition parsePosition3 = parsePosition2;
            double dDoubleValue = matchToDelimiter(str4, i6, dMax, this.ruleText.substring(pos, pos2), this.rulePatternFormat, parsePosition2, this.sub1, d, i, i2).doubleValue();
            if (parsePosition3.getIndex() != 0 || this.sub1 == null) {
                int index2 = parsePosition3.getIndex();
                String strSubstring = str4.substring(parsePosition3.getIndex());
                ParsePosition parsePosition4 = new ParsePosition(i5);
                str2 = str4;
                i3 = i8;
                double dDoubleValue2 = matchToDelimiter(strSubstring, 0, dDoubleValue, this.ruleText.substring(i8), this.rulePatternFormat, parsePosition4, this.sub2, d, i, i2).doubleValue();
                if (parsePosition4.getIndex() != 0 || this.sub2 == null) {
                    i4 = i7;
                    if (length + parsePosition3.getIndex() + parsePosition4.getIndex() > i4) {
                        index = length + parsePosition3.getIndex() + parsePosition4.getIndex();
                        d2 = dDoubleValue2;
                    }
                    i6 = index2;
                } else {
                    i4 = i7;
                }
                index = i4;
                i6 = index2;
            } else {
                str2 = str4;
                index = i7;
                i3 = i8;
            }
            if (pos == i3 || parsePosition3.getIndex() <= 0 || parsePosition3.getIndex() >= str2.length() || parsePosition3.getIndex() == i6) {
                break;
            }
            pos2 = i3;
            parsePosition2 = parsePosition3;
            dMax = d3;
            str3 = str2;
            i5 = 0;
        }
        parsePosition.setIndex(index);
        if (z && index > 0 && this.sub1 == null) {
            d2 = 1.0d / d2;
        }
        double d4 = d2;
        long j2 = (long) d4;
        if (d4 == j2) {
            return Long.valueOf(j2);
        }
        return Double.valueOf(d4);
    }

    private String stripPrefix(String str, String str2, ParsePosition parsePosition) {
        int iPrefixLength;
        if (str2.length() == 0 || (iPrefixLength = prefixLength(str, str2)) == 0) {
            return str;
        }
        parsePosition.setIndex(parsePosition.getIndex() + iPrefixLength);
        return str.substring(iPrefixLength);
    }

    private Number matchToDelimiter(String str, int i, double d, String str2, PluralFormat pluralFormat, ParsePosition parsePosition, NFSubstitution nFSubstitution, double d2, int i2, int i3) {
        if (allIgnorable(str2)) {
            if (nFSubstitution == null) {
                return Double.valueOf(d);
            }
            ParsePosition parsePosition2 = new ParsePosition(0);
            Long l = ZERO;
            Number numberDoParse = nFSubstitution.doParse(str, parsePosition2, d, d2, this.formatter.lenientParseEnabled(), i2, i3);
            if (parsePosition2.getIndex() != 0) {
                parsePosition.setIndex(parsePosition2.getIndex());
                if (numberDoParse != null) {
                    return numberDoParse;
                }
            }
            return l;
        }
        ParsePosition parsePosition3 = new ParsePosition(0);
        int[] iArrFindText = findText(str, str2, pluralFormat, i);
        int i4 = iArrFindText[0];
        int i5 = iArrFindText[1];
        while (i4 >= 0) {
            String strSubstring = str.substring(0, i4);
            if (strSubstring.length() > 0) {
                Number numberDoParse2 = nFSubstitution.doParse(strSubstring, parsePosition3, d, d2, this.formatter.lenientParseEnabled(), i2, i3);
                if (parsePosition3.getIndex() == i4) {
                    parsePosition.setIndex(i4 + i5);
                    return numberDoParse2;
                }
            }
            parsePosition3.setIndex(0);
            int[] iArrFindText2 = findText(str, str2, pluralFormat, i4 + i5);
            i4 = iArrFindText2[0];
            i5 = iArrFindText2[1];
        }
        parsePosition.setIndex(0);
        return ZERO;
    }

    private int prefixLength(String str, String str2) {
        if (str2.length() == 0) {
            return 0;
        }
        RbnfLenientScanner lenientScanner = this.formatter.getLenientScanner();
        if (lenientScanner != null) {
            if (str.startsWith(str2)) {
                return str2.length();
            }
            return lenientScanner.prefixLength(str, str2);
        }
        if (str.startsWith(str2)) {
            return str2.length();
        }
        return 0;
    }

    private int[] findText(String str, String str2, PluralFormat pluralFormat, int i) {
        RbnfLenientScanner lenientScanner = this.formatter.getLenientScanner();
        if (pluralFormat == null) {
            if (lenientScanner != null) {
                int[] iArr = {str.indexOf(str2, i), str2.length()};
                return iArr[0] >= 0 ? iArr : lenientScanner.findText(str, str2, i);
            }
            return new int[]{str.indexOf(str2, i), str2.length()};
        }
        FieldPosition fieldPosition = new FieldPosition(0);
        fieldPosition.setBeginIndex(i);
        pluralFormat.parseType(str, lenientScanner, fieldPosition);
        int beginIndex = fieldPosition.getBeginIndex();
        if (beginIndex >= 0) {
            int iIndexOf = this.ruleText.indexOf("$(");
            int iIndexOf2 = this.ruleText.indexOf(")$", iIndexOf) + 2;
            int endIndex = fieldPosition.getEndIndex() - beginIndex;
            String strSubstring = this.ruleText.substring(0, iIndexOf);
            String strSubstring2 = this.ruleText.substring(iIndexOf2);
            if (str.regionMatches(beginIndex - strSubstring.length(), strSubstring, 0, strSubstring.length()) && str.regionMatches(beginIndex + endIndex, strSubstring2, 0, strSubstring2.length())) {
                return new int[]{beginIndex - strSubstring.length(), endIndex + strSubstring.length() + strSubstring2.length()};
            }
        }
        return new int[]{-1, 0};
    }

    private boolean allIgnorable(String str) {
        if (str == null || str.length() == 0) {
            return true;
        }
        RbnfLenientScanner lenientScanner = this.formatter.getLenientScanner();
        return lenientScanner != null && lenientScanner.allIgnorable(str);
    }

    public void setDecimalFormatSymbols(DecimalFormatSymbols decimalFormatSymbols) {
        NFSubstitution nFSubstitution = this.sub1;
        if (nFSubstitution != null) {
            nFSubstitution.setDecimalFormatSymbols(decimalFormatSymbols);
        }
        NFSubstitution nFSubstitution2 = this.sub2;
        if (nFSubstitution2 != null) {
            nFSubstitution2.setDecimalFormatSymbols(decimalFormatSymbols);
        }
    }
}
