package javax.mail.internet;

import com.ibm.icu.impl.UCharacterProperty;
import com.sun.mail.util.MailLogger;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectStreamException;
import java.text.DateFormatSymbols;
import java.text.FieldPosition;
import java.text.NumberFormat;
import java.text.ParsePosition;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;
import java.util.logging.Level;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import org.apache.commons.codec.language.Soundex;
import org.apache.http.message.TokenParser;

/* JADX INFO: loaded from: classes5.dex */
public class MailDateFormat extends SimpleDateFormat {
    private static final int LEAP_SECOND = 60;
    private static final String PATTERN = "EEE, d MMM yyyy HH:mm:ss Z (z)";
    private static final int UNKNOWN_DAY_NAME = -1;
    private static final long serialVersionUID = -8148227605210628779L;
    private static final MailLogger LOGGER = new MailLogger((Class<?>) MailDateFormat.class, "DEBUG", false, System.out);
    private static final TimeZone UTC = TimeZone.getTimeZone("UTC");

    public MailDateFormat() {
        super(PATTERN, Locale.US);
    }

    private Object writeReplace() throws ObjectStreamException {
        MailDateFormat mailDateFormat = new MailDateFormat();
        mailDateFormat.superApplyPattern("EEE, d MMM yyyy HH:mm:ss 'XXXXX' (z)");
        mailDateFormat.setTimeZone(getTimeZone());
        return mailDateFormat;
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        objectInputStream.defaultReadObject();
        super.applyPattern(PATTERN);
    }

    @Override // java.text.SimpleDateFormat, java.text.DateFormat, java.text.Format
    public MailDateFormat clone() {
        return (MailDateFormat) super.clone();
    }

    @Override // java.text.SimpleDateFormat, java.text.DateFormat
    public StringBuffer format(Date date, StringBuffer stringBuffer, FieldPosition fieldPosition) {
        return super.format(date, stringBuffer, fieldPosition);
    }

    @Override // java.text.SimpleDateFormat, java.text.DateFormat
    public Date parse(String str, ParsePosition parsePosition) {
        if (str == null || parsePosition == null) {
            throw null;
        }
        if (parsePosition.getIndex() < 0 || parsePosition.getIndex() >= str.length()) {
            return null;
        }
        if (isLenient()) {
            return new Rfc2822LenientParser(str, parsePosition).parse();
        }
        return new Rfc2822StrictParser(str, parsePosition).parse();
    }

    @Override // java.text.DateFormat
    public void setCalendar(Calendar calendar) {
        throw new UnsupportedOperationException("Method setCalendar() shouldn't be called");
    }

    @Override // java.text.DateFormat
    public void setNumberFormat(NumberFormat numberFormat) {
        throw new UnsupportedOperationException("Method setNumberFormat() shouldn't be called");
    }

    @Override // java.text.SimpleDateFormat
    public void applyLocalizedPattern(String str) {
        throw new UnsupportedOperationException("Method applyLocalizedPattern() shouldn't be called");
    }

    @Override // java.text.SimpleDateFormat
    public void applyPattern(String str) {
        throw new UnsupportedOperationException("Method applyPattern() shouldn't be called");
    }

    private void superApplyPattern(String str) {
        super.applyPattern(str);
    }

    @Override // java.text.SimpleDateFormat
    public Date get2DigitYearStart() {
        throw new UnsupportedOperationException("Method get2DigitYearStart() shouldn't be called");
    }

    @Override // java.text.SimpleDateFormat
    public void set2DigitYearStart(Date date) {
        throw new UnsupportedOperationException("Method set2DigitYearStart() shouldn't be called");
    }

