package com.ibm.icu.text;

import androidx.core.text.util.LocalePreferences;
import com.huawei.hms.framework.common.ContainerUtils;
import com.ibm.icu.impl.DateNumberFormat;
import com.ibm.icu.impl.DayPeriodRules;
import com.ibm.icu.impl.ICUCache;
import com.ibm.icu.impl.ICUData;
import com.ibm.icu.impl.ICUResourceBundle;
import com.ibm.icu.impl.JavaTimeConverters;
import com.ibm.icu.impl.PatternProps;
import com.ibm.icu.impl.PatternTokenizer;
import com.ibm.icu.impl.SimpleCache;
import com.ibm.icu.impl.SimpleFormatterImpl;
import com.ibm.icu.lang.UCharacter;
import com.ibm.icu.util.BasicTimeZone;
import com.ibm.icu.util.Calendar;
import com.ibm.icu.util.HebrewCalendar;
import com.ibm.icu.util.Output;
import com.ibm.icu.util.TimeZone;
import com.ibm.icu.util.TimeZoneTransition;
import com.ibm.icu.util.ULocale;
import com.ibm.icu.util.UResourceBundle;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.text.AttributedCharacterIterator;
import java.text.AttributedString;
import java.text.FieldPosition;
import java.text.Format;
import java.text.ParsePosition;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.MissingResourceException;
import java.util.UUID;

