package org.apache.poi.ss.format;

import androidx.collection.SieveCacheKt;
import com.facebook.appevents.AppEventsConstants;
import com.ibm.icu.text.DateFormat;
import java.text.DecimalFormat;
import java.text.FieldPosition;
import java.util.Collections;
import java.util.Formatter;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.ListIterator;
import java.util.Set;
import java.util.regex.Matcher;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import org.apache.http.message.TokenParser;

/* JADX INFO: loaded from: classes6.dex */
public class CellNumberFormatter extends CellFormatter {
    private Special afterFractional;
    private Special afterInteger;
    private DecimalFormat decimalFmt;
    private Special decimalPoint;
    private String denominatorFmt;
    private List<Special> denominatorSpecials;
    private final String desc;
    private Special exponent;
    private List<Special> exponentDigitSpecials;
    private List<Special> exponentSpecials;
    private List<Special> fractionalSpecials;
    private boolean improperFraction;
    private boolean integerCommas;
    private List<Special> integerSpecials;
    private int maxDenominator;
    private Special numerator;
    private String numeratorFmt;
    private List<Special> numeratorSpecials;
    private String printfFmt;
    private double scale;
    private Special slash;
    private final List<Special> specials;
    static final CellFormatter SIMPLE_NUMBER = new CellFormatter("General") { // from class: org.apache.poi.ss.format.CellNumberFormatter.1
        @Override // org.apache.poi.ss.format.CellFormatter
        public void formatValue(StringBuffer stringBuffer, Object obj) {
            if (obj == null) {
                return;
            }
            if (!(obj instanceof Number)) {
                CellTextFormatter.SIMPLE_TEXT.formatValue(stringBuffer, obj);
            } else if (((Number) obj).doubleValue() % 1.0d == 0.0d) {
                CellNumberFormatter.SIMPLE_INT.formatValue(stringBuffer, obj);
            } else {
                CellNumberFormatter.SIMPLE_FLOAT.formatValue(stringBuffer, obj);
            }
        }

        @Override // org.apache.poi.ss.format.CellFormatter
        public void simpleValue(StringBuffer stringBuffer, Object obj) {
            formatValue(stringBuffer, obj);
        }
    };
    private static final CellFormatter SIMPLE_INT = new CellNumberFormatter("#");
    private static final CellFormatter SIMPLE_FLOAT = new CellNumberFormatter("#.#");

    static /* synthetic */ double access$1034(CellNumberFormatter cellNumberFormatter, double d) {
        double d2 = cellNumberFormatter.scale * d;
        cellNumberFormatter.scale = d2;
        return d2;
    }

    static class Special {
        final char ch;
        int pos;

        Special(char c, int i) {
            this.ch = c;
            this.pos = i;
        }

        public String toString() {
            return "'" + this.ch + "' @ " + this.pos;
        }
    }

    static class StringMod implements Comparable<StringMod> {
        public static final int AFTER = 2;
        public static final int BEFORE = 1;
        public static final int REPLACE = 3;
        Special end;
        boolean endInclusive;
        final int op;
        final Special special;
        boolean startInclusive;
        CharSequence toAdd;

        private StringMod(Special special, CharSequence charSequence, int i) {
            this.special = special;
            this.toAdd = charSequence;
            this.op = i;
        }

        public StringMod(Special special, boolean z, Special special2, boolean z2, char c) {
            this(special, z, special2, z2);
            this.toAdd = c + "";
        }

        public StringMod(Special special, boolean z, Special special2, boolean z2) {
            this.special = special;
            this.startInclusive = z;
            this.end = special2;
            this.endInclusive = z2;
            this.op = 3;
            this.toAdd = "";
        }

        @Override // java.lang.Comparable
        public int compareTo(StringMod stringMod) {
            int i = this.special.pos - stringMod.special.pos;
            return i != 0 ? i : this.op - stringMod.op;
        }

        public boolean equals(Object obj) {
            try {
                return compareTo((StringMod) obj) == 0;
            } catch (RuntimeException unused) {
            }
        }

        public int hashCode() {
            return this.special.hashCode() + this.op;
        }
    }

    private class NumPartHandler implements CellFormatPart.PartHandler {
        private char insertSignForExponent;

        private NumPartHandler() {
        }