    @Override // java.text.SimpleDateFormat
    public void setDateFormatSymbols(DateFormatSymbols dateFormatSymbols) {
        throw new UnsupportedOperationException("Method setDateFormatSymbols() shouldn't be called");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Date toDate(int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        if (i7 == 60) {
            i7 = 59;
        }
        int i9 = i7;
        TimeZone timeZone = this.calendar.getTimeZone();
        try {
            this.calendar.setTimeZone(UTC);
            this.calendar.clear();
            this.calendar.set(i4, i3, i2, i5, i6, i9);
            if (i != -1 && i != this.calendar.get(7)) {
                throw new IllegalArgumentException("Inconsistent day-name");
            }
            this.calendar.add(12, i8);
            Date time = this.calendar.getTime();
            this.calendar.setTimeZone(timeZone);
            return time;
        } catch (Throwable th) {
            this.calendar.setTimeZone(timeZone);
            throw th;
        }
    }

    private static abstract class AbstractDateParser {
        static final int INVALID_CHAR = -1;
        static final int MAX_YEAR_DIGITS = 8;
        final ParsePosition pos;
        final String text;

        abstract Date tryParse() throws java.text.ParseException;

        AbstractDateParser(String str, ParsePosition parsePosition) {
            this.text = str;
            this.pos = parsePosition;
        }

        final Date parse() {
            int index = this.pos.getIndex();
            try {
                return tryParse();
            } catch (Exception e) {
                if (MailDateFormat.LOGGER.isLoggable(Level.FINE)) {
                    MailDateFormat.LOGGER.log(Level.FINE, "Bad date: '" + this.text + "'", (Throwable) e);
                }
                ParsePosition parsePosition = this.pos;
                parsePosition.setErrorIndex(parsePosition.getIndex());
                this.pos.setIndex(index);
                return null;
            }
        }

        final int parseDayName() throws java.text.ParseException {
            int i = getChar();
            if (i == -1) {
                throw new java.text.ParseException("Invalid day-name", this.pos.getIndex());
            }
            if (i != 70) {
                if (i != 77) {
                    if (i != 87) {
                        if (i != 83) {
                            if (i == 84) {
                                if (skipPair('u', 'e')) {
                                    return 3;
                                }
                                if (skipPair('h', 'u')) {
                                    return 5;
                                }
                            }
                        } else {
                            if (skipPair('u', 'n')) {
                                return 1;
                            }
                            if (skipPair('a', 't')) {
                                return 7;
                            }
                        }
                    } else if (skipPair('e', 'd')) {
                        return 4;
                    }
                } else if (skipPair('o', 'n')) {
                    return 2;
                }
            } else if (skipPair('r', UCharacterProperty.LATIN_SMALL_LETTER_I_)) {
                return 6;
            }
            ParsePosition parsePosition = this.pos;
            parsePosition.setIndex(parsePosition.getIndex() - 1);
            throw new java.text.ParseException("Invalid day-name", this.pos.getIndex());
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:100:0x0128  */
        /* JADX WARN: Code duplicated, block: B:102:0x012e  */
        /* JADX WARN: Code duplicated, block: B:105:0x0136 A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:107:0x0139  */
        /* JADX WARN: Code duplicated, block: B:109:0x0141  */
        /* JADX WARN: Code duplicated, block: B:115:0x0152  */
        /* JADX WARN: Code duplicated, block: B:118:0x015a A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:120:0x015c A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:21:0x0042  */
        /* JADX WARN: Code duplicated, block: B:23:0x0048  */
        /* JADX WARN: Code duplicated, block: B:26:0x0050 A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:28:0x0053  */
        /* JADX WARN: Code duplicated, block: B:30:0x005b  */
        /* JADX WARN: Code duplicated, block: B:33:0x0065 A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:35:0x0068  */
        /* JADX WARN: Code duplicated, block: B:37:0x0072  */
        /* JADX WARN: Code duplicated, block: B:40:0x007e A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:42:0x0081  */
        /* JADX WARN: Code duplicated, block: B:47:0x008f  */
        /* JADX WARN: Code duplicated, block: B:49:0x0095  */
        /* JADX WARN: Code duplicated, block: B:50:0x0097  */
        /* JADX WARN: Code duplicated, block: B:55:0x00a6  */
        /* JADX WARN: Code duplicated, block: B:56:0x00a8  */
        /* JADX WARN: Code duplicated, block: B:60:0x00bd A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:62:0x00bf A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:64:0x00c1  */
        /* JADX WARN: Code duplicated, block: B:77:0x00e4  */
        /* JADX WARN: Code duplicated, block: B:79:0x00ec  */
        /* JADX WARN: Code duplicated, block: B:80:0x00ee  */
        /* JADX WARN: Code duplicated, block: B:85:0x00fd  */
        /* JADX WARN: Code duplicated, block: B:86:0x00ff  */
        /* JADX WARN: Code duplicated, block: B:90:0x0111 A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:92:0x0113 A[ORIG_RETURN, RETURN] */
        /* JADX WARN: Code duplicated, block: B:94:0x0115  */
        final int parseMonthName(boolean z) throws java.text.ParseException {
            switch (getChar()) {
                case -1:
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 65:
                    if (!skipPair('u', 'g')) {
                        return 7;
                    }
                    if (z && skipAlternativePair('u', 'U', 'g', 'G')) {
                        return 7;
                    }
                    if (!skipPair('p', 'r')) {
                        return 3;
                    }
                    if (!z && skipAlternativePair('p', 'P', 'r', 'R')) {
                        return 3;
                    }
                    ParsePosition parsePosition = this.pos;
                    parsePosition.setIndex(parsePosition.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 68:
                    if (!skipPair('e', 'c')) {
                        return 11;
                    }
                    if (!z && skipAlternativePair('e', 'E', 'c', 'C')) {
                        return 11;
                    }
                    ParsePosition parsePosition2 = this.pos;
                    parsePosition2.setIndex(parsePosition2.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 70:
                    if (!skipPair('e', 'b') || (!z && skipAlternativePair('e', 'E', 'b', 'B'))) {
                        return 1;
                    }
                    ParsePosition parsePosition3 = this.pos;
                    parsePosition3.setIndex(parsePosition3.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 74:
                    if (!skipChar('u') || (!z && skipChar('U'))) {
                        if (skipChar('l')) {
                            return 6;
                        }
                        if (z && skipChar('L')) {
                            return 6;
                        }
                        if (skipChar('n')) {
                            return 5;
                        }
                        if (z && skipChar('N')) {
                            return 5;
                        }
                        ParsePosition parsePosition4 = this.pos;
                        parsePosition4.setIndex(parsePosition4.getIndex() - 1);
                    } else {
                        if (skipPair('a', 'n')) {
                            return 0;
                        }
                        if (!z && skipAlternativePair('a', 'A', 'n', 'N')) {
                            return 0;
                        }
                    }
                    ParsePosition parsePosition5 = this.pos;
                    parsePosition5.setIndex(parsePosition5.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 77:
                    if (!skipChar('a') || (!z && skipChar('A'))) {
                        if (skipChar('r')) {
                            return 2;
                        }
                        if (z && skipChar('R')) {
                            return 2;
                        }
                        if (skipChar('y')) {
                            return 4;
                        }
                        if (z && skipChar('Y')) {
                            return 4;
                        }
                        ParsePosition parsePosition6 = this.pos;
                        parsePosition6.setIndex(parsePosition6.getIndex() - 1);
                    }
                    ParsePosition parsePosition7 = this.pos;
                    parsePosition7.setIndex(parsePosition7.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 78:
                    if (!skipPair('o', 'v')) {
                        return 10;
                    }
                    if (!z && skipAlternativePair('o', 'O', 'v', 'V')) {
                        return 10;
                    }
                    ParsePosition parsePosition8 = this.pos;
                    parsePosition8.setIndex(parsePosition8.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 79:
                    if (!skipPair('c', 't')) {
                        return 9;
                    }
                    if (!z && skipAlternativePair('c', 'C', 't', 'T')) {
                        return 9;
                    }
                    ParsePosition parsePosition9 = this.pos;
                    parsePosition9.setIndex(parsePosition9.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 83:
                    if (!skipPair('e', 'p')) {
                        return 8;
                    }
                    if (!z && skipAlternativePair('e', 'E', 'p', 'P')) {
                        return 8;
                    }
                    ParsePosition parsePosition10 = this.pos;
                    parsePosition10.setIndex(parsePosition10.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 97:
                    if (!z) {
                        if (!skipPair('u', 'g')) {
                            return 7;
                        }
                        if (z) {
                        }
                        if (!skipPair('p', 'r')) {
                            return 3;
                        }
                        if (!z) {
                            return 3;
                        }
                        break;
                    }
                    ParsePosition parsePosition11 = this.pos;
                    parsePosition11.setIndex(parsePosition11.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 100:
                    if (!z) {
                        if (!skipPair('e', 'c')) {
                            return 11;
                        }
                        if (!z) {
                            return 11;
                        }
                    }
                    ParsePosition parsePosition12 = this.pos;
                    parsePosition12.setIndex(parsePosition12.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 102:
                    if (!z) {
                        if (!skipPair('e', 'b')) {
                            break;
                        }
                        return 1;
                    }
                    ParsePosition parsePosition13 = this.pos;
                    parsePosition13.setIndex(parsePosition13.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 106:
                    if (!z) {
                        if (!skipChar('u')) {
                            if (skipChar('l')) {
                                return 6;
                            }
                            if (z) {
                            }
                            if (skipChar('n')) {
                                return 5;
                            }
                            if (z) {
                            }
                            ParsePosition parsePosition14 = this.pos;
                            parsePosition14.setIndex(parsePosition14.getIndex() - 1);
                        } else {
                            if (skipChar('l')) {
                                return 6;
                            }
                            if (z) {
                            }
                            if (skipChar('n')) {
                                return 5;
                            }
                            if (z) {
                            }
                            ParsePosition parsePosition15 = this.pos;
                            parsePosition15.setIndex(parsePosition15.getIndex() - 1);
                        }
                        break;
                    }
                    ParsePosition parsePosition16 = this.pos;
                    parsePosition16.setIndex(parsePosition16.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 109:
                    if (!z) {
                        if (!skipChar('a')) {
                            if (skipChar('r')) {
                                return 2;
                            }
                            if (z) {
                            }
                            if (skipChar('y')) {
                                return 4;
                            }
                            if (z) {
                            }
                            ParsePosition parsePosition17 = this.pos;
                            parsePosition17.setIndex(parsePosition17.getIndex() - 1);
                        } else {
                            if (skipChar('r')) {
                                return 2;
                            }
                            if (z) {
                            }
                            if (skipChar('y')) {
                                return 4;
                            }
                            if (z) {
                            }
                            ParsePosition parsePosition18 = this.pos;
                            parsePosition18.setIndex(parsePosition18.getIndex() - 1);
                        }
                        break;
                    }
                    ParsePosition parsePosition19 = this.pos;
                    parsePosition19.setIndex(parsePosition19.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 110:
                    if (!z) {
                        if (!skipPair('o', 'v')) {
                            return 10;
                        }
                        if (!z) {
                            return 10;
                        }
                    }
                    ParsePosition parsePosition110 = this.pos;
                    parsePosition110.setIndex(parsePosition110.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 111:
                    if (!z) {
                        if (!skipPair('c', 't')) {
                            return 9;
                        }
                        if (!z) {
                            return 9;
                        }
                    }
                    ParsePosition parsePosition111 = this.pos;
                    parsePosition111.setIndex(parsePosition111.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                case 115:
                    if (!z) {
                        if (!skipPair('e', 'p')) {
                            return 8;
                        }
                        if (!z) {
                            return 8;
                        }
                    }
                    ParsePosition parsePosition112 = this.pos;
                    parsePosition112.setIndex(parsePosition112.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
                default:
                    ParsePosition parsePosition113 = this.pos;
                    parsePosition113.setIndex(parsePosition113.getIndex() - 1);
                    throw new java.text.ParseException("Invalid month", this.pos.getIndex());
            }
        }

        final int parseZoneOffset() throws java.text.ParseException {
            int i = getChar();
            if (i == 43 || i == 45) {
                int asciiDigits = parseAsciiDigits(4, 4, true);
                if (!isValidZoneOffset(asciiDigits)) {
                    ParsePosition parsePosition = this.pos;
                    parsePosition.setIndex(parsePosition.getIndex() - 5);
                    throw new java.text.ParseException("Invalid zone", this.pos.getIndex());
                }
                return (i != 43 ? 1 : -1) * (((asciiDigits / 100) * 60) + (asciiDigits % 100));
            }
            if (i != -1) {
                ParsePosition parsePosition2 = this.pos;
                parsePosition2.setIndex(parsePosition2.getIndex() - 1);
            }
            throw new java.text.ParseException("Invalid zone", this.pos.getIndex());
        }

        boolean isValidZoneOffset(int i) {
            return i % 100 < 60;
        }

        final int parseAsciiDigits(int i) throws java.text.ParseException {
            return parseAsciiDigits(i, i);
        }

        final int parseAsciiDigits(int i, int i2) throws java.text.ParseException {
            return parseAsciiDigits(i, i2, false);
        }

        final int parseAsciiDigits(int i, int i2, boolean z) throws java.text.ParseException {
            String string;
            int i3 = 0;
            int asciiDigit = 0;
            while (i3 < i2 && peekAsciiDigit()) {
                asciiDigit = (asciiDigit * 10) + getAsciiDigit();
                i3++;
            }
            if (i3 >= i && (i3 != i2 || z || !peekAsciiDigit())) {
                return asciiDigit;
            }
            ParsePosition parsePosition = this.pos;
            parsePosition.setIndex(parsePosition.getIndex() - i3);
            if (i == i2) {
                string = Integer.toString(i);
            } else {
                string = "between " + i + " and " + i2;
            }
            throw new java.text.ParseException("Invalid input: expected " + string + " ASCII digits", this.pos.getIndex());
        }

        final void parseFoldingWhiteSpace() throws java.text.ParseException {
            if (!skipFoldingWhiteSpace()) {
                throw new java.text.ParseException("Invalid input: expected FWS", this.pos.getIndex());
            }
        }

        final void parseChar(char c) throws java.text.ParseException {
            if (skipChar(c)) {
                return;
            }
            throw new java.text.ParseException("Invalid input: expected '" + c + "'", this.pos.getIndex());
        }

        final int getAsciiDigit() {
            int i = getChar();
            if (48 <= i && i <= 57) {
                return Character.digit((char) i, 10);
            }
            if (i != -1) {
                ParsePosition parsePosition = this.pos;
                parsePosition.setIndex(parsePosition.getIndex() - 1);
            }
            return -1;
        }

        final int getChar() {
            if (this.pos.getIndex() >= this.text.length()) {
                return -1;
            }
            char cCharAt = this.text.charAt(this.pos.getIndex());
            ParsePosition parsePosition = this.pos;
            parsePosition.setIndex(parsePosition.getIndex() + 1);
            return cCharAt;
        }

        boolean skipFoldingWhiteSpace() {
            if (skipChar(TokenParser.SP)) {
                if (!peekFoldingWhiteSpace()) {
                    return true;
                }
                ParsePosition parsePosition = this.pos;
                parsePosition.setIndex(parsePosition.getIndex() - 1);
            } else if (!peekFoldingWhiteSpace()) {
                return false;
            }
            int index = this.pos.getIndex();
            if (skipWhiteSpace()) {
                while (skipNewline()) {
                    if (!skipWhiteSpace()) {
                        this.pos.setIndex(index);
                        return false;
                    }
                }
                return true;
            }
            if (skipNewline() && skipWhiteSpace()) {
                return true;
            }
            this.pos.setIndex(index);
            return false;
        }

        final boolean skipWhiteSpace() {
            int index = this.pos.getIndex();
            while (skipAlternative(TokenParser.SP, '\t')) {
            }
            return this.pos.getIndex() > index;
        }

        final boolean skipNewline() {
            return skipPair('\r', '\n');
        }

        final boolean skipAlternativeTriple(char c, char c2, char c3, char c4, char c5, char c6) {
            if (!skipAlternativePair(c, c2, c3, c4)) {
                return false;
            }
            if (skipAlternative(c5, c6)) {
                return true;
            }
            ParsePosition parsePosition = this.pos;
            parsePosition.setIndex(parsePosition.getIndex() - 2);
            return false;
        }

        final boolean skipAlternativePair(char c, char c2, char c3, char c4) {
            if (!skipAlternative(c, c2)) {
                return false;
            }
            if (skipAlternative(c3, c4)) {
                return true;
            }
            ParsePosition parsePosition = this.pos;
            parsePosition.setIndex(parsePosition.getIndex() - 1);
            return false;
        }

        final boolean skipAlternative(char c, char c2) {
            return skipChar(c) || skipChar(c2);
        }

        final boolean skipPair(char c, char c2) {
            if (!skipChar(c)) {
                return false;
            }
            if (skipChar(c2)) {
                return true;
            }
            ParsePosition parsePosition = this.pos;
            parsePosition.setIndex(parsePosition.getIndex() - 1);
            return false;
        }

        final boolean skipChar(char c) {
            if (this.pos.getIndex() >= this.text.length() || this.text.charAt(this.pos.getIndex()) != c) {
                return false;
            }
            ParsePosition parsePosition = this.pos;
            parsePosition.setIndex(parsePosition.getIndex() + 1);
            return true;
        }

        final boolean peekAsciiDigit() {
            return this.pos.getIndex() < this.text.length() && '0' <= this.text.charAt(this.pos.getIndex()) && this.text.charAt(this.pos.getIndex()) <= '9';
        }

        boolean peekFoldingWhiteSpace() {
            if (this.pos.getIndex() < this.text.length()) {
                return this.text.charAt(this.pos.getIndex()) == ' ' || this.text.charAt(this.pos.getIndex()) == '\t' || this.text.charAt(this.pos.getIndex()) == '\r';
            }
            return false;
        }

        final boolean peekChar(char c) {
            return this.pos.getIndex() < this.text.length() && this.text.charAt(this.pos.getIndex()) == c;
        }
    }

    private class Rfc2822StrictParser extends AbstractDateParser {
        boolean isMonthNameCaseSensitive() {
            return true;
        }

        Rfc2822StrictParser(String str, ParsePosition parsePosition) {
            super(str, parsePosition);
        }

        @Override // javax.mail.internet.MailDateFormat.AbstractDateParser
        Date tryParse() throws java.text.ParseException {
            int optionalBegin = parseOptionalBegin();
            int day = parseDay();
            int month = parseMonth();
            int year = parseYear();
            parseFoldingWhiteSpace();
            int hour = parseHour();
            parseChar(AbstractJsonLexerKt.COLON);
            int minute = parseMinute();
            int second = skipChar(AbstractJsonLexerKt.COLON) ? parseSecond() : 0;
            parseFwsBetweenTimeOfDayAndZone();
            try {
                return MailDateFormat.this.toDate(optionalBegin, day, month, year, hour, minute, second, parseZone());
            } catch (IllegalArgumentException unused) {
                throw new java.text.ParseException("Invalid input: some of the calendar fields have invalid values, or day-name is inconsistent with date", this.pos.getIndex());
            }
        }

        int parseOptionalBegin() throws java.text.ParseException {
            if (peekAsciiDigit()) {
                return -1;
            }
            skipFoldingWhiteSpace();
            int dayName = parseDayName();
            parseChar(AbstractJsonLexerKt.COMMA);
            return dayName;
        }

        int parseDay() throws java.text.ParseException {
            skipFoldingWhiteSpace();
            return parseAsciiDigits(1, 2);
        }

        int parseMonth() throws java.text.ParseException {
            parseFwsInMonth();
            int monthName = parseMonthName(isMonthNameCaseSensitive());
            parseFwsInMonth();
            return monthName;
        }

        void parseFwsInMonth() throws java.text.ParseException {
            parseFoldingWhiteSpace();
        }

        int parseYear() throws java.text.ParseException {
            int asciiDigits = parseAsciiDigits(4, 8);
            if (asciiDigits >= 1900) {
                return asciiDigits;
            }
            this.pos.setIndex(this.pos.getIndex() - 4);
            while (this.text.charAt(this.pos.getIndex() - 1) == '0') {
                this.pos.setIndex(this.pos.getIndex() - 1);
            }
            throw new java.text.ParseException("Invalid year", this.pos.getIndex());
        }

        int parseHour() throws java.text.ParseException {
            return parseAsciiDigits(2);
        }

        int parseMinute() throws java.text.ParseException {
            return parseAsciiDigits(2);
        }

        int parseSecond() throws java.text.ParseException {
            return parseAsciiDigits(2);
        }

        void parseFwsBetweenTimeOfDayAndZone() throws java.text.ParseException {
            parseFoldingWhiteSpace();
        }

        int parseZone() throws java.text.ParseException {
            return parseZoneOffset();
        }
    }

    private class Rfc2822LenientParser extends Rfc2822StrictParser {
        private Boolean hasDefaultFws;

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        boolean isMonthNameCaseSensitive() {
            return false;
        }

        @Override // javax.mail.internet.MailDateFormat.AbstractDateParser
        boolean isValidZoneOffset(int i) {
            return true;
        }

        Rfc2822LenientParser(String str, ParsePosition parsePosition) {
            super(str, parsePosition);
        }

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        int parseOptionalBegin() {
            while (this.pos.getIndex() < this.text.length() && !peekAsciiDigit()) {
                this.pos.setIndex(this.pos.getIndex() + 1);
            }
            return -1;
        }

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        int parseDay() throws java.text.ParseException {
            skipFoldingWhiteSpace();
            return parseAsciiDigits(1, 3);
        }

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        void parseFwsInMonth() throws java.text.ParseException {
            Boolean bool = this.hasDefaultFws;
            if (bool == null) {
                this.hasDefaultFws = Boolean.valueOf(!skipChar(Soundex.SILENT_MARKER));
                skipFoldingWhiteSpace();
            } else if (bool.booleanValue()) {
                skipFoldingWhiteSpace();
            } else {
                parseChar(Soundex.SILENT_MARKER);
            }
        }

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        int parseYear() throws java.text.ParseException {
            int asciiDigits = parseAsciiDigits(1, 8);
            if (asciiDigits >= 1000) {
                return asciiDigits;
            }
            return asciiDigits >= 50 ? asciiDigits + 1900 : asciiDigits + 2000;
        }

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        int parseHour() throws java.text.ParseException {
            return parseAsciiDigits(1, 2);
        }

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        int parseMinute() throws java.text.ParseException {
            return parseAsciiDigits(1, 2);
        }

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        int parseSecond() throws java.text.ParseException {
            return parseAsciiDigits(1, 2);
        }

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        void parseFwsBetweenTimeOfDayAndZone() throws java.text.ParseException {
            skipFoldingWhiteSpace();
        }

        @Override // javax.mail.internet.MailDateFormat.Rfc2822StrictParser
        int parseZone() throws java.text.ParseException {
            int i;
            try {
                try {
                    if (this.pos.getIndex() >= this.text.length()) {
                        throw new java.text.ParseException("Missing zone", this.pos.getIndex());
                    }
                    if (!peekChar('+') && !peekChar(Soundex.SILENT_MARKER)) {
                        if (skipAlternativePair('U', 'u', 'T', 't') || skipAlternativeTriple('G', 'g', 'M', 'm', 'T', 't')) {
                            return 0;
                        }
                        if (skipAlternative('E', 'e')) {
                            i = 4;
                        } else if (skipAlternative('C', 'c')) {
                            i = 5;
                        } else if (skipAlternative('M', 'm')) {
                            i = 6;
                        } else {
                            if (!skipAlternative('P', 'p')) {
                                throw new java.text.ParseException("Invalid zone", this.pos.getIndex());
                            }
                            i = 7;
                        }
                        if (skipAlternativePair('S', 's', 'T', 't')) {
                            i++;
                        } else if (!skipAlternativePair('D', 'd', 'T', 't')) {
                            this.pos.setIndex(this.pos.getIndex() - 1);
                            throw new java.text.ParseException("Invalid zone", this.pos.getIndex());
                        }
                        return i * 60;
                    }
                    return parseZoneOffset();
                } catch (java.text.ParseException e) {
                    e = e;
                }
            } catch (java.text.ParseException e2) {
                e = e2;
            }
            if (MailDateFormat.LOGGER.isLoggable(Level.FINE)) {
                MailDateFormat.LOGGER.log(Level.FINE, "No timezone? : '" + this.text + "'", (Throwable) e);
            }
            return 0;
        }

        @Override // javax.mail.internet.MailDateFormat.AbstractDateParser
        boolean skipFoldingWhiteSpace() {
            char cCharAt;
            boolean zPeekFoldingWhiteSpace = peekFoldingWhiteSpace();
            while (this.pos.getIndex() < this.text.length() && ((cCharAt = this.text.charAt(this.pos.getIndex())) == '\t' || cCharAt == '\n' || cCharAt == '\r' || cCharAt == ' ')) {
                this.pos.setIndex(this.pos.getIndex() + 1);
            }
            return zPeekFoldingWhiteSpace;
        }

        @Override // javax.mail.internet.MailDateFormat.AbstractDateParser
        boolean peekFoldingWhiteSpace() {
            if (super.peekFoldingWhiteSpace()) {
                return true;
            }
            return this.pos.getIndex() < this.text.length() && this.text.charAt(this.pos.getIndex()) == '\n';
        }
    }
}