/* JADX INFO: loaded from: classes5.dex */
public class SimpleDateFormat extends DateFormat {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int DECIMAL_BUF_SIZE = 10;
    static boolean DelayedHebrewMonthCheck = false;
    private static final String FALLBACKPATTERN = "yy/MM/dd HH:mm";
    private static final int HEBREW_CAL_CUR_MILLENIUM_END_YEAR = 6000;
    private static final int HEBREW_CAL_CUR_MILLENIUM_START_YEAR = 5000;
    private static final int ISOSpecialEra = -32000;
    private static final long MAX_DAYLIGHT_DETECTION_RANGE = 946080000000L;
    private static final String NUMERIC_FORMAT_CHARS = "ADdFgHhKkmrSsuWwYy";
    private static final String NUMERIC_FORMAT_CHARS2 = "ceLMQq";
    private static final String SUPPRESS_NEGATIVE_PREFIX = "\uab00";
    static final int currentSerialVersion = 2;
    private static final int millisPerHour = 3600000;
    private static final long serialVersionUID = 4774881970558875024L;
    private transient BreakIterator capitalizationBrkIter;
    private transient char[] decDigits;
    private transient char[] decimalBuf;
    private transient long defaultCenturyBase;
    private Date defaultCenturyStart;
    private transient int defaultCenturyStartYear;
    private DateFormatSymbols formatData;
    private transient boolean hasHanYearChar;
    private transient boolean hasMinute;
    private transient boolean hasSecond;
    private transient ULocale locale;
    private HashMap<String, NumberFormat> numberFormatters;
    private String override;
    private HashMap<Character, String> overrideMap;
    private String pattern;
    private transient Object[] patternItems;
    private int serialVersionOnStream;
    private volatile TimeZoneFormat tzFormat;
    private transient boolean useFastFormat;
    private transient boolean useLocalZeroPaddingNumberFormat;
    private static final int[] CALENDAR_FIELD_TO_LEVEL = {0, 10, 20, 20, 30, 30, 20, 30, 30, 40, 50, 50, 60, 70, 80, 0, 0, 10, 30, 10, 0, 40, 0, 0};
    private static final int[] PATTERN_CHAR_TO_LEVEL = {-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 40, -1, -1, 20, 30, 30, 0, 50, -1, -1, 50, 20, 20, -1, 0, -1, 20, -1, 80, -1, 10, 0, 30, 0, 10, 0, -1, -1, -1, -1, -1, -1, 40, -1, 30, 30, 30, -1, 0, 50, -1, -1, 50, -1, 60, -1, -1, -1, 20, 10, 70, -1, 10, 0, 20, 0, 10, 0, -1, -1, -1, -1, -1};
    private static final boolean[] PATTERN_CHAR_IS_SYNTAX = {false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false};
    private static ULocale cachedDefaultLocale = null;
    private static String cachedDefaultPattern = null;
    private static final int[] PATTERN_CHAR_TO_INDEX = {-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 22, 36, -1, 10, 9, 11, 0, 5, -1, -1, 16, 26, 2, -1, 31, -1, 27, -1, 8, -1, 30, 29, 13, 32, 18, 23, -1, -1, -1, -1, -1, -1, 14, 35, 25, 3, 19, -1, 21, 15, -1, -1, 4, -1, 6, -1, -1, -1, 28, 34, 7, -1, 20, 24, 12, 33, 1, 17, -1, -1, -1, -1, -1};
    private static final int[] PATTERN_INDEX_TO_CALENDAR_FIELD = {0, 1, 2, 5, 11, 11, 12, 13, 14, 7, 6, 8, 3, 4, 9, 10, 10, 15, 17, 18, 19, 20, 21, 15, 15, 18, 2, 2, 2, 15, 1, 15, 15, 15, 19, -1, -2};
    private static final int[] PATTERN_INDEX_TO_DATE_FORMAT_FIELD = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37};
    private static final DateFormat.Field[] PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE = {DateFormat.Field.ERA, DateFormat.Field.YEAR, DateFormat.Field.MONTH, DateFormat.Field.DAY_OF_MONTH, DateFormat.Field.HOUR_OF_DAY1, DateFormat.Field.HOUR_OF_DAY0, DateFormat.Field.MINUTE, DateFormat.Field.SECOND, DateFormat.Field.MILLISECOND, DateFormat.Field.DAY_OF_WEEK, DateFormat.Field.DAY_OF_YEAR, DateFormat.Field.DAY_OF_WEEK_IN_MONTH, DateFormat.Field.WEEK_OF_YEAR, DateFormat.Field.WEEK_OF_MONTH, DateFormat.Field.AM_PM, DateFormat.Field.HOUR1, DateFormat.Field.HOUR0, DateFormat.Field.TIME_ZONE, DateFormat.Field.YEAR_WOY, DateFormat.Field.DOW_LOCAL, DateFormat.Field.EXTENDED_YEAR, DateFormat.Field.JULIAN_DAY, DateFormat.Field.MILLISECONDS_IN_DAY, DateFormat.Field.TIME_ZONE, DateFormat.Field.TIME_ZONE, DateFormat.Field.DAY_OF_WEEK, DateFormat.Field.MONTH, DateFormat.Field.QUARTER, DateFormat.Field.QUARTER, DateFormat.Field.TIME_ZONE, DateFormat.Field.YEAR, DateFormat.Field.TIME_ZONE, DateFormat.Field.TIME_ZONE, DateFormat.Field.TIME_ZONE, DateFormat.Field.RELATED_YEAR, DateFormat.Field.AM_PM_MIDNIGHT_NOON, DateFormat.Field.FLEXIBLE_DAY_PERIOD, DateFormat.Field.TIME_SEPARATOR};
    private static ICUCache<String, Object[]> PARSED_PATTERN_CACHE = new SimpleCache();
    static final UnicodeSet DATE_PATTERN_TYPE = new UnicodeSet("[GyYuUQqMLlwWd]").freeze();

    private enum ContextValue {
        UNKNOWN,
        CAPITALIZATION_FOR_MIDDLE_OF_SENTENCE,
        CAPITALIZATION_FOR_BEGINNING_OF_SENTENCE,
        CAPITALIZATION_FOR_UI_LIST_OR_MENU,
        CAPITALIZATION_FOR_STANDALONE
    }

    private boolean allowNumericFallback(int i) {
        return i == 26 || i == 19 || i == 25 || i == 30 || i == 27 || i == 28;
    }

    private static int getLevelFromChar(char c) {
        int[] iArr = PATTERN_CHAR_TO_LEVEL;
        if (c < iArr.length) {
            return iArr[c & 255];
        }
        return -1;
    }

    private static boolean isSyntaxChar(char c) {
        boolean[] zArr = PATTERN_CHAR_IS_SYNTAX;
        if (c < zArr.length) {
            return zArr[c & 255];
        }
        return false;
    }

    public SimpleDateFormat() {
        this(getDefaultPattern(), null, null, null, null, true, null);
    }

    public SimpleDateFormat(String str) {
        this(str, null, null, null, null, true, null);
    }

    public SimpleDateFormat(String str, Locale locale) {
        this(str, null, null, null, ULocale.forLocale(locale), true, null);
    }

    public SimpleDateFormat(String str, ULocale uLocale) {
        this(str, null, null, null, uLocale, true, null);
    }

    public SimpleDateFormat(String str, String str2, ULocale uLocale) {
        this(str, null, null, null, uLocale, false, str2);
    }

    public SimpleDateFormat(String str, DateFormatSymbols dateFormatSymbols) {
        this(str, (DateFormatSymbols) dateFormatSymbols.clone(), null, null, null, true, null);
    }

    @Deprecated
    public SimpleDateFormat(String str, DateFormatSymbols dateFormatSymbols, ULocale uLocale) {
        this(str, (DateFormatSymbols) dateFormatSymbols.clone(), null, null, uLocale, true, null);
    }

    SimpleDateFormat(String str, DateFormatSymbols dateFormatSymbols, Calendar calendar, ULocale uLocale, boolean z, String str2) {
        this(str, (DateFormatSymbols) dateFormatSymbols.clone(), (Calendar) calendar.clone(), null, uLocale, z, str2);
    }

    private SimpleDateFormat(String str, DateFormatSymbols dateFormatSymbols, Calendar calendar, NumberFormat numberFormat, ULocale uLocale, boolean z, String str2) {
        this.serialVersionOnStream = 2;
        this.capitalizationBrkIter = null;
        this.pattern = str;
        this.formatData = dateFormatSymbols;
        this.calendar = calendar;
        this.numberFormat = numberFormat;
        this.locale = uLocale;
        this.useFastFormat = z;
        this.override = str2;
        initialize();
    }

    @Deprecated
    public static SimpleDateFormat getInstance(Calendar.FormatConfiguration formatConfiguration) {
        String overrideString = formatConfiguration.getOverrideString();
        return new SimpleDateFormat(formatConfiguration.getPatternString(), formatConfiguration.getDateFormatSymbols(), formatConfiguration.getCalendar(), null, formatConfiguration.getLocale(), overrideString != null && overrideString.length() > 0, formatConfiguration.getOverrideString());
    }

    private void initialize() {
        ULocale uLocale;
        if (this.locale == null) {
            this.locale = ULocale.getDefault(ULocale.Category.FORMAT);
        }
        if (this.formatData == null) {
            this.formatData = new DateFormatSymbols(this.locale);
        }
        if (this.calendar == null) {
            this.calendar = Calendar.getInstance(this.locale);
        }
        if (this.numberFormat == null) {
            NumberingSystem numberingSystem = NumberingSystem.getInstance(this.locale);
            String description = numberingSystem.getDescription();
            if (numberingSystem.isAlgorithmic() || description.length() != 10) {
                this.numberFormat = NumberFormat.getInstance(this.locale);
            } else {
                this.numberFormat = new DateNumberFormat(this.locale, description, numberingSystem.getName());
            }
        }
        if (this.numberFormat instanceof DecimalFormat) {
            fixNumberFormatForDates(this.numberFormat);
        }
        this.defaultCenturyBase = System.currentTimeMillis();
        setLocale(this.calendar.getLocale(ULocale.VALID_LOCALE), this.calendar.getLocale(ULocale.ACTUAL_LOCALE));
        initLocalZeroPaddingNumberFormat();
        parsePattern();
        if (this.override == null && this.hasHanYearChar && this.calendar != null && this.calendar.getType().equals("japanese") && (uLocale = this.locale) != null && uLocale.getLanguage().equals("ja")) {
            this.override = "y=jpanyear";
        }
        if (this.override != null) {
            initNumberFormatters(this.locale);
        }
    }

    private synchronized void initializeTimeZoneFormat(boolean z) {
        String str;
        if (!z) {
            if (this.tzFormat == null) {
            }
        }
        this.tzFormat = TimeZoneFormat.getInstance(this.locale);
        if (this.numberFormat instanceof DecimalFormat) {
            String[] digitStringsLocal = ((DecimalFormat) this.numberFormat).getDecimalFormatSymbols().getDigitStringsLocal();
            StringBuilder sb = new StringBuilder();
            for (String str2 : digitStringsLocal) {
                sb.append(str2);
            }
            str = sb.toString();
        } else {
            str = this.numberFormat instanceof DateNumberFormat ? new String(((DateNumberFormat) this.numberFormat).getDigits()) : null;
        }
        if (str != null && !this.tzFormat.getGMTOffsetDigits().equals(str)) {
            if (this.tzFormat.isFrozen()) {
                this.tzFormat = this.tzFormat.cloneAsThawed();
            }
            this.tzFormat.setGMTOffsetDigits(str);
        }
    }

    private TimeZoneFormat tzFormat() {
        if (this.tzFormat == null) {
            initializeTimeZoneFormat(false);
        }
        return this.tzFormat;
    }

    private static synchronized String getDefaultPattern() {
        ULocale uLocale = ULocale.getDefault(ULocale.Category.FORMAT);
        if (!uLocale.equals(cachedDefaultLocale)) {
            cachedDefaultLocale = uLocale;
            Calendar calendar = Calendar.getInstance(uLocale);
            try {
                ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) UResourceBundle.getBundleInstance(ICUData.ICU_BASE_NAME, cachedDefaultLocale);
                ICUResourceBundle iCUResourceBundleFindWithFallback = iCUResourceBundle.findWithFallback("calendar/" + calendar.getType() + "/DateTimePatterns");
                if (iCUResourceBundleFindWithFallback == null) {
                    iCUResourceBundleFindWithFallback = iCUResourceBundle.findWithFallback("calendar/gregorian/DateTimePatterns");
                }
                if (iCUResourceBundleFindWithFallback == null || iCUResourceBundleFindWithFallback.getSize() < 9) {
                    cachedDefaultPattern = FALLBACKPATTERN;
                } else {
                    cachedDefaultPattern = SimpleFormatterImpl.formatRawPattern(Calendar.getDateAtTimePattern(calendar, cachedDefaultLocale, 3), 2, 2, iCUResourceBundleFindWithFallback.getString(3), iCUResourceBundleFindWithFallback.getString(7));
                }
            } catch (MissingResourceException unused) {
                cachedDefaultPattern = FALLBACKPATTERN;
            }
        }
        return cachedDefaultPattern;
    }

    private void parseAmbiguousDatesAsAfter(Date date) {
        this.defaultCenturyStart = date;
        this.calendar.setTime(date);
        this.defaultCenturyStartYear = this.calendar.get(1);
    }

    private void initializeDefaultCenturyStart(long j) {
        this.defaultCenturyBase = j;
        Calendar calendar = (Calendar) this.calendar.clone();
        calendar.setTimeInMillis(j);
        calendar.add(1, -80);
        this.defaultCenturyStart = calendar.getTime();
        this.defaultCenturyStartYear = calendar.get(1);
    }

    private Date getDefaultCenturyStart() {
        if (this.defaultCenturyStart == null) {
            initializeDefaultCenturyStart(this.defaultCenturyBase);
        }
        return this.defaultCenturyStart;
    }

    private int getDefaultCenturyStartYear() {
        if (this.defaultCenturyStart == null) {
            initializeDefaultCenturyStart(this.defaultCenturyBase);
        }
        return this.defaultCenturyStartYear;
    }

    public void set2DigitYearStart(Date date) {
        parseAmbiguousDatesAsAfter(date);
    }

    public Date get2DigitYearStart() {
        return getDefaultCenturyStart();
    }

    @Override // com.ibm.icu.text.DateFormat
    public void setContext(DisplayContext displayContext) {
        super.setContext(displayContext);
        if (this.capitalizationBrkIter == null) {
            if (displayContext == DisplayContext.CAPITALIZATION_FOR_BEGINNING_OF_SENTENCE || displayContext == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU || displayContext == DisplayContext.CAPITALIZATION_FOR_STANDALONE) {
                this.capitalizationBrkIter = BreakIterator.getSentenceInstance(this.locale);
            }
        }
    }

    @Override // com.ibm.icu.text.DateFormat
    public StringBuffer format(Calendar calendar, StringBuffer stringBuffer, FieldPosition fieldPosition) {
        return format(calendar, stringBuffer, fieldPosition, null);
    }

    StringBuffer format(Calendar calendar, StringBuffer stringBuffer, FieldPosition fieldPosition, List<FieldPosition> list) {
        TimeZone timeZone;
        if (calendar == this.calendar || calendar.getType().equals(this.calendar.getType())) {
            timeZone = null;
        } else {
            this.calendar.setTimeInMillis(calendar.getTimeInMillis());
            timeZone = this.calendar.getTimeZone();
            this.calendar.setTimeZone(calendar.getTimeZone());
            calendar = this.calendar;
        }
        StringBuffer stringBuffer2 = format(calendar, getContext(DisplayContext.Type.CAPITALIZATION), stringBuffer, fieldPosition, list);
        if (timeZone != null) {
            this.calendar.setTimeZone(timeZone);
        }
        return stringBuffer2;
    }

    private StringBuffer format(Calendar calendar, DisplayContext displayContext, StringBuffer stringBuffer, FieldPosition fieldPosition, List<FieldPosition> list) {
        StringBuffer stringBuffer2;
        int i;
        StringBuffer stringBuffer3 = stringBuffer;
        FieldPosition fieldPosition2 = fieldPosition;
        fieldPosition2.setBeginIndex(0);
        fieldPosition2.setEndIndex(0);
        Object[] patternItems = getPatternItems();
        int i2 = 0;
        while (i2 < patternItems.length) {
            Object obj = patternItems[i2];
            if (obj instanceof String) {
                stringBuffer3.append((String) obj);
                stringBuffer2 = stringBuffer3;
                i = i2;
            } else {
                PatternItem patternItem = (PatternItem) obj;
                int length = list != null ? stringBuffer3.length() : 0;
                if (this.useFastFormat) {
                    i = i2;
                    subFormat(stringBuffer3, patternItem.type, patternItem.length, stringBuffer3.length(), i, displayContext, fieldPosition2, patternItem.type, calendar);
                    stringBuffer2 = stringBuffer3;
                } else {
                    stringBuffer2 = stringBuffer3;
                    i = i2;
                    stringBuffer2.append(subFormat(patternItem.type, patternItem.length, stringBuffer2.length(), i2, displayContext, fieldPosition, patternItem.type, calendar));
                }
                if (list != null) {
                    int length2 = stringBuffer2.length();
                    if (length2 - length > 0) {
                        FieldPosition fieldPosition3 = new FieldPosition(patternCharToDateFormatField(patternItem.type));
                        fieldPosition3.setBeginIndex(length);
                        fieldPosition3.setEndIndex(length2);
                        list.add(fieldPosition3);
                    }
                }
            }
            i2 = i + 1;
            fieldPosition2 = fieldPosition;
            stringBuffer3 = stringBuffer2;
        }
        return stringBuffer3;
    }

    private static int getIndexFromChar(char c) {
        int[] iArr = PATTERN_CHAR_TO_INDEX;
        if (c < iArr.length) {
            return iArr[c & 255];
        }
        return -1;
    }

    protected DateFormat.Field patternCharToDateFormatField(char c) {
        int indexFromChar = getIndexFromChar(c);
        if (indexFromChar != -1) {
            return PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar];
        }
        return null;
    }

    protected String subFormat(char c, int i, int i2, FieldPosition fieldPosition, DateFormatSymbols dateFormatSymbols, Calendar calendar) throws IllegalArgumentException {
        return subFormat(c, i, i2, 0, DisplayContext.CAPITALIZATION_NONE, fieldPosition, c, calendar);
    }

    @Deprecated
    protected String subFormat(char c, int i, int i2, int i3, DisplayContext displayContext, FieldPosition fieldPosition, char c2, Calendar calendar) {
        StringBuffer stringBuffer = new StringBuffer();
        subFormat(stringBuffer, c, i, i2, i3, displayContext, fieldPosition, c2, calendar);
        return stringBuffer.toString();
    }

    /* JADX WARN: Code duplicated, block: B:228:0x04ed  */
    /* JADX WARN: Code duplicated, block: B:231:0x04fc A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:232:0x04fe  */
    /* JADX WARN: Code duplicated, block: B:233:0x0508  */
    /* JADX WARN: Code duplicated, block: B:238:0x051b  */
    /* JADX WARN: Code duplicated, block: B:327:0x06cb  */
    /* JADX WARN: Code duplicated, block: B:328:0x06d5  */
    /* JADX WARN: Code duplicated, block: B:345:0x0739 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:352:0x0755  */
    /* JADX WARN: Code duplicated, block: B:354:0x0758 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:356:0x075d  */
    /* JADX WARN: Code duplicated, block: B:360:0x0771  */
    /* JADX WARN: Code duplicated, block: B:361:0x0776  */
    /* JADX WARN: Code duplicated, block: B:365:0x077e  */
    /* JADX WARN: Code duplicated, block: B:367:0x0782  */
    /* JADX WARN: Code duplicated, block: B:371:0x07b3  */
    /* JADX WARN: Code duplicated, block: B:373:0x07bd  */
    /* JADX WARN: Code duplicated, block: B:375:0x07ca  */
    /* JADX WARN: Code duplicated, block: B:377:0x07d4  */
    /* JADX WARN: Code duplicated, block: B:379:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:380:? A[RETURN, SYNTHETIC] */
    @Deprecated
    protected void subFormat(StringBuffer stringBuffer, char c, int i, int i2, int i3, DisplayContext displayContext, FieldPosition fieldPosition, char c2, Calendar calendar) {
        int relatedYear;
        int i4;
        boolean z;
        int i5;
        DisplayContext displayContext2;
        int i6;
        int i7;
        SimpleDateFormat simpleDateFormat;
        int i8;
        int i9;
        String str;
        DateFormatSymbols.CapitalizationContextUsage capitalizationContextUsage;
        String str2;
        String str3;
        DayPeriodRules.DayPeriod dayPeriodForHour;
        int indexFromChar;
        int i10;
        boolean[] zArr;
        boolean z2;
        SimpleDateFormat simpleDateFormat2 = this;
        StringBuffer stringBuffer2 = stringBuffer;
        int length = stringBuffer2.length();
        TimeZone timeZone = calendar.getTimeZone();
        long timeInMillis = calendar.getTimeInMillis();
        int indexFromChar2 = getIndexFromChar(c);
        if (indexFromChar2 == -1) {
            if (c == 'l') {
                return;
            }
            throw new IllegalArgumentException("Illegal pattern character '" + c + "' in \"" + simpleDateFormat2.pattern + '\"');
        }
        int i11 = PATTERN_INDEX_TO_CALENDAR_FIELD[indexFromChar2];
        if (i11 >= 0) {
            relatedYear = indexFromChar2 != 34 ? calendar.get(i11) : calendar.getRelatedYear();
        } else {
            relatedYear = 0;
        }
        NumberFormat numberFormat = simpleDateFormat2.getNumberFormat(c);
        DateFormatSymbols.CapitalizationContextUsage capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.OTHER;
        String str4 = null;
        switch (indexFromChar2) {
            case 0:
                fieldPosition = fieldPosition;
                int i12 = relatedYear;
                i4 = 3;
                z = true;
                z = true;
                i5 = i2;
                displayContext2 = displayContext;
                if (calendar.getType().equals(LocalePreferences.CalendarType.CHINESE) || calendar.getType().equals(LocalePreferences.CalendarType.DANGI)) {
                    simpleDateFormat2 = this;
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, i12, 1, 9);
                    stringBuffer2 = stringBuffer;
                } else {
                    if (i == 5) {
                        safeAppend(simpleDateFormat2.formatData.narrowEras, i12, stringBuffer2);
                        capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.ERA_NARROW;
                    } else if (i == 4) {
                        safeAppend(simpleDateFormat2.formatData.eraNames, i12, stringBuffer2);
                        capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.ERA_WIDE;
                    } else {
                        safeAppend(simpleDateFormat2.formatData.eras, i12, stringBuffer2);
                        capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.ERA_ABBREV;
                    }
                    simpleDateFormat2 = simpleDateFormat2;
                }
                if (i3 == 0 && displayContext2 != null && stringBuffer2.length() > length && UCharacter.isLowerCase(stringBuffer2.codePointAt(length))) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if ((i10 != 2 || i10 == i4) && simpleDateFormat2.formatData.capitalization != null) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            z = false;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 1:
            case 18:
                i6 = i;
                displayContext2 = displayContext;
                i4 = 3;
                z = true;
                i5 = i2;
                str3 = simpleDateFormat2.override;
                if (str3 != null && ((str3.compareTo("hebr") == 0 || simpleDateFormat2.override.indexOf("y=hebr") >= 0) && relatedYear > 5000 && relatedYear < HEBREW_CAL_CUR_MILLENIUM_END_YEAR)) {
                    relatedYear -= 5000;
                }
                if (i6 == 2) {
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, relatedYear, 2, 2);
                    simpleDateFormat2 = this;
                    stringBuffer2 = stringBuffer;
                } else {
                    simpleDateFormat2 = this;
                    stringBuffer2 = stringBuffer;
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, relatedYear, i6, Integer.MAX_VALUE);
                }
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 2:
            case 26:
                fieldPosition = fieldPosition;
                int i13 = relatedYear;
                z = true;
                i5 = i2;
                displayContext2 = displayContext;
                if (calendar.getType().equals(LocalePreferences.CalendarType.HEBREW)) {
                    boolean zIsLeapYear = HebrewCalendar.isLeapYear(calendar.get(1));
                    if (zIsLeapYear && i13 == 6 && i >= 3) {
                        i13 = 13;
                    }
                    if (!zIsLeapYear && i13 >= 6 && i < 3) {
                        i13--;
                    }
                }
                int i14 = (simpleDateFormat2.formatData.leapMonthPatterns == null || simpleDateFormat2.formatData.leapMonthPatterns.length < 7) ? 0 : calendar.get(22);
                if (i == 5) {
                    if (indexFromChar2 == 2) {
                        safeAppendWithMonthPattern(simpleDateFormat2.formatData.narrowMonths, i13, stringBuffer2, i14 != 0 ? simpleDateFormat2.formatData.leapMonthPatterns[2] : null);
                    } else {
                        safeAppendWithMonthPattern(simpleDateFormat2.formatData.standaloneNarrowMonths, i13, stringBuffer2, i14 != 0 ? simpleDateFormat2.formatData.leapMonthPatterns[5] : null);
                    }
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.MONTH_NARROW;
                } else {
                    if (i != 4) {
                        if (i != 3) {
                            StringBuffer stringBuffer3 = new StringBuffer();
                            i4 = 3;
                            simpleDateFormat2 = this;
                            simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer3, i13 + 1, i, Integer.MAX_VALUE);
                            safeAppendWithMonthPattern(new String[]{stringBuffer3.toString()}, 0, stringBuffer2, i14 != 0 ? simpleDateFormat2.formatData.leapMonthPatterns[6] : null);
                        } else if (indexFromChar2 == 2) {
                            safeAppendWithMonthPattern(simpleDateFormat2.formatData.shortMonths, i13, stringBuffer2, i14 != 0 ? simpleDateFormat2.formatData.leapMonthPatterns[1] : null);
                            capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.MONTH_FORMAT;
                        } else {
                            safeAppendWithMonthPattern(simpleDateFormat2.formatData.standaloneShortMonths, i13, stringBuffer2, i14 != 0 ? simpleDateFormat2.formatData.leapMonthPatterns[4] : null);
                            capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.MONTH_STANDALONE;
                        }
                        stringBuffer2 = stringBuffer2;
                        if (i3 == 0) {
                            i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                            if (i10 != z) {
                                if (i10 != 2) {
                                    zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                                    if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                        z2 = zArr[0];
                                    } else {
                                        z2 = zArr[z ? 1 : 0];
                                    }
                                    z = z2;
                                } else {
                                    zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                                    if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                        z2 = zArr[0];
                                    } else {
                                        z2 = zArr[z ? 1 : 0];
                                    }
                                    z = z2;
                                }
                            }
                            if (z) {
                                if (simpleDateFormat2.capitalizationBrkIter == null) {
                                    simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                                }
                                stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                            }
                        }
                        indexFromChar = getIndexFromChar(c2);
                        if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                            if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                                fieldPosition.setBeginIndex(i5);
                                fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                                return;
                            } else {
                                if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                                    fieldPosition.setBeginIndex(i5);
                                    fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                                    return;
                                }
                                return;
                            }
                        }
                        return;
                    }
                    if (indexFromChar2 == 2) {
                        safeAppendWithMonthPattern(simpleDateFormat2.formatData.months, i13, stringBuffer2, i14 != 0 ? simpleDateFormat2.formatData.leapMonthPatterns[0] : null);
                        capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.MONTH_FORMAT;
                    } else {
                        safeAppendWithMonthPattern(simpleDateFormat2.formatData.standaloneMonths, i13, stringBuffer2, i14 != 0 ? simpleDateFormat2.formatData.leapMonthPatterns[3] : null);
                        capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.MONTH_STANDALONE;
                    }
                }
                simpleDateFormat2 = simpleDateFormat2;
                i4 = 3;
                stringBuffer2 = stringBuffer2;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 3:
            case 5:
            case 6:
            case 7:
            case 10:
            case 11:
            case 12:
            case 13:
            case 16:
            case 20:
            case 21:
            case 22:
            case 34:
            default:
                displayContext2 = displayContext;
                fieldPosition = fieldPosition;
                i4 = 3;
                z = true;
                i5 = i2;
                simpleDateFormat2 = this;
                stringBuffer2 = stringBuffer;
                simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, relatedYear, i, Integer.MAX_VALUE);
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 4:
                int i15 = relatedYear;
                i7 = 3;
                z = true;
                z = true;
                i5 = i2;
                displayContext2 = displayContext;
                if (i15 == 0) {
                    simpleDateFormat2 = this;
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, calendar.getMaximum(11) + 1, i, Integer.MAX_VALUE);
                    stringBuffer2 = stringBuffer;
                } else {
                    simpleDateFormat2 = this;
                    stringBuffer2 = stringBuffer;
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, i15, i, Integer.MAX_VALUE);
                }
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 8:
                displayContext2 = displayContext;
                simpleDateFormat = simpleDateFormat2;
                int i16 = relatedYear;
                i7 = 3;
                z = true;
                z = true;
                i5 = i2;
                simpleDateFormat.numberFormat.setMinimumIntegerDigits(Math.min(3, i));
                simpleDateFormat.numberFormat.setMaximumIntegerDigits(Integer.MAX_VALUE);
                if (i == 1) {
                    i8 = i16 / 100;
                } else {
                    i8 = i == 2 ? i16 / 10 : i16;
                }
                FieldPosition fieldPosition2 = new FieldPosition(-1);
                simpleDateFormat.numberFormat.format(i8, stringBuffer2, fieldPosition2);
                if (i > 3) {
                    simpleDateFormat.numberFormat.setMinimumIntegerDigits(i - 3);
                    simpleDateFormat.numberFormat.format(0L, stringBuffer2, fieldPosition2);
                }
                simpleDateFormat2 = simpleDateFormat;
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 9:
                i9 = i;
                displayContext2 = displayContext;
                simpleDateFormat = simpleDateFormat2;
                i7 = 3;
                z = true;
                i5 = i2;
                if (i9 == 5) {
                    safeAppend(simpleDateFormat.formatData.narrowWeekdays, relatedYear, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_NARROW;
                } else if (i9 == 4) {
                    safeAppend(simpleDateFormat.formatData.weekdays, relatedYear, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_FORMAT;
                } else if (i9 != 6 && simpleDateFormat.formatData.shorterWeekdays != null) {
                    safeAppend(simpleDateFormat.formatData.shorterWeekdays, relatedYear, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_FORMAT;
                } else {
                    safeAppend(simpleDateFormat.formatData.shortWeekdays, relatedYear, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_FORMAT;
                }
                simpleDateFormat2 = simpleDateFormat;
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 14:
                displayContext2 = displayContext;
                simpleDateFormat = simpleDateFormat2;
                int i17 = relatedYear;
                i7 = 3;
                z = true;
                z = true;
                i5 = i2;
                if (i < 5 || simpleDateFormat.formatData.ampmsNarrow == null) {
                    safeAppend(simpleDateFormat.formatData.ampms, i17, stringBuffer2);
                } else {
                    safeAppend(simpleDateFormat.formatData.ampmsNarrow, i17, stringBuffer2);
                }
                simpleDateFormat2 = simpleDateFormat;
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 15:
                int i18 = relatedYear;
                i7 = 3;
                z = true;
                z = true;
                i5 = i2;
                displayContext2 = displayContext;
                if (i18 == 0) {
                    simpleDateFormat2 = this;
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, calendar.getLeastMaximum(10) + 1, i, Integer.MAX_VALUE);
                    stringBuffer2 = stringBuffer;
                } else {
                    simpleDateFormat2 = this;
                    stringBuffer2 = stringBuffer;
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, i18, i, Integer.MAX_VALUE);
                }
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 17:
                displayContext2 = displayContext;
                i7 = 3;
                z = true;
                i5 = i2;
                if (i < 4) {
                    str = tzFormat().format(TimeZoneFormat.Style.SPECIFIC_SHORT, timeZone, timeInMillis);
                    capitalizationContextUsage = DateFormatSymbols.CapitalizationContextUsage.METAZONE_SHORT;
                } else {
                    str = tzFormat().format(TimeZoneFormat.Style.SPECIFIC_LONG, timeZone, timeInMillis);
                    capitalizationContextUsage = DateFormatSymbols.CapitalizationContextUsage.METAZONE_LONG;
                }
                capitalizationContextUsage2 = capitalizationContextUsage;
                stringBuffer2.append(str);
                simpleDateFormat2 = this;
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 19:
                int i19 = relatedYear;
                i7 = 3;
                z = true;
                z = true;
                i5 = i2;
                displayContext2 = displayContext;
                if (i < 3) {
                    simpleDateFormat2 = this;
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, i19, i, Integer.MAX_VALUE);
                    i4 = i7;
                    if (i3 == 0) {
                        i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                        if (i10 != z) {
                            if (i10 != 2) {
                                zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                                if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                    z2 = zArr[0];
                                } else {
                                    z2 = zArr[z ? 1 : 0];
                                }
                                z = z2;
                            } else {
                                zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                                if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                    z2 = zArr[0];
                                } else {
                                    z2 = zArr[z ? 1 : 0];
                                }
                                z = z2;
                            }
                        }
                        if (z) {
                            if (simpleDateFormat2.capitalizationBrkIter == null) {
                                simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                            }
                            stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                        }
                    }
                    indexFromChar = getIndexFromChar(c2);
                    if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                        if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        } else {
                            if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                                fieldPosition.setBeginIndex(i5);
                                fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                                return;
                            }
                            return;
                        }
                    }
                    return;
                }
                relatedYear = calendar.get(7);
                simpleDateFormat = this;
                i9 = i;
                if (i9 == 5) {
                    safeAppend(simpleDateFormat.formatData.narrowWeekdays, relatedYear, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_NARROW;
                } else if (i9 == 4) {
                    safeAppend(simpleDateFormat.formatData.weekdays, relatedYear, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_FORMAT;
                } else if (i9 != 6) {
                    safeAppend(simpleDateFormat.formatData.shortWeekdays, relatedYear, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_FORMAT;
                } else {
                    safeAppend(simpleDateFormat.formatData.shortWeekdays, relatedYear, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_FORMAT;
                }
                simpleDateFormat2 = simpleDateFormat;
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 23:
                displayContext2 = displayContext;
                simpleDateFormat = simpleDateFormat2;
                i7 = 3;
                z = true;
                i5 = i2;
                if (i < 4) {
                    str2 = simpleDateFormat.tzFormat().format(TimeZoneFormat.Style.ISO_BASIC_LOCAL_FULL, timeZone, timeInMillis);
                } else if (i == 5) {
                    str2 = simpleDateFormat.tzFormat().format(TimeZoneFormat.Style.ISO_EXTENDED_FULL, timeZone, timeInMillis);
                } else {
                    str2 = simpleDateFormat.tzFormat().format(TimeZoneFormat.Style.LOCALIZED_GMT, timeZone, timeInMillis);
                }
                stringBuffer2.append(str2);
                simpleDateFormat2 = simpleDateFormat;
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 24:
                displayContext2 = displayContext;
                simpleDateFormat = simpleDateFormat2;
                i7 = 3;
                z = true;
                i5 = i2;
                if (i == 1) {
                    str4 = simpleDateFormat.tzFormat().format(TimeZoneFormat.Style.GENERIC_SHORT, timeZone, timeInMillis);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.METAZONE_SHORT;
                } else if (i == 4) {
                    str4 = simpleDateFormat.tzFormat().format(TimeZoneFormat.Style.GENERIC_LONG, timeZone, timeInMillis);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.METAZONE_LONG;
                }
                stringBuffer2.append(str4);
                simpleDateFormat2 = simpleDateFormat;
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 25:
                i7 = 3;
                z = true;
                z = true;
                z = true;
                z = true;
                z = true;
                i5 = i2;
                displayContext2 = displayContext;
                if (i < 3) {
                    simpleDateFormat2 = this;
                    stringBuffer2 = stringBuffer;
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, relatedYear, 1, Integer.MAX_VALUE);
                    i4 = i7;
                    if (i3 == 0) {
                        i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                        if (i10 != z) {
                            if (i10 != 2) {
                                zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                                if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                    z2 = zArr[0];
                                } else {
                                    z2 = zArr[z ? 1 : 0];
                                }
                                z = z2;
                            } else {
                                zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                                if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                    z2 = zArr[0];
                                } else {
                                    z2 = zArr[z ? 1 : 0];
                                }
                                z = z2;
                            }
                        }
                        if (z) {
                            if (simpleDateFormat2.capitalizationBrkIter == null) {
                                simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                            }
                            stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                        }
                    }
                    indexFromChar = getIndexFromChar(c2);
                    if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                        if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        } else {
                            if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                                fieldPosition.setBeginIndex(i5);
                                fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                                return;
                            }
                            return;
                        }
                    }
                    return;
                }
                simpleDateFormat = this;
                stringBuffer2 = stringBuffer;
                int i20 = calendar.get(7);
                if (i == 5) {
                    safeAppend(simpleDateFormat.formatData.standaloneNarrowWeekdays, i20, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_NARROW;
                } else if (i == 4) {
                    safeAppend(simpleDateFormat.formatData.standaloneWeekdays, i20, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_STANDALONE;
                } else if (i == 6 && simpleDateFormat.formatData.standaloneShorterWeekdays != null) {
                    safeAppend(simpleDateFormat.formatData.standaloneShorterWeekdays, i20, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_STANDALONE;
                } else {
                    safeAppend(simpleDateFormat.formatData.standaloneShortWeekdays, i20, stringBuffer2);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.DAY_STANDALONE;
                }
                simpleDateFormat2 = simpleDateFormat;
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 27:
                displayContext2 = displayContext;
                i7 = 3;
                z = true;
                z = true;
                z = true;
                z = true;
                i5 = i2;
                if (i >= 5) {
                    safeAppend(simpleDateFormat2.formatData.narrowQuarters, relatedYear / 3, stringBuffer2);
                } else if (i == 4) {
                    safeAppend(simpleDateFormat2.formatData.quarters, relatedYear / 3, stringBuffer2);
                } else if (i == 3) {
                    safeAppend(simpleDateFormat2.formatData.shortQuarters, relatedYear / 3, stringBuffer2);
                } else {
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, (relatedYear / 3) + 1, i, Integer.MAX_VALUE);
                    simpleDateFormat2 = this;
                    stringBuffer2 = stringBuffer;
                }
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 28:
                displayContext2 = displayContext;
                i7 = 3;
                z = true;
                z = true;
                z = true;
                z = true;
                i5 = i2;
                if (i >= 5) {
                    safeAppend(simpleDateFormat2.formatData.standaloneNarrowQuarters, relatedYear / 3, stringBuffer2);
                } else if (i == 4) {
                    safeAppend(simpleDateFormat2.formatData.standaloneQuarters, relatedYear / 3, stringBuffer2);
                } else if (i == 3) {
                    safeAppend(simpleDateFormat2.formatData.standaloneShortQuarters, relatedYear / 3, stringBuffer2);
                } else {
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, (relatedYear / 3) + 1, i, Integer.MAX_VALUE);
                }
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 29:
                displayContext2 = displayContext;
                i7 = 3;
                z = true;
                i5 = i2;
                if (i == 1) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ZONE_ID_SHORT, timeZone, timeInMillis);
                } else if (i == 2) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ZONE_ID, timeZone, timeInMillis);
                } else if (i == 3) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.EXEMPLAR_LOCATION, timeZone, timeInMillis);
                } else if (i == 4) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.GENERIC_LOCATION, timeZone, timeInMillis);
                    capitalizationContextUsage2 = DateFormatSymbols.CapitalizationContextUsage.ZONE_LONG;
                }
                stringBuffer2.append(str4);
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 30:
                displayContext2 = displayContext;
                i7 = 3;
                z = true;
                z = true;
                i5 = i2;
                if (simpleDateFormat2.formatData.shortYearNames != null && relatedYear <= simpleDateFormat2.formatData.shortYearNames.length) {
                    safeAppend(simpleDateFormat2.formatData.shortYearNames, relatedYear - 1, stringBuffer2);
                    i4 = i7;
                    if (i3 == 0) {
                        i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                        if (i10 != z) {
                            if (i10 != 2) {
                                zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                                if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                    z2 = zArr[0];
                                } else {
                                    z2 = zArr[z ? 1 : 0];
                                }
                                z = z2;
                            } else {
                                zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                                if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                    z2 = zArr[0];
                                } else {
                                    z2 = zArr[z ? 1 : 0];
                                }
                                z = z2;
                            }
                        }
                        if (z) {
                            if (simpleDateFormat2.capitalizationBrkIter == null) {
                                simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                            }
                            stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                        }
                    }
                    indexFromChar = getIndexFromChar(c2);
                    if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                        if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        } else {
                            if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                                fieldPosition.setBeginIndex(i5);
                                fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                                return;
                            }
                            return;
                        }
                    }
                    return;
                }
                i6 = i;
                i4 = 3;
                str3 = simpleDateFormat2.override;
                if (str3 != null) {
                    relatedYear -= 5000;
                }
                if (i6 == 2) {
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, relatedYear, 2, 2);
                    simpleDateFormat2 = this;
                    stringBuffer2 = stringBuffer;
                } else {
                    simpleDateFormat2 = this;
                    stringBuffer2 = stringBuffer;
                    simpleDateFormat2.zeroPaddingNumber(numberFormat, stringBuffer2, relatedYear, i6, Integer.MAX_VALUE);
                }
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 31:
                displayContext2 = displayContext;
                i7 = 3;
                z = true;
                i5 = i2;
                if (i == 1) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.LOCALIZED_GMT_SHORT, timeZone, timeInMillis);
                } else if (i == 4) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.LOCALIZED_GMT, timeZone, timeInMillis);
                }
                stringBuffer2.append(str4);
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 32:
                displayContext2 = displayContext;
                i7 = 3;
                z = true;
                i5 = i2;
                if (i == 1) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_BASIC_SHORT, timeZone, timeInMillis);
                } else if (i == 2) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_BASIC_FIXED, timeZone, timeInMillis);
                } else if (i == 3) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_EXTENDED_FIXED, timeZone, timeInMillis);
                } else if (i == 4) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_BASIC_FULL, timeZone, timeInMillis);
                } else if (i == 5) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_EXTENDED_FULL, timeZone, timeInMillis);
                }
                stringBuffer2.append(str4);
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 33:
                displayContext2 = displayContext;
                i7 = 3;
                z = true;
                i5 = i2;
                if (i == 1) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_BASIC_LOCAL_SHORT, timeZone, timeInMillis);
                } else if (i == 2) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_BASIC_LOCAL_FIXED, timeZone, timeInMillis);
                } else if (i == 3) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_EXTENDED_LOCAL_FIXED, timeZone, timeInMillis);
                } else if (i == 4) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_BASIC_LOCAL_FULL, timeZone, timeInMillis);
                } else if (i == 5) {
                    str4 = simpleDateFormat2.tzFormat().format(TimeZoneFormat.Style.ISO_EXTENDED_LOCAL_FULL, timeZone, timeInMillis);
                }
                stringBuffer2.append(str4);
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 35:
                if (calendar.get(11) == 12 && ((!simpleDateFormat2.hasMinute || calendar.get(12) == 0) && (!simpleDateFormat2.hasSecond || calendar.get(13) == 0))) {
                    int i21 = calendar.get(9);
                    if (i <= 3) {
                        str4 = simpleDateFormat2.formatData.abbreviatedDayPeriods[i21];
                    } else if (i == 4 || i > 5) {
                        str4 = simpleDateFormat2.formatData.wideDayPeriods[i21];
                    } else {
                        str4 = simpleDateFormat2.formatData.narrowDayPeriods[i21];
                    }
                }
                String str5 = str4;
                if (str5 == null) {
                    i7 = 3;
                    z = true;
                    simpleDateFormat2.subFormat(stringBuffer, 'a', i, i2, i3, displayContext, fieldPosition, 'b', calendar);
                    i5 = i2;
                    displayContext2 = displayContext;
                    stringBuffer2 = stringBuffer;
                } else {
                    stringBuffer2 = stringBuffer;
                    displayContext2 = displayContext;
                    i7 = 3;
                    z = true;
                    i5 = i2;
                    stringBuffer2.append(str5);
                }
                i4 = i7;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 36:
                DayPeriodRules dayPeriodRules = DayPeriodRules.getInstance(simpleDateFormat2.getLocale());
                if (dayPeriodRules == null) {
                    simpleDateFormat2.subFormat(stringBuffer, 'a', i, i2, i3, displayContext, fieldPosition, 'B', calendar);
                    return;
                }
                int i22 = calendar.get(11);
                int i23 = simpleDateFormat2.hasMinute ? calendar.get(12) : 0;
                int i24 = simpleDateFormat2.hasSecond ? calendar.get(13) : 0;
                if (i22 == 0 && i23 == 0 && i24 == 0 && dayPeriodRules.hasMidnight()) {
                    dayPeriodForHour = DayPeriodRules.DayPeriod.MIDNIGHT;
                } else if (i22 == 12 && i23 == 0 && i24 == 0 && dayPeriodRules.hasNoon()) {
                    dayPeriodForHour = DayPeriodRules.DayPeriod.NOON;
                } else {
                    dayPeriodForHour = dayPeriodRules.getDayPeriodForHour(i22);
                }
                if (dayPeriodForHour != DayPeriodRules.DayPeriod.AM && dayPeriodForHour != DayPeriodRules.DayPeriod.PM && dayPeriodForHour != DayPeriodRules.DayPeriod.MIDNIGHT) {
                    int iOrdinal = dayPeriodForHour.ordinal();
                    if (i <= 3) {
                        str4 = simpleDateFormat2.formatData.abbreviatedDayPeriods[iOrdinal];
                    } else if (i == 4 || i > 5) {
                        str4 = simpleDateFormat2.formatData.wideDayPeriods[iOrdinal];
                    } else {
                        str4 = simpleDateFormat2.formatData.narrowDayPeriods[iOrdinal];
                    }
                }
                if (str4 == null && (dayPeriodForHour == DayPeriodRules.DayPeriod.MIDNIGHT || dayPeriodForHour == DayPeriodRules.DayPeriod.NOON)) {
                    dayPeriodForHour = dayPeriodRules.getDayPeriodForHour(i22);
                    int iOrdinal2 = dayPeriodForHour.ordinal();
                    if (i <= 3) {
                        str4 = simpleDateFormat2.formatData.abbreviatedDayPeriods[iOrdinal2];
                    } else if (i == 4 || i > 5) {
                        str4 = simpleDateFormat2.formatData.wideDayPeriods[iOrdinal2];
                    } else {
                        str4 = simpleDateFormat2.formatData.narrowDayPeriods[iOrdinal2];
                    }
                }
                String str6 = str4;
                if (dayPeriodForHour == DayPeriodRules.DayPeriod.AM || dayPeriodForHour == DayPeriodRules.DayPeriod.PM || str6 == null) {
                    simpleDateFormat2.subFormat(stringBuffer, 'a', i, i2, i3, displayContext, fieldPosition, 'B', calendar);
                    return;
                }
                stringBuffer2.append(str6);
                displayContext2 = displayContext;
                fieldPosition = fieldPosition;
                i4 = 3;
                z = true;
                i5 = i2;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 37:
                stringBuffer2.append(simpleDateFormat2.formatData.getTimeSeparatorString());
                displayContext2 = displayContext;
                fieldPosition = fieldPosition;
                i4 = 3;
                z = true;
                i5 = i2;
                if (i3 == 0) {
                    i10 = AnonymousClass1.$SwitchMap$com$ibm$icu$text$DisplayContext[displayContext2.ordinal()];
                    if (i10 != z) {
                        if (i10 != 2) {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        } else {
                            zArr = simpleDateFormat2.formatData.capitalization.get(capitalizationContextUsage2);
                            if (displayContext2 == DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU) {
                                z2 = zArr[0];
                            } else {
                                z2 = zArr[z ? 1 : 0];
                            }
                            z = z2;
                        }
                    }
                    if (z) {
                        if (simpleDateFormat2.capitalizationBrkIter == null) {
                            simpleDateFormat2.capitalizationBrkIter = BreakIterator.getSentenceInstance(simpleDateFormat2.locale);
                        }
                        stringBuffer2.replace(length, stringBuffer2.length(), UCharacter.toTitleCase(simpleDateFormat2.locale, stringBuffer2.substring(length), (BreakIterator) simpleDateFormat2.capitalizationBrkIter.clone(), 768));
                    }
                }
                indexFromChar = getIndexFromChar(c2);
                if (fieldPosition.getBeginIndex() == fieldPosition.getEndIndex()) {
                    if (fieldPosition.getField() == PATTERN_INDEX_TO_DATE_FORMAT_FIELD[indexFromChar]) {
                        fieldPosition.setBeginIndex(i5);
                        fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                        return;
                    } else {
                        if (fieldPosition.getFieldAttribute() == PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE[indexFromChar]) {
                            fieldPosition.setBeginIndex(i5);
                            fieldPosition.setEndIndex((stringBuffer2.length() + i5) - length);
                            return;
                        }
                        return;
                    }
                }
                return;
        }
    }

    /* JADX INFO: renamed from: com.ibm.icu.text.SimpleDateFormat$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$ibm$icu$text$DisplayContext;

        static {
            int[] iArr = new int[DisplayContext.values().length];
            $SwitchMap$com$ibm$icu$text$DisplayContext = iArr;
            try {
                iArr[DisplayContext.CAPITALIZATION_FOR_BEGINNING_OF_SENTENCE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$ibm$icu$text$DisplayContext[DisplayContext.CAPITALIZATION_FOR_UI_LIST_OR_MENU.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$ibm$icu$text$DisplayContext[DisplayContext.CAPITALIZATION_FOR_STANDALONE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private static void safeAppend(String[] strArr, int i, StringBuffer stringBuffer) {
        if (strArr == null || i < 0 || i >= strArr.length) {
            return;
        }
        stringBuffer.append(strArr[i]);
    }

    private static void safeAppendWithMonthPattern(String[] strArr, int i, StringBuffer stringBuffer, String str) {
        if (strArr == null || i < 0 || i >= strArr.length) {
            return;
        }
        if (str == null) {
            stringBuffer.append(strArr[i]);
        } else {
            stringBuffer.append(SimpleFormatterImpl.formatRawPattern(str, 1, 1, strArr[i]));
        }
    }

    private static class PatternItem {
        final boolean isNumeric;
        final int length;
        final char type;

        PatternItem(char c, int i) {
            this.type = c;
            this.length = i;
            this.isNumeric = SimpleDateFormat.isNumeric(c, i);
        }
    }

    private Object[] getPatternItems() {
        Object[] objArr = this.patternItems;
        if (objArr != null) {
            return objArr;
        }
        Object[] objArr2 = PARSED_PATTERN_CACHE.get(this.pattern);
        this.patternItems = objArr2;
        if (objArr2 != null) {
            return objArr2;
        }
        StringBuilder sb = new StringBuilder();
        ArrayList arrayList = new ArrayList();
        int i = 1;
        char c = 0;
        boolean z = false;
        boolean z2 = false;
        for (int i2 = 0; i2 < this.pattern.length(); i2++) {
            char cCharAt = this.pattern.charAt(i2);
            if (cCharAt == '\'') {
                if (z2) {
                    sb.append(PatternTokenizer.SINGLE_QUOTE);
                    z2 = false;
                } else if (c != 0) {
                    arrayList.add(new PatternItem(c, i));
                    z2 = true;
                    c = 0;
                } else {
                    z2 = true;
                }
                z = !z;
            } else {
                if (z) {
                    sb.append(cCharAt);
                } else if (!isSyntaxChar(cCharAt)) {
                    if (c != 0) {
                        arrayList.add(new PatternItem(c, i));
                        c = 0;
                    }
                    sb.append(cCharAt);
                } else if (cCharAt == c) {
                    i++;
                } else {
                    if (c == 0) {
                        if (sb.length() > 0) {
                            arrayList.add(sb.toString());
                            sb.setLength(0);
                        }
                    } else {
                        arrayList.add(new PatternItem(c, i));
                    }
                    i = 1;
                    z2 = false;
                    c = cCharAt;
                }
                z2 = false;
            }
        }
        if (c == 0) {
            if (sb.length() > 0) {
                arrayList.add(sb.toString());
                sb.setLength(0);
            }
        } else {
            arrayList.add(new PatternItem(c, i));
        }
        Object[] array = arrayList.toArray(new Object[arrayList.size()]);
        this.patternItems = array;
        PARSED_PATTERN_CACHE.put(this.pattern, array);
        return this.patternItems;
    }

    @Deprecated
    protected void zeroPaddingNumber(NumberFormat numberFormat, StringBuffer stringBuffer, int i, int i2, int i3) {
        if (this.useLocalZeroPaddingNumberFormat && i >= 0) {
            fastZeroPaddingNumber(stringBuffer, i, i2, i3);
            return;
        }
        numberFormat.setMinimumIntegerDigits(i2);
        numberFormat.setMaximumIntegerDigits(i3);
        numberFormat.format(i, stringBuffer, new FieldPosition(-1));
    }

    @Override // com.ibm.icu.text.DateFormat
    public void setNumberFormat(NumberFormat numberFormat) {
        super.setNumberFormat(numberFormat);
        initLocalZeroPaddingNumberFormat();
        initializeTimeZoneFormat(true);
        if (this.numberFormatters != null) {
            this.numberFormatters = null;
        }
        if (this.overrideMap != null) {
            this.overrideMap = null;
        }
    }

    private void initLocalZeroPaddingNumberFormat() {
        if (this.numberFormat instanceof DecimalFormat) {
            String[] digitStringsLocal = ((DecimalFormat) this.numberFormat).getDecimalFormatSymbols().getDigitStringsLocal();
            this.useLocalZeroPaddingNumberFormat = true;
            this.decDigits = new char[10];
            for (int i = 0; i < 10; i++) {
                if (digitStringsLocal[i].length() > 1) {
                    this.useLocalZeroPaddingNumberFormat = false;
                    break;
                }
                this.decDigits[i] = digitStringsLocal[i].charAt(0);
            }
        } else if (this.numberFormat instanceof DateNumberFormat) {
            this.decDigits = ((DateNumberFormat) this.numberFormat).getDigits();
            this.useLocalZeroPaddingNumberFormat = true;
        } else {
            this.useLocalZeroPaddingNumberFormat = false;
        }
        if (this.useLocalZeroPaddingNumberFormat) {
            this.decimalBuf = new char[10];
        }
    }

    private void fastZeroPaddingNumber(StringBuffer stringBuffer, int i, int i2, int i3) {
        char[] cArr = this.decimalBuf;
        if (cArr.length < i3) {
            i3 = cArr.length;
        }
        int i4 = i3 - 1;
        while (true) {
            this.decimalBuf[i4] = this.decDigits[i % 10];
            i /= 10;
            if (i4 == 0 || i == 0) {
                break;
            } else {
                i4--;
            }
        }
        int i5 = i2 - (i3 - i4);
        while (i5 > 0 && i4 > 0) {
            i4--;
            this.decimalBuf[i4] = this.decDigits[0];
            i5--;
        }
        while (i5 > 0) {
            stringBuffer.append(this.decDigits[0]);
            i5--;
        }
        stringBuffer.append(this.decimalBuf, i4, i3 - i4);
    }

    protected String zeroPaddingNumber(long j, int i, int i2) {
        this.numberFormat.setMinimumIntegerDigits(i);
        this.numberFormat.setMaximumIntegerDigits(i2);
        return this.numberFormat.format(j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean isNumeric(char c, int i) {
        if (NUMERIC_FORMAT_CHARS.indexOf(c) < 0) {
            return i <= 2 && NUMERIC_FORMAT_CHARS2.indexOf(c) >= 0;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:204:0x03a2  */
    /* JADX WARN: Code duplicated, block: B:33:0x00af  */
    @Override // com.ibm.icu.text.DateFormat
    public void parse(String str, Calendar calendar, ParsePosition parsePosition) {
        Calendar calendar2;
        Calendar calendar3;
        TimeZone timeZone;
        char c;
        int dSTSavings;
        TimeZoneTransition previousTransition;
        TimeZoneTransition nextTransition;
        int i;
        Object[] objArr;
        int i2;
        Calendar calendar4;
        int i3;
        Output<DayPeriodRules.DayPeriod> output;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        int i9;
        if (calendar == this.calendar || calendar.getType().equals(this.calendar.getType())) {
            calendar2 = calendar;
            calendar3 = null;
            timeZone = null;
        } else {
            this.calendar.setTimeInMillis(calendar.getTimeInMillis());
            TimeZone timeZone2 = this.calendar.getTimeZone();
            this.calendar.setTimeZone(calendar.getTimeZone());
            timeZone = timeZone2;
            calendar3 = calendar;
            calendar2 = this.calendar;
        }
        int index = parsePosition.getIndex();
        if (index < 0) {
            parsePosition.setErrorIndex(0);
            return;
        }
        Output<DayPeriodRules.DayPeriod> output2 = new Output<>(null);
        Output<TimeZoneFormat.TimeType> output3 = new Output<>(TimeZoneFormat.TimeType.UNKNOWN);
        boolean[] zArr = {false};
        MessageFormat messageFormat = (this.formatData.leapMonthPatterns == null || this.formatData.leapMonthPatterns.length < 7) ? null : new MessageFormat(this.formatData.leapMonthPatterns[6], this.locale);
        Object[] patternItems = getPatternItems();
        int i10 = -1;
        int i11 = 0;
        int i12 = 0;
        int i13 = 0;
        Output<DayPeriodRules.DayPeriod> output4 = output2;
        int i14 = -1;
        int iMatchLiteral = index;
        while (i11 < patternItems.length) {
            Object obj = patternItems[i11];
            if (obj instanceof PatternItem) {
                PatternItem patternItem = (PatternItem) obj;
                if (patternItem.isNumeric && i14 == i10 && (i9 = i11 + 1) < patternItems.length) {
                    Object obj2 = patternItems[i9];
                    if ((obj2 instanceof PatternItem) && ((PatternItem) obj2).isNumeric) {
                        i12 = patternItem.length;
                        i13 = iMatchLiteral;
                        i5 = i11;
                    } else {
                        i5 = i14;
                    }
                } else {
                    i5 = i14;
                }
                if (i5 != -1) {
                    int i15 = patternItem.length;
                    if (i5 == i11) {
                        i15 = i12;
                    }
                    i6 = i11;
                    i7 = i5;
                    calendar4 = calendar3;
                    objArr = patternItems;
                    i2 = -1;
                    iMatchLiteral = subParse(str, iMatchLiteral, patternItem.type, i15, true, false, zArr, calendar2, messageFormat, output3);
                    if (iMatchLiteral < 0) {
                        i12--;
                        if (i12 == 0) {
                            parsePosition.setIndex(index);
                            parsePosition.setErrorIndex(iMatchLiteral);
                            if (timeZone != null) {
                                this.calendar.setTimeZone(timeZone);
                                return;
                            }
                            return;
                        }
                        patternItems = objArr;
                        iMatchLiteral = i13;
                        calendar3 = calendar4;
                        i10 = -1;
                        i14 = i7;
                        i11 = i14;
                    }
                } else {
                    i2 = -1;
                    i6 = i11;
                    i7 = i5;
                    calendar4 = calendar3;
                    objArr = patternItems;
                    if (patternItem.type != 'l') {
                        i3 = index;
                        output = output4;
                        int iSubParse = subParse(str, iMatchLiteral, patternItem.type, patternItem.length, false, true, zArr, calendar2, messageFormat, output3, output);
                        if (iSubParse >= 0) {
                            iMatchLiteral = iSubParse;
                        } else if (iSubParse == ISOSpecialEra) {
                            i4 = i6 + 1;
                            if (i4 < objArr.length) {
                                try {
                                    Object obj3 = objArr[i4];
                                    String str2 = (String) obj3;
                                    if (str2 == null) {
                                        str2 = (String) obj3;
                                    }
                                    int length = str2.length();
                                    int i16 = 0;
                                    while (i16 < length) {
                                        char cCharAt = str2.charAt(i16);
                                        if (!PatternProps.isWhiteSpace(cCharAt) && !UCharacter.isUWhiteSpace(cCharAt)) {
                                            break;
                                        } else {
                                            i16++;
                                        }
                                    }
                                    if (i16 != length) {
                                        i4 = i6;
                                    }
                                    i8 = -1;
                                } catch (ClassCastException unused) {
                                    parsePosition.setIndex(i3);
                                    parsePosition.setErrorIndex(iMatchLiteral);
                                    if (timeZone != null) {
                                        this.calendar.setTimeZone(timeZone);
                                        return;
                                    }
                                    return;
                                }
                            }
                        } else {
                            parsePosition.setIndex(i3);
                            parsePosition.setErrorIndex(iMatchLiteral);
                            if (timeZone != null) {
                                this.calendar.setTimeZone(timeZone);
                                return;
                            }
                            return;
                        }
                        i8 = -1;
                        i4 = i6;
                    }
                    i14 = i8;
                }
                i3 = index;
                output = output4;
                i4 = i6;
                i8 = i7;
                i14 = i8;
            } else {
                objArr = patternItems;
                i2 = i10;
                int i17 = i11;
                calendar4 = calendar3;
                i3 = index;
                output = output4;
                boolean[] zArr2 = new boolean[1];
                iMatchLiteral = matchLiteral(str, iMatchLiteral, objArr, i17, zArr2);
                if (!zArr2[0]) {
                    parsePosition.setIndex(i3);
                    parsePosition.setErrorIndex(iMatchLiteral);
                    if (timeZone != null) {
                        this.calendar.setTimeZone(timeZone);
                        return;
                    }
                    return;
                }
                i14 = i2;
                i4 = i17;
            }
            i11 = i4 + 1;
            output4 = output;
            patternItems = objArr;
            index = i3;
            calendar3 = calendar4;
            i10 = i2;
        }
        Object[] objArr2 = patternItems;
        Calendar calendar5 = calendar3;
        int i18 = index;
        Output<DayPeriodRules.DayPeriod> output5 = output4;
        if (iMatchLiteral < str.length() && str.charAt(iMatchLiteral) == '.' && getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_WHITESPACE) && objArr2.length != 0) {
            Object obj4 = objArr2[objArr2.length - 1];
            if ((obj4 instanceof PatternItem) && !((PatternItem) obj4).isNumeric) {
                iMatchLiteral++;
            }
        }
        if (output5.value != null) {
            DayPeriodRules dayPeriodRules = DayPeriodRules.getInstance(getLocale());
            if (!calendar2.isSet(10) && !calendar2.isSet(11)) {
                double midPointForDayPeriod = dayPeriodRules.getMidPointForDayPeriod(output5.value);
                int i19 = (int) midPointForDayPeriod;
                int i20 = midPointForDayPeriod - ((double) i19) > 0.0d ? 30 : 0;
                calendar2.set(11, i19);
                calendar2.set(12, i20);
            } else {
                if (calendar2.isSet(11)) {
                    i = calendar2.get(11);
                } else {
                    i = calendar2.get(10);
                    if (i == 0) {
                        i = 12;
                    }
                }
                if (i == 0 || (13 <= i && i <= 23)) {
                    calendar2.set(11, i);
                } else {
                    if (i == 12) {
                        i = 0;
                    }
                    double midPointForDayPeriod2 = (((double) i) + (((double) calendar2.get(12)) / 60.0d)) - dayPeriodRules.getMidPointForDayPeriod(output5.value);
                    if (-6.0d <= midPointForDayPeriod2 && midPointForDayPeriod2 < 6.0d) {
                        calendar2.set(9, 0);
                    } else {
                        calendar2.set(9, 1);
                    }
                }
            }
        }
        parsePosition.setIndex(iMatchLiteral);
        try {
            TimeZoneFormat.TimeType timeType = output3.value;
            if (zArr[0] || timeType != TimeZoneFormat.TimeType.UNKNOWN) {
                if (zArr[0] && ((Calendar) calendar2.clone()).getTime().before(getDefaultCenturyStart())) {
                    calendar2.set(1, getDefaultCenturyStartYear() + 100);
                }
                if (timeType != TimeZoneFormat.TimeType.UNKNOWN) {
                    Calendar calendar6 = (Calendar) calendar2.clone();
                    TimeZone timeZone3 = calendar6.getTimeZone();
                    BasicTimeZone basicTimeZone = timeZone3 instanceof BasicTimeZone ? (BasicTimeZone) timeZone3 : null;
                    calendar6.set(15, 0);
                    calendar6.set(16, 0);
                    long timeInMillis = calendar6.getTimeInMillis();
                    int[] iArr = new int[2];
                    if (basicTimeZone != null) {
                        if (timeType == TimeZoneFormat.TimeType.STANDARD) {
                            basicTimeZone.getOffsetFromLocal(timeInMillis, BasicTimeZone.LocalOption.STANDARD_FORMER, BasicTimeZone.LocalOption.STANDARD_LATTER, iArr);
                            iArr = iArr;
                        } else {
                            basicTimeZone.getOffsetFromLocal(timeInMillis, BasicTimeZone.LocalOption.DAYLIGHT_FORMER, BasicTimeZone.LocalOption.DAYLIGHT_LATTER, iArr);
                            iArr = iArr;
                        }
                        c = 1;
                    } else {
                        basicTimeZone = basicTimeZone;
                        timeInMillis = timeInMillis;
                        c = 1;
                        timeZone3.getOffset(timeInMillis, true, iArr);
                        if ((timeType != TimeZoneFormat.TimeType.STANDARD || iArr[1] == 0) && !(timeType == TimeZoneFormat.TimeType.DAYLIGHT && iArr[1] == 0)) {
                            calendar2 = calendar2;
                        } else {
                            calendar2 = calendar2;
                            timeZone3.getOffset(timeInMillis - 86400000, true, iArr);
                        }
                    }
                    int dSTSavings2 = iArr[c];
                    if (timeType == TimeZoneFormat.TimeType.STANDARD) {
                        if (iArr[c] != 0) {
                            dSTSavings = 0;
                        } else {
                            dSTSavings = dSTSavings2;
                        }
                    } else if (iArr[c] == 0) {
                        if (basicTimeZone != null) {
                            long j = timeInMillis + ((long) iArr[0]);
                            long j2 = j + MAX_DAYLIGHT_DETECTION_RANGE;
                            long time = j;
                            for (boolean z = false; time < j2 && (nextTransition = basicTimeZone.getNextTransition(time, z)) != null && (dSTSavings2 = nextTransition.getTo().getDSTSavings()) == 0; z = false) {
                                time = nextTransition.getTime();
                            }
                            if (dSTSavings2 == 0) {
                                long j3 = j - MAX_DAYLIGHT_DETECTION_RANGE;
                                long time2 = j;
                                while (time2 > j3 && (previousTransition = basicTimeZone.getPreviousTransition(time2, true)) != null && (dSTSavings2 = previousTransition.getFrom().getDSTSavings()) == 0) {
                                    time2 = previousTransition.getTime() - 1;
                                }
                                if (dSTSavings2 == 0) {
                                    dSTSavings2 = basicTimeZone.getDSTSavings();
                                }
                            }
                            dSTSavings = dSTSavings2;
                        } else {
                            dSTSavings = timeZone3.getDSTSavings();
                        }
                        if (dSTSavings == 0) {
                            dSTSavings = 3600000;
                        }
                    } else {
                        dSTSavings = dSTSavings2;
                    }
                    calendar2 = calendar2;
                    calendar2.set(15, iArr[0]);
                    calendar2.set(16, dSTSavings);
                }
            }
            if (calendar5 != null) {
                calendar5.setTimeZone(calendar2.getTimeZone());
                calendar5.setTimeInMillis(calendar2.getTimeInMillis());
            }
            if (timeZone != null) {
                this.calendar.setTimeZone(timeZone);
            }
        } catch (IllegalArgumentException unused2) {
            parsePosition.setErrorIndex(iMatchLiteral);
            parsePosition.setIndex(i18);
            if (timeZone != null) {
                this.calendar.setTimeZone(timeZone);
            }
        }
    }

    private int matchLiteral(String str, int i, Object[] objArr, int i2, boolean[] zArr) {
        String str2 = (String) objArr[i2];
        int length = str2.length();
        int length2 = str.length();
        int i3 = i;
        int i4 = 0;
        while (true) {
            if (i4 >= length || i3 >= length2) {
                break;
            }
            char cCharAt = str2.charAt(i4);
            char cCharAt2 = str.charAt(i3);
            if ((PatternProps.isWhiteSpace(cCharAt) || UCharacter.isUWhiteSpace(cCharAt)) && (PatternProps.isWhiteSpace(cCharAt2) || UCharacter.isUWhiteSpace(cCharAt2))) {
                while (true) {
                    int i5 = i4 + 1;
                    if (i5 >= length || !(PatternProps.isWhiteSpace(str2.charAt(i5)) || UCharacter.isUWhiteSpace(str2.charAt(i5)))) {
                        break;
                    }
                    i4 = i5;
                }
                while (true) {
                    int i6 = i3 + 1;
                    if (i6 >= length2 || !(PatternProps.isWhiteSpace(str.charAt(i6)) || UCharacter.isUWhiteSpace(str.charAt(i6)))) {
                        break;
                    }
                    i3 = i6;
                }
                i4++;
                i3++;
            } else if (cCharAt == cCharAt2) {
                i4++;
                i3++;
            } else if (cCharAt2 == '.' && i3 == i && i2 > 0 && getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_WHITESPACE)) {
                Object obj = objArr[i2 - 1];
                if (!(obj instanceof PatternItem) || ((PatternItem) obj).isNumeric) {
                    break;
                }
                i3++;
            } else {
                if (((cCharAt != ' ' && cCharAt != '.') || !getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_WHITESPACE)) && (i3 == i || !getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_PARTIAL_LITERAL_MATCH))) {
                    break;
                }
                i4++;
            }
        }
        boolean z = i4 == length;
        zArr[0] = z;
        if (!z && getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_WHITESPACE) && i2 > 0 && i2 < objArr.length - 1 && i < length2) {
            Object obj2 = objArr[i2 - 1];
            Object obj3 = objArr[i2 + 1];
            if ((obj2 instanceof PatternItem) && (obj3 instanceof PatternItem)) {
                char c = ((PatternItem) obj2).type;
                char c2 = ((PatternItem) obj3).type;
                UnicodeSet unicodeSet = DATE_PATTERN_TYPE;
                if (unicodeSet.contains(c) != unicodeSet.contains(c2)) {
                    int i7 = i;
                    while (i7 < length2 && PatternProps.isWhiteSpace(str.charAt(i7))) {
                        i7++;
                    }
                    zArr[0] = i7 > i;
                    return i7;
                }
            }
        }
        return i3;
    }

    @Deprecated
    private int matchAlphaMonthStrings(String str, int i, String[] strArr, String[] strArr2, Calendar calendar) {
        int iRegionMatchesWithOptionalDot;
        int iRegionMatchesWithOptionalDot2;
        int i2 = -1;
        int i3 = 0;
        for (int i4 = 0; i4 < strArr.length; i4++) {
            int length = strArr[i4].length();
            if (length > i3 && (iRegionMatchesWithOptionalDot2 = regionMatchesWithOptionalDot(str, i, strArr[i4], length)) >= 0) {
                i2 = i4;
                i3 = iRegionMatchesWithOptionalDot2;
            }
        }
        for (int i5 = 0; i5 < strArr2.length; i5++) {
            int length2 = strArr2[i5].length();
            if (length2 > i3 && (iRegionMatchesWithOptionalDot = regionMatchesWithOptionalDot(str, i, strArr2[i5], length2)) >= 0) {
                i3 = iRegionMatchesWithOptionalDot;
                i2 = i5;
            }
        }
        if (i2 < 0) {
            return ~i;
        }
        calendar.set(2, i2);
        return i + i3;
    }

    protected int matchString(String str, int i, int i2, String[] strArr, Calendar calendar) {
        return matchString(str, i, i2, strArr, null, calendar);
    }

    @Deprecated
    private int matchString(String str, int i, int i2, String[] strArr, String str2, Calendar calendar) {
        String rawPattern;
        int length;
        int iRegionMatchesWithOptionalDot;
        int iRegionMatchesWithOptionalDot2;
        int length2 = strArr.length;
        int i3 = -1;
        int i4 = 0;
        int i5 = 0;
        for (int i6 = i2 == 7 ? 1 : 0; i6 < length2; i6++) {
            int length3 = strArr[i6].length();
            if (length3 > i4 && (iRegionMatchesWithOptionalDot2 = regionMatchesWithOptionalDot(str, i, strArr[i6], length3)) >= 0) {
                i3 = i6;
                i5 = 0;
                i4 = iRegionMatchesWithOptionalDot2;
            }
            if (str2 != null && (length = (rawPattern = SimpleFormatterImpl.formatRawPattern(str2, 1, 1, strArr[i6])).length()) > i4 && (iRegionMatchesWithOptionalDot = regionMatchesWithOptionalDot(str, i, rawPattern, length)) >= 0) {
                i3 = i6;
                i5 = 1;
                i4 = iRegionMatchesWithOptionalDot;
            }
        }
        if (i3 < 0) {
            return ~i;
        }
        if (i2 >= 0) {
            if (i2 == 1) {
                i3++;
            }
            calendar.set(i2, i3);
            if (str2 != null) {
                calendar.set(22, i5);
            }
        }
        return i + i4;
    }

    private int regionMatchesWithOptionalDot(String str, int i, String str2, int i2) {
        if (str.regionMatches(true, i, str2, 0, i2)) {
            return i2;
        }
        if (str2.length() <= 0 || str2.charAt(str2.length() - 1) != '.') {
            return -1;
        }
        int i3 = i2 - 1;
        if (str.regionMatches(true, i, str2, 0, i3)) {
            return i3;
        }
        return -1;
    }

    protected int matchQuarterString(String str, int i, int i2, String[] strArr, Calendar calendar) {
        int iRegionMatchesWithOptionalDot;
        int length = strArr.length;
        int i3 = -1;
        int i4 = 0;
        for (int i5 = 0; i5 < length; i5++) {
            int length2 = strArr[i5].length();
            if (length2 > i4 && (iRegionMatchesWithOptionalDot = regionMatchesWithOptionalDot(str, i, strArr[i5], length2)) >= 0) {
                i3 = i5;
                i4 = iRegionMatchesWithOptionalDot;
            }
        }
        if (i3 < 0) {
            return -i;
        }
        calendar.set(i2, i3 * 3);
        return i + i4;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private int matchDayPeriodString(String str, int i, String[] strArr, int i2, Output<DayPeriodRules.DayPeriod> output) {
        int length;
        int iRegionMatchesWithOptionalDot;
        int i3 = -1;
        int i4 = 0;
        for (int i5 = 0; i5 < i2; i5++) {
            String str2 = strArr[i5];
            if (str2 != null && (length = str2.length()) > i4 && (iRegionMatchesWithOptionalDot = regionMatchesWithOptionalDot(str, i, strArr[i5], length)) >= 0) {
                i3 = i5;
                i4 = iRegionMatchesWithOptionalDot;
            }
        }
        if (i3 < 0) {
            return -i;
        }
        output.value = DayPeriodRules.DayPeriod.VALUES[i3];
        return i + i4;
    }

    protected int subParse(String str, int i, char c, int i2, boolean z, boolean z2, boolean[] zArr, Calendar calendar) {
        return subParse(str, i, c, i2, z, z2, zArr, calendar, null, null);
    }

    private int subParse(String str, int i, char c, int i2, boolean z, boolean z2, boolean[] zArr, Calendar calendar, MessageFormat messageFormat, Output<TimeZoneFormat.TimeType> output) {
        return subParse(str, i, c, i2, z, z2, zArr, calendar, null, null, null);
    }

    @Deprecated
    private int subParse(String str, int i, char c, int i2, boolean z, boolean z2, boolean[] zArr, Calendar calendar, MessageFormat messageFormat, Output<TimeZoneFormat.TimeType> output, Output<DayPeriodRules.DayPeriod> output2) {
        boolean z3;
        Number number;
        boolean z4;
        ParsePosition parsePosition;
        Number number2;
        int iIntValue;
        int iMatchString;
        int iMatchString2;
        int i3;
        int i4;
        int i5;
        int i6;
        int iMatchString3;
        TimeZoneFormat.Style style;
        int i7;
        Calendar calendar2;
        int i8;
        int i9;
        Calendar calendar3;
        TimeZoneFormat.Style style2;
        SimpleDateFormat simpleDateFormat;
        int i10;
        TimeZoneFormat.Style style3;
        TimeZoneFormat.Style style4;
        SimpleDateFormat simpleDateFormat2;
        SimpleDateFormat simpleDateFormat3;
        ParsePosition parsePosition2;
        Number number3;
        Calendar calendar4 = calendar;
        MessageFormat messageFormat2 = messageFormat;
        int iMatchString4 = 0;
        ParsePosition parsePosition3 = new ParsePosition(0);
        int indexFromChar = getIndexFromChar(c);
        if (indexFromChar == -1) {
            return ~i;
        }
        int charCount = i;
        NumberFormat numberFormat = getNumberFormat(c);
        int i11 = PATTERN_INDEX_TO_CALENDAR_FIELD[indexFromChar];
        if (messageFormat2 != null) {
            messageFormat2.setFormatByArgumentIndex(0, numberFormat);
        }
        int i12 = 1;
        boolean z5 = calendar4.getType().equals(LocalePreferences.CalendarType.CHINESE) || calendar4.getType().equals(LocalePreferences.CalendarType.DANGI);
        while (true) {
            int i13 = charCount;
            if (i13 >= str.length()) {
                return ~i13;
            }
            int iCharAt = UTF16.charAt(str, i13);
            if (UCharacter.isUWhiteSpace(iCharAt) || PatternProps.isWhiteSpace(iCharAt)) {
                charCount = UTF16.getCharCount(iCharAt) + i13;
                numberFormat = numberFormat;
                calendar4 = calendar4;
                messageFormat2 = messageFormat;
            } else {
                parsePosition3.setIndex(i13);
                if (indexFromChar == 4 || indexFromChar == 15 || ((indexFromChar == 2 && i2 <= 2) || indexFromChar == 26 || indexFromChar == 19 || indexFromChar == 25 || indexFromChar == 1 || indexFromChar == 18 || indexFromChar == 30 || ((indexFromChar == 0 && z5) || indexFromChar == 27 || indexFromChar == 28 || indexFromChar == 8))) {
                    if (messageFormat2 == null || !(indexFromChar == 2 || indexFromChar == 26)) {
                        z3 = false;
                        number = null;
                    } else {
                        Object[] objArr = messageFormat2.parse(str, parsePosition3);
                        if (objArr != null && parsePosition3.getIndex() > i13) {
                            Object obj = objArr[0];
                            if (obj instanceof Number) {
                                number = (Number) obj;
                                calendar4.set(22, 1);
                                z3 = true;
                            }
                        }
                        parsePosition3.setIndex(i13);
                        calendar4.set(22, 0);
                        z3 = false;
                        number = null;
                    }
                    if (z3) {
                        z4 = z2;
                        parsePosition = parsePosition3;
                    } else {
                        if (z) {
                            if (i13 + i2 > str.length()) {
                                return ~i13;
                            }
                            parsePosition = parsePosition3;
                            z4 = z2;
                            number = parseInt(str, i2, parsePosition3, z2, numberFormat);
                        } else {
                            z4 = z2;
                            parsePosition = parsePosition3;
                            number = parseInt(str, parsePosition, z4, numberFormat);
                        }
                        if (number == null && !allowNumericFallback(indexFromChar)) {
                            return ~i13;
                        }
                    }
                    if (number != null) {
                        iIntValue = number.intValue();
                        number2 = number;
                    } else {
                        number2 = number;
                        iIntValue = 0;
                    }
                } else {
                    z4 = z2;
                    parsePosition = parsePosition3;
                    iIntValue = 0;
                    number2 = null;
                }
                switch (indexFromChar) {
                    case 0:
                        if (z5) {
                            calendar.set(0, iIntValue);
                            return parsePosition.getIndex();
                        }
                        if (i2 == 5) {
                            iMatchString = matchString(str, i13, 0, this.formatData.narrowEras, null, calendar);
                        } else if (i2 == 4) {
                            iMatchString = matchString(str, i13, 0, this.formatData.eraNames, null, calendar);
                        } else {
                            iMatchString = matchString(str, i13, 0, this.formatData.eras, null, calendar);
                        }
                        return iMatchString == (~i13) ? ISOSpecialEra : iMatchString;
                    case 1:
                    case 18:
                        String str2 = this.override;
                        if (str2 != null && ((str2.compareTo("hebr") == 0 || this.override.indexOf("y=hebr") >= 0) && iIntValue < 1000)) {
                            iIntValue += 5000;
                        } else if (i2 == 2 && countDigits(str, i13, parsePosition.getIndex()) == 2 && calendar.haveDefaultCentury()) {
                            int defaultCenturyStartYear = getDefaultCenturyStartYear() % 100;
                            zArr[0] = iIntValue == defaultCenturyStartYear;
                            iIntValue += ((getDefaultCenturyStartYear() / 100) * 100) + (iIntValue >= defaultCenturyStartYear ? 0 : 100);
                        }
                        calendar.set(i11, iIntValue);
                        if (DelayedHebrewMonthCheck) {
                            if (!HebrewCalendar.isLeapYear(iIntValue)) {
                                calendar.add(2, 1);
                            }
                            DelayedHebrewMonthCheck = false;
                        }
                        return parsePosition.getIndex();
                    case 2:
                    case 26:
                        if (i2 <= 2 || (number2 != null && getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_NUMERIC))) {
                            calendar.set(2, iIntValue - 1);
                            if (calendar.getType().equals(LocalePreferences.CalendarType.HEBREW) && iIntValue >= 6) {
                                if (calendar.isSet(1)) {
                                    if (!HebrewCalendar.isLeapYear(calendar.get(1))) {
                                        calendar.set(2, iIntValue);
                                    }
                                } else {
                                    DelayedHebrewMonthCheck = true;
                                }
                            }
                            return parsePosition.getIndex();
                        }
                        boolean z6 = this.formatData.leapMonthPatterns != null && this.formatData.leapMonthPatterns.length >= 7;
                        if (!getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 < 3 || i2 > 4 || z6) {
                            iMatchString2 = 0;
                        } else {
                            if (indexFromChar == 2) {
                                iMatchString2 = matchAlphaMonthStrings(str, i13, this.formatData.months, this.formatData.shortMonths, calendar);
                            } else {
                                iMatchString2 = matchAlphaMonthStrings(str, i13, this.formatData.standaloneMonths, this.formatData.standaloneShortMonths, calendar);
                            }
                            if (iMatchString2 > 0) {
                                return iMatchString2;
                            }
                        }
                        if (getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 4) {
                            if (indexFromChar == 2) {
                                iMatchString2 = matchString(str, i13, 2, this.formatData.months, z6 ? this.formatData.leapMonthPatterns[0] : null, calendar);
                            } else {
                                iMatchString2 = matchString(str, i13, 2, this.formatData.standaloneMonths, z6 ? this.formatData.leapMonthPatterns[3] : null, calendar);
                            }
                            if (iMatchString2 > 0) {
                                return iMatchString2;
                            }
                        }
                        if (!getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) && i2 != 3) {
                            return iMatchString2;
                        }
                        if (indexFromChar == 2) {
                            return matchString(str, i13, 2, this.formatData.shortMonths, z6 ? this.formatData.leapMonthPatterns[1] : null, calendar);
                        }
                        return matchString(str, i13, 2, this.formatData.standaloneShortMonths, z6 ? this.formatData.leapMonthPatterns[4] : null, calendar);
                    case 3:
                    case 5:
                    case 6:
                    case 7:
                    case 10:
                    case 11:
                    case 12:
                    case 13:
                    case 16:
                    case 20:
                    case 21:
                    case 22:
                    case 34:
                    default:
                        if (z) {
                            if (i13 + i2 > str.length()) {
                                return -i13;
                            }
                            simpleDateFormat3 = this;
                            parsePosition2 = parsePosition;
                            number3 = simpleDateFormat3.parseInt(str, i2, parsePosition2, z2, numberFormat);
                        } else {
                            simpleDateFormat3 = this;
                            parsePosition2 = parsePosition;
                            number3 = simpleDateFormat3.parseInt(str, parsePosition2, z2, numberFormat);
                        }
                        if (z && !simpleDateFormat3.isLenient() && parsePosition2.getIndex() < i13 + i2) {
                            return -i13;
                        }
                        if (number3 == null) {
                            return ~i13;
                        }
                        if (indexFromChar != 34) {
                            calendar.set(i11, number3.intValue());
                        } else {
                            calendar.setRelatedYear(number3.intValue());
                        }
                        return parsePosition2.getIndex();
                    case 4:
                        calendar.set(11, iIntValue != calendar.getMaximum(11) + 1 ? iIntValue : 0);
                        return parsePosition.getIndex();
                    case 8:
                        int iCountDigits = countDigits(str, i13, parsePosition.getIndex());
                        if (iCountDigits < 3) {
                            while (iCountDigits < 3) {
                                iIntValue *= 10;
                                iCountDigits++;
                            }
                        } else {
                            while (iCountDigits > 3) {
                                i12 *= 10;
                                iCountDigits--;
                            }
                            iIntValue /= i12;
                        }
                        calendar.set(14, iIntValue);
                        return parsePosition.getIndex();
                    case 9:
                        i3 = i2;
                        i4 = i13;
                        i5 = 6;
                        break;
                    case 14:
                        if (this.formatData.ampmsNarrow == null || i2 < 5 || getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH)) {
                            i6 = i13;
                            int iMatchString5 = matchString(str, i6, 9, this.formatData.ampms, null, calendar);
                            if (iMatchString5 > 0) {
                                return iMatchString5;
                            }
                        } else {
                            i6 = i13;
                        }
                        return (this.formatData.ampmsNarrow == null || (i2 < 5 && !getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH)) || (iMatchString3 = matchString(str, i6, 9, this.formatData.ampmsNarrow, null, calendar)) <= 0) ? ~i6 : iMatchString3;
                    case 15:
                        calendar.set(10, iIntValue != calendar.getLeastMaximum(10) + 1 ? iIntValue : 0);
                        return parsePosition.getIndex();
                    case 17:
                        TimeZone timeZone = tzFormat().parse(i2 < 4 ? TimeZoneFormat.Style.SPECIFIC_SHORT : TimeZoneFormat.Style.SPECIFIC_LONG, str, parsePosition, output);
                        if (timeZone == null) {
                            return ~i13;
                        }
                        calendar.setTimeZone(timeZone);
                        return parsePosition.getIndex();
                    case 19:
                        i3 = i2;
                        i5 = 6;
                        if (i3 <= 2 || (number2 != null && getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_NUMERIC))) {
                            calendar.set(i11, iIntValue);
                            return parsePosition.getIndex();
                        }
                        i4 = i13;
                        break;
                    case 23:
                        if (i2 < 4) {
                            style = TimeZoneFormat.Style.ISO_BASIC_LOCAL_FULL;
                        } else {
                            style = i2 == 5 ? TimeZoneFormat.Style.ISO_EXTENDED_FULL : TimeZoneFormat.Style.LOCALIZED_GMT;
                        }
                        TimeZone timeZone2 = tzFormat().parse(style, str, parsePosition, output);
                        if (timeZone2 == null) {
                            return ~i13;
                        }
                        calendar.setTimeZone(timeZone2);
                        return parsePosition.getIndex();
                    case 24:
                        TimeZone timeZone3 = tzFormat().parse(i2 < 4 ? TimeZoneFormat.Style.GENERIC_SHORT : TimeZoneFormat.Style.GENERIC_LONG, str, parsePosition, output);
                        if (timeZone3 == null) {
                            return ~i13;
                        }
                        calendar.setTimeZone(timeZone3);
                        return parsePosition.getIndex();
                    case 25:
                        if (i2 == 1 || (number2 != null && getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_NUMERIC))) {
                            calendar.set(i11, iIntValue);
                            return parsePosition.getIndex();
                        }
                        if (getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 4) {
                            i7 = 6;
                            iMatchString4 = matchString(str, i13, 7, this.formatData.standaloneWeekdays, null, calendar);
                            if (iMatchString4 > 0) {
                                return iMatchString4;
                            }
                        } else {
                            i7 = 6;
                        }
                        if ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 3) && (iMatchString4 = matchString(str, i13, 7, this.formatData.standaloneShortWeekdays, null, calendar)) > 0) {
                            return iMatchString4;
                        }
                        return ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == i7) && this.formatData.standaloneShorterWeekdays != null) ? matchString(str, i13, 7, this.formatData.standaloneShorterWeekdays, null, calendar) : iMatchString4;
                    case 27:
                        if (i2 <= 2 && number2 != null) {
                            calendar.set(2, (iIntValue - 1) * 3);
                            return parsePosition.getIndex();
                        }
                        if ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 4) && (iMatchString4 = matchQuarterString(str, i13, 2, this.formatData.quarters, calendar)) > 0) {
                            return iMatchString4;
                        }
                        if ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 3) && (iMatchString4 = matchQuarterString(str, i13, 2, this.formatData.shortQuarters, calendar)) > 0) {
                            return iMatchString4;
                        }
                        if (getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 5) {
                            iMatchString4 = matchQuarterString(str, i13, 2, this.formatData.narrowQuarters, calendar);
                            calendar2 = calendar;
                            if (iMatchString4 > 0) {
                                return iMatchString4;
                            }
                        } else {
                            calendar2 = calendar;
                        }
                        if (!getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_NUMERIC) || number2 == null) {
                            return iMatchString4;
                        }
                        calendar2.set(2, (iIntValue - 1) * 3);
                        return parsePosition.getIndex();
                    case 28:
                        if (i2 <= 2 && number2 != null) {
                            calendar.set(2, (iIntValue - 1) * 3);
                            return parsePosition.getIndex();
                        }
                        if (getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 4) {
                            i8 = i13;
                            i9 = 5;
                            iMatchString4 = matchQuarterString(str, i8, 2, this.formatData.standaloneQuarters, calendar);
                            if (iMatchString4 > 0) {
                                return iMatchString4;
                            }
                        } else {
                            i8 = i13;
                            i9 = 5;
                        }
                        if ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 3) && (iMatchString4 = matchQuarterString(str, i8, 2, this.formatData.standaloneShortQuarters, calendar)) > 0) {
                            return iMatchString4;
                        }
                        if (getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == i9) {
                            iMatchString4 = matchQuarterString(str, i8, 2, this.formatData.standaloneNarrowQuarters, calendar);
                            calendar3 = calendar;
                            if (iMatchString4 > 0) {
                                return iMatchString4;
                            }
                        } else {
                            calendar3 = calendar;
                        }
                        if (!getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_NUMERIC) || number2 == null) {
                            return iMatchString4;
                        }
                        calendar3.set(2, (iIntValue - 1) * 3);
                        return parsePosition.getIndex();
                    case 29:
                        if (i2 == 1) {
                            style2 = TimeZoneFormat.Style.ZONE_ID_SHORT;
                        } else if (i2 == 2) {
                            style2 = TimeZoneFormat.Style.ZONE_ID;
                        } else if (i2 == 3) {
                            style2 = TimeZoneFormat.Style.EXEMPLAR_LOCATION;
                        } else {
                            style2 = TimeZoneFormat.Style.GENERIC_LOCATION;
                        }
                        TimeZone timeZone4 = tzFormat().parse(style2, str, parsePosition, output);
                        if (timeZone4 == null) {
                            return ~i13;
                        }
                        calendar.setTimeZone(timeZone4);
                        return parsePosition.getIndex();
                    case 30:
                        if (this.formatData.shortYearNames != null) {
                            simpleDateFormat = this;
                            int iMatchString6 = simpleDateFormat.matchString(str, i13, 1, this.formatData.shortYearNames, null, calendar);
                            i10 = i13;
                            if (iMatchString6 > 0) {
                                return iMatchString6;
                            }
                        } else {
                            simpleDateFormat = this;
                            i10 = i13;
                        }
                        if (number2 == null || !(simpleDateFormat.getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_ALLOW_NUMERIC) || simpleDateFormat.formatData.shortYearNames == null || iIntValue > simpleDateFormat.formatData.shortYearNames.length)) {
                            return ~i10;
                        }
                        calendar.set(1, iIntValue);
                        return parsePosition.getIndex();
                    case 31:
                        TimeZone timeZone5 = tzFormat().parse(i2 < 4 ? TimeZoneFormat.Style.LOCALIZED_GMT_SHORT : TimeZoneFormat.Style.LOCALIZED_GMT, str, parsePosition, output);
                        if (timeZone5 == null) {
                            return ~i13;
                        }
                        calendar.setTimeZone(timeZone5);
                        return parsePosition.getIndex();
                    case 32:
                        if (i2 == 1) {
                            style3 = TimeZoneFormat.Style.ISO_BASIC_SHORT;
                        } else if (i2 == 2) {
                            style3 = TimeZoneFormat.Style.ISO_BASIC_FIXED;
                        } else if (i2 == 3) {
                            style3 = TimeZoneFormat.Style.ISO_EXTENDED_FIXED;
                        } else if (i2 == 4) {
                            style3 = TimeZoneFormat.Style.ISO_BASIC_FULL;
                        } else {
                            style3 = TimeZoneFormat.Style.ISO_EXTENDED_FULL;
                        }
                        TimeZone timeZone6 = tzFormat().parse(style3, str, parsePosition, output);
                        if (timeZone6 == null) {
                            return ~i13;
                        }
                        calendar.setTimeZone(timeZone6);
                        return parsePosition.getIndex();
                    case 33:
                        if (i2 == 1) {
                            style4 = TimeZoneFormat.Style.ISO_BASIC_LOCAL_SHORT;
                        } else if (i2 == 2) {
                            style4 = TimeZoneFormat.Style.ISO_BASIC_LOCAL_FIXED;
                        } else if (i2 == 3) {
                            style4 = TimeZoneFormat.Style.ISO_EXTENDED_LOCAL_FIXED;
                        } else if (i2 == 4) {
                            style4 = TimeZoneFormat.Style.ISO_BASIC_LOCAL_FULL;
                        } else {
                            style4 = TimeZoneFormat.Style.ISO_EXTENDED_LOCAL_FULL;
                        }
                        TimeZone timeZone7 = tzFormat().parse(style4, str, parsePosition, output);
                        if (timeZone7 == null) {
                            return ~i13;
                        }
                        calendar.setTimeZone(timeZone7);
                        return parsePosition.getIndex();
                    case 35:
                        int iSubParse = subParse(str, i13, 'a', i2, z, z4, zArr, calendar, messageFormat2, output, output2);
                        if (iSubParse > 0) {
                            return iSubParse;
                        }
                        if ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 3) && (iMatchString4 = matchDayPeriodString(str, i13, this.formatData.abbreviatedDayPeriods, 2, output2)) > 0) {
                            return iMatchString4;
                        }
                        if ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 4) && (iMatchString4 = matchDayPeriodString(str, i13, this.formatData.wideDayPeriods, 2, output2)) > 0) {
                            return iMatchString4;
                        }
                        return (getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 4) ? matchDayPeriodString(str, i13, this.formatData.narrowDayPeriods, 2, output2) : iMatchString4;
                    case 36:
                        if (getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 3) {
                            iMatchString4 = matchDayPeriodString(str, i13, this.formatData.abbreviatedDayPeriods, this.formatData.abbreviatedDayPeriods.length, output2);
                            simpleDateFormat2 = this;
                            if (iMatchString4 > 0) {
                                return iMatchString4;
                            }
                        } else {
                            simpleDateFormat2 = this;
                        }
                        if (simpleDateFormat2.getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 4) {
                            iMatchString4 = simpleDateFormat2.matchDayPeriodString(str, i13, simpleDateFormat2.formatData.wideDayPeriods, simpleDateFormat2.formatData.wideDayPeriods.length, output2);
                            if (iMatchString4 > 0) {
                                return iMatchString4;
                            }
                        }
                        return (simpleDateFormat2.getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i2 == 4) ? simpleDateFormat2.matchDayPeriodString(str, i13, simpleDateFormat2.formatData.narrowDayPeriods, simpleDateFormat2.formatData.narrowDayPeriods.length, output2) : iMatchString4;
                    case 37:
                        ArrayList arrayList = new ArrayList(3);
                        arrayList.add(this.formatData.getTimeSeparatorString());
                        if (!this.formatData.getTimeSeparatorString().equals(":")) {
                            arrayList.add(":");
                        }
                        if (getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_PARTIAL_LITERAL_MATCH) && !this.formatData.getTimeSeparatorString().equals(".")) {
                            arrayList.add(".");
                        }
                        return matchString(str, i13, -1, (String[]) arrayList.toArray(new String[0]), calendar);
                }
                if ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i3 == 4) && (iMatchString4 = matchString(str, i4, 7, this.formatData.weekdays, null, calendar)) > 0) {
                    return iMatchString4;
                }
                if ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i3 == 3) && (iMatchString4 = matchString(str, i4, 7, this.formatData.shortWeekdays, null, calendar)) > 0) {
                    return iMatchString4;
                }
                if ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i3 == i5) && this.formatData.shorterWeekdays != null && (iMatchString4 = matchString(str, i4, 7, this.formatData.shorterWeekdays, null, calendar)) > 0) {
                    return iMatchString4;
                }
                return ((getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_MULTIPLE_PATTERNS_FOR_MATCH) || i3 == 5) && this.formatData.narrowWeekdays != null) ? matchString(str, i4, 7, this.formatData.narrowWeekdays, null, calendar) : iMatchString4;
            }
        }
    }

    private Number parseInt(String str, ParsePosition parsePosition, boolean z, NumberFormat numberFormat) {
        return parseInt(str, -1, parsePosition, z, numberFormat);
    }

    private Number parseInt(String str, int i, ParsePosition parsePosition, boolean z, NumberFormat numberFormat) {
        Number number;
        int index;
        int index2 = parsePosition.getIndex();
        if (z) {
            number = numberFormat.parse(str, parsePosition);
        } else if (numberFormat instanceof DecimalFormat) {
            DecimalFormat decimalFormat = (DecimalFormat) numberFormat;
            String negativePrefix = decimalFormat.getNegativePrefix();
            decimalFormat.setNegativePrefix(SUPPRESS_NEGATIVE_PREFIX);
            number = numberFormat.parse(str, parsePosition);
            decimalFormat.setNegativePrefix(negativePrefix);
        } else {
            boolean z2 = numberFormat instanceof DateNumberFormat;
            if (z2) {
                ((DateNumberFormat) numberFormat).setParsePositiveOnly(true);
            }
            number = numberFormat.parse(str, parsePosition);
            if (z2) {
                ((DateNumberFormat) numberFormat).setParsePositiveOnly(false);
            }
        }
        if (i <= 0 || (index = parsePosition.getIndex() - index2) <= i) {
            return number;
        }
        double dDoubleValue = number.doubleValue();
        for (int i2 = index - i; i2 > 0; i2--) {
            dDoubleValue /= 10.0d;
        }
        parsePosition.setIndex(index2 + i);
        return Integer.valueOf((int) dDoubleValue);
    }

    private static int countDigits(String str, int i, int i2) {
        int i3 = 0;
        while (i < i2) {
            int iCodePointAt = str.codePointAt(i);
            if (UCharacter.isDigit(iCodePointAt)) {
                i3++;
            }
            i += UCharacter.charCount(iCodePointAt);
        }
        return i3;
    }

    private String translatePattern(String str, String str2, String str3) {
        int iIndexOf;
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if (z) {
                if (cCharAt == '\'') {
                    z = false;
                }
            } else if (cCharAt == '\'') {
                z = true;
            } else if (isSyntaxChar(cCharAt) && (iIndexOf = str2.indexOf(cCharAt)) != -1) {
                cCharAt = str3.charAt(iIndexOf);
            }
            sb.append(cCharAt);
        }
        if (z) {
            throw new IllegalArgumentException("Unfinished quote in pattern");
        }
        return sb.toString();
    }

    public String toPattern() {
        return this.pattern;
    }

    public String toLocalizedPattern() {
        return translatePattern(this.pattern, "GyMdkHmsSEDFwWahKzYeugAZvcLQqVUOXxrbB", this.formatData.localPatternChars);
    }

    public void applyPattern(String str) {
        ULocale uLocale;
        this.pattern = str;
        parsePattern();
        setLocale(null, null);
        this.patternItems = null;
        if (this.calendar == null || !this.calendar.getType().equals("japanese") || (uLocale = this.locale) == null || !uLocale.getLanguage().equals("ja")) {
            return;
        }
        String str2 = this.override;
        if (str2 != null && str2.equals("y=jpanyear") && !this.hasHanYearChar) {
            this.numberFormatters = null;
            this.overrideMap = null;
            this.override = null;
            return;
        }
        if (this.override == null && this.hasHanYearChar) {
            this.numberFormatters = new HashMap<>();
            HashMap<Character, String> map = new HashMap<>();
            this.overrideMap = map;
            map.put('y', "jpanyear");
            NumberFormat numberFormatCreateInstance = NumberFormat.createInstance(new ULocale(this.locale.getBaseName() + "@numbers=jpanyear"), 0);
            numberFormatCreateInstance.setGroupingUsed(false);
            this.useLocalZeroPaddingNumberFormat = false;
            this.numberFormatters.put("jpanyear", numberFormatCreateInstance);
            this.override = "y=jpanyear";
        }
    }

    public void applyLocalizedPattern(String str) {
        this.pattern = translatePattern(str, this.formatData.localPatternChars, "GyMdkHmsSEDFwWahKzYeugAZvcLQqVUOXxrbB");
        setLocale(null, null);
    }

    public DateFormatSymbols getDateFormatSymbols() {
        return (DateFormatSymbols) this.formatData.clone();
    }

    public void setDateFormatSymbols(DateFormatSymbols dateFormatSymbols) {
        this.formatData = (DateFormatSymbols) dateFormatSymbols.clone();
    }

    protected DateFormatSymbols getSymbols() {
        return this.formatData;
    }

    public TimeZoneFormat getTimeZoneFormat() {
        return tzFormat().freeze();
    }

    public void setTimeZoneFormat(TimeZoneFormat timeZoneFormat) {
        if (timeZoneFormat.isFrozen()) {
            this.tzFormat = timeZoneFormat;
        } else {
            this.tzFormat = timeZoneFormat.cloneAsThawed().freeze();
        }
    }

    @Override // com.ibm.icu.text.DateFormat, java.text.Format
    public Object clone() {
        SimpleDateFormat simpleDateFormat = (SimpleDateFormat) super.clone();
        simpleDateFormat.formatData = (DateFormatSymbols) this.formatData.clone();
        if (this.decimalBuf != null) {
            simpleDateFormat.decimalBuf = new char[10];
        }
        return simpleDateFormat;
    }

    @Override // com.ibm.icu.text.DateFormat
    public int hashCode() {
        return this.pattern.hashCode();
    }

    @Override // com.ibm.icu.text.DateFormat
    public boolean equals(Object obj) {
        if (!super.equals(obj)) {
            return false;
        }
        SimpleDateFormat simpleDateFormat = (SimpleDateFormat) obj;
        return this.pattern.equals(simpleDateFormat.pattern) && this.formatData.equals(simpleDateFormat.formatData);
    }

    private void writeObject(ObjectOutputStream objectOutputStream) throws IOException {
        if (this.defaultCenturyStart == null) {
            initializeDefaultCenturyStart(this.defaultCenturyBase);
        }
        initializeTimeZoneFormat(false);
        objectOutputStream.defaultWriteObject();
        objectOutputStream.writeInt(getContext(DisplayContext.Type.CAPITALIZATION).value());
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        objectInputStream.defaultReadObject();
        int i = this.serialVersionOnStream > 1 ? objectInputStream.readInt() : -1;
        if (this.serialVersionOnStream < 1) {
            this.defaultCenturyBase = System.currentTimeMillis();
        } else {
            parseAmbiguousDatesAsAfter(this.defaultCenturyStart);
        }
        this.serialVersionOnStream = 2;
        ULocale locale = getLocale(ULocale.VALID_LOCALE);
        this.locale = locale;
        if (locale == null) {
            this.locale = ULocale.getDefault(ULocale.Category.FORMAT);
        }
        initLocalZeroPaddingNumberFormat();
        setContext(DisplayContext.CAPITALIZATION_NONE);
        if (i >= 0) {
            for (DisplayContext displayContext : DisplayContext.values()) {
                if (displayContext.value() == i) {
                    setContext(displayContext);
                    break;
                }
            }
        }
        if (!getBooleanAttribute(DateFormat.BooleanAttribute.PARSE_PARTIAL_MATCH)) {
            setBooleanAttribute(DateFormat.BooleanAttribute.PARSE_PARTIAL_LITERAL_MATCH, false);
        }
        parsePattern();
    }

    @Override // java.text.Format
    public AttributedCharacterIterator formatToCharacterIterator(Object obj) {
        Calendar calendarTemporalToCalendar = this.calendar;
        if (obj instanceof Calendar) {
            calendarTemporalToCalendar = (Calendar) obj;
        } else if (obj instanceof Date) {
            this.calendar.setTime((Date) obj);
        } else if (obj instanceof Number) {
            this.calendar.setTimeInMillis(((Number) obj).longValue());
        } else if (UnicodeSet$$ExternalSyntheticApiModelOutline0.m$9(obj)) {
            calendarTemporalToCalendar = JavaTimeConverters.temporalToCalendar(UnicodeSet$$ExternalSyntheticApiModelOutline0.m7582m(obj));
        } else {
            throw new IllegalArgumentException("Cannot format given Object as a Date");
        }
        Calendar calendar = calendarTemporalToCalendar;
        StringBuffer stringBuffer = new StringBuffer();
        FieldPosition fieldPosition = new FieldPosition(0);
        ArrayList arrayList = new ArrayList();
        format(calendar, getContext(DisplayContext.Type.CAPITALIZATION), stringBuffer, fieldPosition, arrayList);
        AttributedString attributedString = new AttributedString(stringBuffer.toString());
        for (int i = 0; i < arrayList.size(); i++) {
            FieldPosition fieldPosition2 = arrayList.get(i);
            Format.Field fieldAttribute = fieldPosition2.getFieldAttribute();
            attributedString.addAttribute(fieldAttribute, fieldAttribute, fieldPosition2.getBeginIndex(), fieldPosition2.getEndIndex());
        }
        return attributedString.getIterator();
    }

    ULocale getLocale() {
        return this.locale;
    }

    boolean isFieldUnitIgnored(int i) {
        return isFieldUnitIgnored(this.pattern, i);
    }

    static boolean isFieldUnitIgnored(String str, int i) {
        int i2 = CALENDAR_FIELD_TO_LEVEL[i];
        int i3 = 0;
        int i4 = 0;
        char c = 0;
        boolean z = false;
        while (i3 < str.length()) {
            char cCharAt = str.charAt(i3);
            if (cCharAt != c && i4 > 0) {
                if (i2 <= getLevelFromChar(c)) {
                    return false;
                }
                i4 = 0;
            }
            if (cCharAt == '\'') {
                int i5 = i3 + 1;
                if (i5 >= str.length() || str.charAt(i5) != '\'') {
                    z = !z;
                } else {
                    i3 = i5;
                }
            } else if (!z && isSyntaxChar(cCharAt)) {
                i4++;
                c = cCharAt;
            }
            i3++;
        }
        return i4 <= 0 || i2 > getLevelFromChar(c);
    }

    @Deprecated
    public final StringBuffer intervalFormatByAlgorithm(Calendar calendar, Calendar calendar2, StringBuffer stringBuffer, FieldPosition fieldPosition) throws IllegalArgumentException {
        int i;
        int i2;
        int i3;
        StringBuffer stringBuffer2;
        DisplayContext displayContext;
        int i4;
        Calendar calendar3 = calendar2;
        StringBuffer stringBuffer3 = stringBuffer;
        if (!calendar.isEquivalentTo(calendar2)) {
            throw new IllegalArgumentException("can not format on two different calendars");
        }
        Object[] patternItems = getPatternItems();
        int i5 = 0;
        while (true) {
            try {
                if (i5 >= patternItems.length) {
                    i5 = -1;
                    break;
                }
                if (diffCalFieldValue(calendar, calendar3, patternItems, i5)) {
                    break;
                }
                i5++;
            } catch (IllegalArgumentException e) {
                throw new IllegalArgumentException(e.toString());
            }
        }
        if (i5 == -1) {
            return format(calendar, stringBuffer3, fieldPosition);
        }
        int length = patternItems.length - 1;
        while (true) {
            if (length < i5) {
                length = -1;
                break;
            }
            if (diffCalFieldValue(calendar, calendar3, patternItems, length)) {
                break;
            }
            length--;
        }
        if (i5 == 0 && length == patternItems.length - 1) {
            format(calendar, stringBuffer3, fieldPosition);
            stringBuffer3.append(" – ");
            format(calendar3, stringBuffer3, fieldPosition);
            return stringBuffer3;
        }
        int i6 = 1000;
        for (int i7 = i5; i7 <= length; i7++) {
            Object obj = patternItems[i7];
            if (!(obj instanceof String)) {
                char c = ((PatternItem) obj).type;
                int indexFromChar = getIndexFromChar(c);
                if (indexFromChar == -1) {
                    throw new IllegalArgumentException("Illegal pattern character '" + c + "' in \"" + this.pattern + '\"');
                }
                if (indexFromChar < i6) {
                    i6 = indexFromChar;
                }
            }
        }
        int i8 = 0;
        while (true) {
            if (i8 >= i5) {
                i = i5;
                break;
            }
            try {
                if (lowerLevel(patternItems, i8, i6)) {
                    i = i8;
                    break;
                }
                i8++;
            } catch (IllegalArgumentException e2) {
                throw new IllegalArgumentException(e2.toString());
            }
        }
        int length2 = patternItems.length - 1;
        while (true) {
            if (length2 <= length) {
                i2 = length;
                break;
            }
            if (lowerLevel(patternItems, length2, i6)) {
                i2 = length2;
                break;
            }
            length2--;
        }
        if (i == 0 && i2 == patternItems.length - 1) {
            format(calendar, stringBuffer3, fieldPosition);
            stringBuffer3.append(" – ");
            format(calendar3, stringBuffer3, fieldPosition);
            return stringBuffer3;
        }
        fieldPosition.setBeginIndex(0);
        fieldPosition.setEndIndex(0);
        DisplayContext context = getContext(DisplayContext.Type.CAPITALIZATION);
        int i9 = 0;
        while (i9 <= i2) {
            Object obj2 = patternItems[i9];
            if (obj2 instanceof String) {
                stringBuffer3.append((String) obj2);
                stringBuffer2 = stringBuffer3;
                displayContext = context;
                i4 = i9;
            } else {
                PatternItem patternItem = (PatternItem) obj2;
                if (this.useFastFormat) {
                    displayContext = context;
                    i4 = i9;
                    subFormat(stringBuffer3, patternItem.type, patternItem.length, stringBuffer3.length(), i4, displayContext, fieldPosition, patternItem.type, calendar);
                    stringBuffer2 = stringBuffer3;
                } else {
                    stringBuffer2 = stringBuffer3;
                    DisplayContext displayContext2 = context;
                    String strSubFormat = subFormat(patternItem.type, patternItem.length, stringBuffer2.length(), i9, displayContext2, fieldPosition, patternItem.type, calendar);
                    displayContext = displayContext2;
                    i4 = i9;
                    stringBuffer2.append(strSubFormat);
                }
            }
            i9 = i4 + 1;
            context = displayContext;
            stringBuffer3 = stringBuffer2;
        }
        StringBuffer stringBuffer4 = stringBuffer3;
        DisplayContext displayContext3 = context;
        stringBuffer4.append(" – ");
        int i10 = i;
        while (i10 < patternItems.length) {
            Object obj3 = patternItems[i10];
            if (obj3 instanceof String) {
                stringBuffer4.append((String) obj3);
                i3 = i10;
            } else {
                PatternItem patternItem2 = (PatternItem) obj3;
                if (this.useFastFormat) {
                    char c2 = patternItem2.type;
                    int i11 = patternItem2.length;
                    i3 = i10;
                    int length3 = stringBuffer4.length();
                    char c3 = patternItem2.type;
                    StringBuffer stringBuffer5 = stringBuffer4;
                    subFormat(stringBuffer5, c2, i11, length3, i3, displayContext3, fieldPosition, c3, calendar3);
                    stringBuffer4 = stringBuffer5;
                } else {
                    DisplayContext displayContext4 = displayContext3;
                    String strSubFormat2 = subFormat(patternItem2.type, patternItem2.length, stringBuffer4.length(), i10, displayContext4, fieldPosition, patternItem2.type, calendar2);
                    displayContext3 = displayContext4;
                    i3 = i10;
                    stringBuffer4.append(strSubFormat2);
                }
            }
            i10 = i3 + 1;
            calendar3 = calendar2;
        }
        return stringBuffer4;
    }

    private boolean diffCalFieldValue(Calendar calendar, Calendar calendar2, Object[] objArr, int i) throws IllegalArgumentException {
        Object obj = objArr[i];
        if (obj instanceof String) {
            return false;
        }
        char c = ((PatternItem) obj).type;
        int indexFromChar = getIndexFromChar(c);
        if (indexFromChar == -1) {
            throw new IllegalArgumentException("Illegal pattern character '" + c + "' in \"" + this.pattern + '\"');
        }
        int i2 = PATTERN_INDEX_TO_CALENDAR_FIELD[indexFromChar];
        return i2 >= 0 && calendar.get(i2) != calendar2.get(i2);
    }

    private boolean lowerLevel(Object[] objArr, int i, int i2) throws IllegalArgumentException {
        Object obj = objArr[i];
        if (obj instanceof String) {
            return false;
        }
        char c = ((PatternItem) obj).type;
        int levelFromChar = getLevelFromChar(c);
        if (levelFromChar != -1) {
            return levelFromChar >= i2;
        }
        throw new IllegalArgumentException("Illegal pattern character '" + c + "' in \"" + this.pattern + '\"');
    }

    public void setNumberFormat(String str, NumberFormat numberFormat) {
        numberFormat.setGroupingUsed(false);
        String str2 = "$" + UUID.randomUUID().toString();
        if (this.numberFormatters == null) {
            this.numberFormatters = new HashMap<>();
        }
        if (this.overrideMap == null) {
            this.overrideMap = new HashMap<>();
        }
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if ("GyMdkHmsSEDFwWahKzYeugAZvcLQqVUOXxrbB".indexOf(cCharAt) == -1) {
                throw new IllegalArgumentException("Illegal field character '" + cCharAt + "' in setNumberFormat.");
            }
            this.overrideMap.put(Character.valueOf(cCharAt), str2);
            this.numberFormatters.put(str2, numberFormat);
        }
        this.useLocalZeroPaddingNumberFormat = false;
    }

    public NumberFormat getNumberFormat(char c) {
        Character chValueOf = Character.valueOf(c);
        HashMap<Character, String> map = this.overrideMap;
        if (map != null && map.containsKey(chValueOf)) {
            return this.numberFormatters.get(this.overrideMap.get(chValueOf).toString());
        }
        return this.numberFormat;
    }

    private void initNumberFormatters(ULocale uLocale) {
        this.numberFormatters = new HashMap<>();
        this.overrideMap = new HashMap<>();
        processOverrideString(uLocale, this.override);
    }

    private void processOverrideString(ULocale uLocale, String str) {
        boolean z;
        int length;
        boolean z2;
        if (str == null || str.length() == 0) {
            return;
        }
        boolean z3 = true;
        int i = 0;
        while (z3) {
            int iIndexOf = str.indexOf(";", i);
            if (iIndexOf == -1) {
                length = str.length();
                z = false;
            } else {
                z = z3;
                length = iIndexOf;
            }
            String strSubstring = str.substring(i, length);
            int iIndexOf2 = strSubstring.indexOf(ContainerUtils.KEY_VALUE_DELIMITER);
            if (iIndexOf2 == -1) {
                z2 = true;
            } else {
                String strSubstring2 = strSubstring.substring(iIndexOf2 + 1);
                this.overrideMap.put(Character.valueOf(strSubstring.charAt(0)), strSubstring2);
                strSubstring = strSubstring2;
                z2 = false;
            }
            NumberFormat numberFormatCreateInstance = NumberFormat.createInstance(new ULocale(uLocale.getBaseName() + "@numbers=" + strSubstring), 0);
            numberFormatCreateInstance.setGroupingUsed(false);
            if (z2) {
                setNumberFormat(numberFormatCreateInstance);
            } else {
                this.useLocalZeroPaddingNumberFormat = false;
            }
            if (!z2 && !this.numberFormatters.containsKey(strSubstring)) {
                this.numberFormatters.put(strSubstring, numberFormatCreateInstance);
            }
            i = iIndexOf + 1;
            z3 = z;
        }
    }

    private void parsePattern() {
        this.hasMinute = false;
        this.hasSecond = false;
        this.hasHanYearChar = false;
        boolean z = false;
        for (int i = 0; i < this.pattern.length(); i++) {
            char cCharAt = this.pattern.charAt(i);
            if (cCharAt == '\'') {
                z = !z;
            }
            if (cCharAt == 24180) {
                this.hasHanYearChar = true;
            }
            if (!z) {
                if (cCharAt == 'm') {
                    this.hasMinute = true;
                }
                if (cCharAt == 's') {
                    this.hasSecond = true;
                }
            }
        }
    }
}