        /* JADX WARN: Code duplicated, block: B:38:0x00d2  */
        /* JADX WARN: Code duplicated, block: B:40:0x00d6  */
        /* JADX WARN: Code duplicated, block: B:43:0x00f5 A[LOOP:0: B:41:0x00ef->B:43:0x00f5, LOOP_END] */
        @Override // org.apache.poi.ss.format.CellFormatPart.PartHandler
        public String handlePart(Matcher matcher, String str, CellFormatType cellFormatType, StringBuffer stringBuffer) {
            int length = stringBuffer.length();
            char cCharAt = str.charAt(0);
            if (cCharAt == '#') {
                if (this.insertSignForExponent != 0) {
                    CellNumberFormatter.this.specials.add(new Special(this.insertSignForExponent, length));
                    stringBuffer.append(this.insertSignForExponent);
                    this.insertSignForExponent = (char) 0;
                    length++;
                }
                for (int i = 0; i < str.length(); i++) {
                    CellNumberFormatter.this.specials.add(new Special(str.charAt(i), length + i));
                }
            } else {
                if (cCharAt == '%') {
                    CellNumberFormatter.access$1034(CellNumberFormatter.this, 100.0d);
                    return str;
                }
                if (cCharAt == '?') {
                    if (this.insertSignForExponent != 0) {
                        CellNumberFormatter.this.specials.add(new Special(this.insertSignForExponent, length));
                        stringBuffer.append(this.insertSignForExponent);
                        this.insertSignForExponent = (char) 0;
                        length++;
                    }
                    while (i < str.length()) {
                        CellNumberFormatter.this.specials.add(new Special(str.charAt(i), length + i));
                    }
                } else if (cCharAt == 'E' || cCharAt == 'e') {
                    if (CellNumberFormatter.this.exponent == null && CellNumberFormatter.this.specials.size() > 0) {
                        CellNumberFormatter.this.specials.add(CellNumberFormatter.this.exponent = new Special('.', length));
                        this.insertSignForExponent = str.charAt(1);
                        return str.substring(0, 1);
                    }
                } else {
                    switch (cCharAt) {
                        case '.':
                            if (CellNumberFormatter.this.decimalPoint == null && CellNumberFormatter.this.specials.size() > 0) {
                                CellNumberFormatter.this.specials.add(CellNumberFormatter.this.decimalPoint = new Special('.', length));
                                return str;
                            }
                            break;
                        case '/':
                            if (CellNumberFormatter.this.slash == null && CellNumberFormatter.this.specials.size() > 0) {
                                CellNumberFormatter cellNumberFormatter = CellNumberFormatter.this;
                                cellNumberFormatter.numerator = cellNumberFormatter.previousNumber();
                                if (CellNumberFormatter.this.numerator == CellNumberFormatter.firstDigit(CellNumberFormatter.this.specials)) {
                                    CellNumberFormatter.this.improperFraction = true;
                                }
                                CellNumberFormatter.this.specials.add(CellNumberFormatter.this.slash = new Special('.', length));
                                return str;
                            }
                            break;
                        case '0':
                            if (this.insertSignForExponent != 0) {
                                CellNumberFormatter.this.specials.add(new Special(this.insertSignForExponent, length));
                                stringBuffer.append(this.insertSignForExponent);
                                this.insertSignForExponent = (char) 0;
                                length++;
                            }
                            while (i < str.length()) {
                                CellNumberFormatter.this.specials.add(new Special(str.charAt(i), length + i));
                            }
                            break;
                        default:
                            return null;
                    }
                }
            }
            return str;
        }
    }

    public CellNumberFormatter(String str) {
        int iInterpretPrecision;
        int i;
        super(str);
        this.scale = 1.0d;
        LinkedList linkedList = new LinkedList();
        this.specials = linkedList;
        StringBuffer format = CellFormatPart.parseFormat(str, CellFormatType.NUMBER, new NumPartHandler());
        if ((this.decimalPoint != null || this.exponent != null) && this.slash != null) {
            this.slash = null;
            this.numerator = null;
        }
        interpretCommas(format);
        if (this.decimalPoint == null) {
            iInterpretPrecision = 0;
            i = 0;
        } else {
            iInterpretPrecision = interpretPrecision();
            i = iInterpretPrecision + 1;
            if (iInterpretPrecision == 0) {
                linkedList.remove(this.decimalPoint);
                this.decimalPoint = null;
            }
        }
        boolean z = true;
        if (iInterpretPrecision == 0) {
            this.fractionalSpecials = Collections.EMPTY_LIST;
        } else {
            this.fractionalSpecials = linkedList.subList(linkedList.indexOf(this.decimalPoint) + 1, fractionalEnd());
        }
        Special special = this.exponent;
        if (special == null) {
            this.exponentSpecials = Collections.EMPTY_LIST;
        } else {
            int iIndexOf = linkedList.indexOf(special);
            this.exponentSpecials = specialsFor(iIndexOf, 2);
            this.exponentDigitSpecials = specialsFor(iIndexOf + 2);
        }
        if (this.slash == null) {
            this.numeratorSpecials = Collections.EMPTY_LIST;
            this.denominatorSpecials = Collections.EMPTY_LIST;
        } else {
            Special special2 = this.numerator;
            if (special2 == null) {
                this.numeratorSpecials = Collections.EMPTY_LIST;
            } else {
                this.numeratorSpecials = specialsFor(linkedList.indexOf(special2));
            }
            List<Special> listSpecialsFor = specialsFor(linkedList.indexOf(this.slash) + 1);
            this.denominatorSpecials = listSpecialsFor;
            if (listSpecialsFor.isEmpty()) {
                this.numeratorSpecials = Collections.EMPTY_LIST;
            } else {
                this.maxDenominator = maxValue(this.denominatorSpecials);
                this.numeratorFmt = singleNumberFormat(this.numeratorSpecials);
                this.denominatorFmt = singleNumberFormat(this.denominatorSpecials);
            }
        }
        this.integerSpecials = linkedList.subList(0, integerEnd());
        if (this.exponent == null) {
            StringBuffer stringBuffer = new StringBuffer("%0");
            stringBuffer.append(calculateIntegerPartWidth() + i).append('.').append(iInterpretPrecision);
            stringBuffer.append("f");
            this.printfFmt = stringBuffer.toString();
        } else {
            StringBuffer stringBuffer2 = new StringBuffer();
            List<Special> list = this.integerSpecials;
            if (list.size() == 1) {
                stringBuffer2.append(AppEventsConstants.EVENT_PARAM_VALUE_NO);
                z = false;
            } else {
                Iterator<Special> it2 = list.iterator();
                while (it2.hasNext()) {
                    if (isDigitFmt(it2.next())) {
                        stringBuffer2.append(z ? '#' : '0');
                        z = false;
                    }
                }
            }
            if (this.fractionalSpecials.size() > 0) {
                stringBuffer2.append('.');
                Iterator<Special> it3 = this.fractionalSpecials.iterator();
                while (it3.hasNext()) {
                    if (isDigitFmt(it3.next())) {
                        if (!z) {
                            stringBuffer2.append('0');
                        }
                        z = false;
                    }
                }
            }
            stringBuffer2.append('E');
            List<Special> list2 = this.exponentSpecials;
            placeZeros(stringBuffer2, list2.subList(2, list2.size()));
            this.decimalFmt = new DecimalFormat(stringBuffer2.toString());
        }
        if (this.exponent != null) {
            this.scale = 1.0d;
        }
        this.desc = format.toString();
    }

    private static void placeZeros(StringBuffer stringBuffer, List<Special> list) {
        Iterator<Special> it2 = list.iterator();
        while (it2.hasNext()) {
            if (isDigitFmt(it2.next())) {
                stringBuffer.append('0');
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Special firstDigit(List<Special> list) {
        for (Special special : list) {
            if (isDigitFmt(special)) {
                return special;
            }
        }
        return null;
    }

    static StringMod insertMod(Special special, CharSequence charSequence, int i) {
        return new StringMod(special, charSequence, i);
    }

    static StringMod deleteMod(Special special, boolean z, Special special2, boolean z2) {
        return new StringMod(special, z, special2, z2);
    }

    static StringMod replaceMod(Special special, boolean z, Special special2, boolean z2, char c) {
        return new StringMod(special, z, special2, z2, c);
    }

    private static String singleNumberFormat(List<Special> list) {
        return "%0" + list.size() + DateFormat.DAY;
    }

    private static int maxValue(List<Special> list) {
        return (int) Math.round(Math.pow(10.0d, list.size()) - 1.0d);
    }

    private List<Special> specialsFor(int i, int i2) {
        if (i >= this.specials.size()) {
            return Collections.EMPTY_LIST;
        }
        int i3 = i2 + i;
        ListIterator<Special> listIterator = this.specials.listIterator(i3);
        Special next = listIterator.next();
        while (listIterator.hasNext()) {
            Special next2 = listIterator.next();
            if (!isDigitFmt(next2) || next2.pos - next.pos > 1) {
                break;
            }
            i3++;
            next = next2;
        }
        return this.specials.subList(i, i3 + 1);
    }

    private List<Special> specialsFor(int i) {
        return specialsFor(i, 0);
    }

    private static boolean isDigitFmt(Special special) {
        return special.ch == '0' || special.ch == '?' || special.ch == '#';
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Special previousNumber() {
        List<Special> list = this.specials;
        ListIterator<Special> listIterator = list.listIterator(list.size());
        while (listIterator.hasPrevious()) {
            Special specialPrevious = listIterator.previous();
            if (isDigitFmt(specialPrevious)) {
                while (listIterator.hasPrevious()) {
                    Special specialPrevious2 = listIterator.previous();
                    if (specialPrevious.pos - specialPrevious2.pos > 1 || !isDigitFmt(specialPrevious2)) {
                        break;
                    }
                    specialPrevious = specialPrevious2;
                }
                return specialPrevious;
            }
        }
        return null;
    }

    private int calculateIntegerPartWidth() {
        Special next;
        ListIterator<Special> listIterator = this.specials.listIterator();
        int i = 0;
        while (listIterator.hasNext() && (next = listIterator.next()) != this.afterInteger) {
            if (isDigitFmt(next)) {
                i++;
            }
        }
        return i;
    }

    private int interpretPrecision() {
        Special special = this.decimalPoint;
        if (special == null) {
            return -1;
        }
        List<Special> list = this.specials;
        ListIterator<Special> listIterator = list.listIterator(list.indexOf(special));
        if (listIterator.hasNext()) {
            listIterator.next();
        }
        int i = 0;
        while (listIterator.hasNext() && isDigitFmt(listIterator.next())) {
            i++;
        }
        return i;
    }

    private void interpretCommas(StringBuffer stringBuffer) {
        ListIterator<Special> listIterator = this.specials.listIterator(integerEnd());
        int i = 0;
        this.integerCommas = false;
        boolean z = true;
        while (listIterator.hasPrevious()) {
            if (listIterator.previous().ch != ',') {
                z = false;
            } else if (z) {
                this.scale /= 1000.0d;
            } else {
                this.integerCommas = true;
            }
        }
        if (this.decimalPoint != null) {
            ListIterator<Special> listIterator2 = this.specials.listIterator(fractionalEnd());
            while (listIterator2.hasPrevious() && listIterator2.previous().ch == ',') {
                this.scale /= 1000.0d;
            }
        }
        ListIterator<Special> listIterator3 = this.specials.listIterator();
        while (listIterator3.hasNext()) {
            Special next = listIterator3.next();
            next.pos -= i;
            if (next.ch == ',') {
                i++;
                listIterator3.remove();
                stringBuffer.deleteCharAt(next.pos);
            }
        }
    }

    private int integerEnd() {
        Special special = this.decimalPoint;
        if (special != null) {
            this.afterInteger = special;
        } else {
            Special special2 = this.exponent;
            if (special2 != null) {
                this.afterInteger = special2;
            } else {
                Special special3 = this.numerator;
                if (special3 != null) {
                    this.afterInteger = special3;
                } else {
                    this.afterInteger = null;
                }
            }
        }
        Special special4 = this.afterInteger;
        return special4 == null ? this.specials.size() : this.specials.indexOf(special4);
    }

    private int fractionalEnd() {
        Special special = this.exponent;
        if (special != null) {
            this.afterFractional = special;
        } else {
            Special special2 = this.numerator;
            if (special2 != null) {
                this.afterInteger = special2;
            } else {
                this.afterFractional = null;
            }
        }
        Special special3 = this.afterFractional;
        return special3 == null ? this.specials.size() : this.specials.indexOf(special3);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0092  */
    /* JADX WARN: Code duplicated, block: B:29:0x0099  */
    /* JADX WARN: Code duplicated, block: B:33:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:78:0x0165  */
    /* JADX WARN: Code duplicated, block: B:79:0x016d  */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Not found exit edge by exit block: B:38:0x00ca
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.checkLoopExits(LoopRegionMaker.java:272)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeLoopRegion(LoopRegionMaker.java:237)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:80)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:162)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    @Override // org.apache.poi.ss.format.CellFormatter
    public void formatValue(java.lang.StringBuffer r19, java.lang.Object r20) {
        /*
            Method dump skipped, instruction units count: 393
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.apache.poi.ss.format.CellNumberFormatter.formatValue(java.lang.StringBuffer, java.lang.Object):void");
    }

    private void writeScientific(double d, StringBuffer stringBuffer, Set<StringMod> set) {
        StringBuffer stringBuffer2 = new StringBuffer();
        FieldPosition fieldPosition = new FieldPosition(1);
        this.decimalFmt.format(d, stringBuffer2, fieldPosition);
        writeInteger(stringBuffer2, stringBuffer, this.integerSpecials, set, this.integerCommas);
        writeFractional(stringBuffer2, stringBuffer);
        int endIndex = fieldPosition.getEndIndex();
        int i = endIndex + 1;
        char cCharAt = stringBuffer2.charAt(i);
        if (cCharAt != '-') {
            stringBuffer2.insert(i, '+');
            cCharAt = '+';
        }
        Special next = this.exponentSpecials.listIterator(1).next();
        char c = next.ch;
        if (cCharAt == '-' || c == '+') {
            set.add(replaceMod(next, true, next, true, cCharAt));
        } else {
            set.add(deleteMod(next, true, next, true));
        }
        writeInteger(new StringBuffer(stringBuffer2.substring(endIndex + 2)), stringBuffer, this.exponentDigitSpecials, set, false);
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:44:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:46:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:47:0x00fa  */
    private void writeFraction(double d, StringBuffer stringBuffer, double d2, StringBuffer stringBuffer2, Set<StringMod> set) {
        double d3;
        int numerator;
        boolean z;
        boolean z2;
        Special special;
        int denominator = 1;
        if (this.improperFraction) {
            d3 = 0.0d;
        } else {
            if (d2 == 0.0d && !hasChar('0', this.numeratorSpecials)) {
                writeInteger(stringBuffer, stringBuffer2, this.integerSpecials, set, false);
                List<Special> list = this.integerSpecials;
                Special special2 = list.get(list.size() - 1);
                List<Special> list2 = this.denominatorSpecials;
                Special special3 = list2.get(list2.size() - 1);
                if (hasChar('?', this.integerSpecials, this.numeratorSpecials, this.denominatorSpecials)) {
                    set.add(replaceMod(special2, false, special3, true, TokenParser.SP));
                    return;
                } else {
                    set.add(deleteMod(special2, false, special3, true));
                    return;
                }
            }
            boolean z3 = d == 0.0d && d2 == 0.0d;
            boolean z4 = d2 != 0.0d || hasChar('0', this.numeratorSpecials);
            if (z3) {
                d3 = 0.0d;
                if (hasOnly('#', this.integerSpecials) || !hasChar('0', this.numeratorSpecials)) {
                    z = true;
                }
                if (z3 && d == 0.0d && z4 && !hasChar('0', this.integerSpecials)) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (!z || z2) {
                    List<Special> list3 = this.integerSpecials;
                    special = list3.get(list3.size() - 1);
                    if (hasChar('?', this.integerSpecials, this.numeratorSpecials)) {
                        set.add(replaceMod(special, true, this.numerator, false, TokenParser.SP));
                    } else {
                        set.add(deleteMod(special, true, this.numerator, false));
                    }
                } else {
                    writeInteger(stringBuffer, stringBuffer2, this.integerSpecials, set, false);
                }
            } else {
                d3 = 0.0d;
            }
            z = false;
            if (z3) {
                z2 = false;
            } else {
                z2 = false;
            }
            if (!z) {
                List<Special> list4 = this.integerSpecials;
                special = list4.get(list4.size() - 1);
                if (hasChar('?', this.integerSpecials, this.numeratorSpecials)) {
                    set.add(replaceMod(special, true, this.numerator, false, TokenParser.SP));
                } else {
                    set.add(deleteMod(special, true, this.numerator, false));
                }
            } else {
                List<Special> list5 = this.integerSpecials;
                special = list5.get(list5.size() - 1);
                if (hasChar('?', this.integerSpecials, this.numeratorSpecials)) {
                    set.add(replaceMod(special, true, this.numerator, false, TokenParser.SP));
                } else {
                    set.add(deleteMod(special, true, this.numerator, false));
                }
            }
        }
        if (d2 != d3) {
            try {
                if (this.improperFraction && d2 % 1.0d == d3) {
                    numerator = (int) Math.round(d2);
                } else {
                    Fraction fraction = new Fraction(d2, this.maxDenominator);
                    numerator = fraction.getNumerator();
                    denominator = fraction.getDenominator();
                }
            } catch (RuntimeException e) {
                e.printStackTrace();
                return;
            }
        } else {
            numerator = (int) Math.round(d2);
        }
        if (this.improperFraction) {
            numerator = (int) (((long) numerator) + Math.round(((double) denominator) * d));
        }
        writeSingleInteger(this.numeratorFmt, numerator, stringBuffer2, this.numeratorSpecials, set);
        writeSingleInteger(this.denominatorFmt, denominator, stringBuffer2, this.denominatorSpecials, set);
    }

    private static boolean hasChar(char c, List<Special>... listArr) {
        for (List<Special> list : listArr) {
            Iterator<Special> it2 = list.iterator();
            while (it2.hasNext()) {
                if (it2.next().ch == c) {
                    return true;
                }
            }
        }
        return false;
    }

    private static boolean hasOnly(char c, List<Special>... listArr) {
        for (List<Special> list : listArr) {
            Iterator<Special> it2 = list.iterator();
            while (it2.hasNext()) {
                if (it2.next().ch != c) {
                    return false;
                }
            }
        }
        return true;
    }

    private void writeSingleInteger(String str, int i, StringBuffer stringBuffer, List<Special> list, Set<StringMod> set) {
        StringBuffer stringBuffer2 = new StringBuffer();
        new Formatter(stringBuffer2).format(LOCALE, str, Integer.valueOf(i));
        writeInteger(stringBuffer2, stringBuffer, list, set, false);
    }

    private void writeInteger(StringBuffer stringBuffer, StringBuffer stringBuffer2, List<Special> list, Set<StringMod> set, boolean z) {
        int i;
        char cCharAt;
        int length;
        int i2 = 1;
        int iIndexOf = stringBuffer.indexOf(".") - 1;
        if (iIndexOf < 0) {
            if (this.exponent != null && list == this.integerSpecials) {
                length = stringBuffer.indexOf(DateFormat.ABBR_WEEKDAY);
            } else {
                length = stringBuffer.length();
            }
            iIndexOf = length - 1;
        }
        int i3 = 0;
        while (i3 < iIndexOf && ((cCharAt = stringBuffer.charAt(i3)) == '0' || cCharAt == ',')) {
            i3++;
        }
        ListIterator<Special> listIterator = list.listIterator(list.size());
        Special special = null;
        int i4 = 0;
        while (listIterator.hasPrevious()) {
            char cCharAt2 = iIndexOf >= 0 ? stringBuffer.charAt(iIndexOf) : '0';
            Special specialPrevious = listIterator.previous();
            int i5 = (z && i4 > 0 && i4 % 3 == 0) ? i2 : 0;
            int i6 = i2;
            if (cCharAt2 != '0' || specialPrevious.ch == '0' || specialPrevious.ch == '?' || iIndexOf >= i3) {
                i = (specialPrevious.ch != '?' || iIndexOf >= i3) ? 0 : i6;
                int i7 = specialPrevious.pos;
                if (i != 0) {
                    cCharAt2 = TokenParser.SP;
                }
                stringBuffer2.setCharAt(i7, cCharAt2);
                special = specialPrevious;
            } else {
                i = 0;
            }
            if (i5 != 0) {
                set.add(insertMod(specialPrevious, i != 0 ? " " : ",", 2));
            }
            i4++;
            iIndexOf--;
            i2 = i6;
        }
        int i8 = i2;
        if (iIndexOf >= 0) {
            int i9 = iIndexOf + 1;
            StringBuffer stringBuffer3 = new StringBuffer(stringBuffer.substring(0, i9));
            if (z) {
                while (i9 > 0) {
                    if (i4 > 0 && i4 % 3 == 0) {
                        stringBuffer3.insert(i9, AbstractJsonLexerKt.COMMA);
                    }
                    i4++;
                    i9--;
                }
            }
            set.add(insertMod(special, stringBuffer3, i8));
        }
    }

    private void writeFractional(StringBuffer stringBuffer, StringBuffer stringBuffer2) {
        int length;
        if (this.fractionalSpecials.size() > 0) {
            int iIndexOf = stringBuffer.indexOf(".") + 1;
            if (this.exponent != null) {
                length = stringBuffer.indexOf("e");
            } else {
                length = stringBuffer.length();
            }
            do {
                length--;
                if (length <= iIndexOf) {
                    break;
                }
            } while (stringBuffer.charAt(length) == '0');
            ListIterator<Special> listIterator = this.fractionalSpecials.listIterator();
            while (listIterator.hasNext()) {
                Special next = listIterator.next();
                char cCharAt = stringBuffer.charAt(iIndexOf);
                if (cCharAt != '0' || next.ch == '0' || iIndexOf < length) {
                    stringBuffer2.setCharAt(next.pos, cCharAt);
                } else if (next.ch == '?') {
                    stringBuffer2.setCharAt(next.pos, TokenParser.SP);
                }
                iIndexOf++;
            }
        }
    }

    @Override // org.apache.poi.ss.format.CellFormatter
    public void simpleValue(StringBuffer stringBuffer, Object obj) {
        SIMPLE_NUMBER.formatValue(stringBuffer, obj);
    }

    private static class Fraction {
        private final int denominator;
        private final int numerator;

        private Fraction(double d, double d2, int i, int i2) {
            long j;
            long j2;
            long j3;
            long j4;
            boolean z;
            long jFloor = (long) Math.floor(d);
            long j5 = SieveCacheKt.NodeLinkMask;
            if (jFloor > SieveCacheKt.NodeLinkMask) {
                throw new IllegalArgumentException("Overflow trying to convert " + d + " to fraction (" + jFloor + "/1)");
            }
            int i3 = 1;
            if (Math.abs(jFloor - d) >= d2) {
                int i4 = 0;
                double d3 = d;
                long j6 = 1;
                long j7 = 0;
                long j8 = jFloor;
                boolean z2 = false;
                long j9 = 1;
                while (true) {
                    i4 += i3;
                    long j10 = j5;
                    double d4 = 1.0d / (d3 - jFloor);
                    long jFloor2 = (long) Math.floor(d4);
                    long j11 = j8;
                    j = (jFloor2 * j8) + j9;
                    long j12 = jFloor;
                    j2 = (jFloor2 * j6) + j7;
                    if (j > j10 || j2 > j10) {
                        break;
                    }
                    long j13 = jFloor2;
                    double d5 = j / j2;
                    if (i4 >= i2 || Math.abs(d5 - d) <= d2 || j2 >= i) {
                        j3 = j6;
                        j4 = j11;
                        j13 = j12;
                        z = true;
                    } else {
                        j4 = j;
                        j7 = j6;
                        d3 = d4;
                        j9 = j11;
                        z = z2;
                        j3 = j2;
                    }
                    if (z) {
                        if (i4 >= i2) {
                            throw new RuntimeException("Unable to convert " + d + " to fraction after " + i2 + " iterations");
                        }
                        if (j2 < i) {
                            this.numerator = (int) j;
                            this.denominator = (int) j2;
                            return;
                        } else {
                            this.numerator = (int) j4;
                            this.denominator = (int) j3;
                            return;
                        }
                    }
                    z2 = z;
                    j6 = j3;
                    j8 = j4;
                    j5 = j10;
                    jFloor = j13;
                    i3 = 1;
                }
                throw new RuntimeException("Overflow trying to convert " + d + " to fraction (" + j + "/" + j2 + ")");
            }
            this.numerator = (int) jFloor;
            this.denominator = 1;
        }

        public Fraction(double d, int i) {
            this(d, 0.0d, i, 100);
        }

        public int getDenominator() {
            return this.denominator;
        }

        public int getNumerator() {
            return this.numerator;
        }
    }
}
