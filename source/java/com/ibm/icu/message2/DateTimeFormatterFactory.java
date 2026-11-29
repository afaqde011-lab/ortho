package com.ibm.icu.message2;

import com.facebook.internal.AnalyticsEvents;
import com.huawei.hms.framework.common.hianalytics.CrashHianalyticsData;
import com.ibm.icu.impl.JavaTimeConverters;
import com.ibm.icu.impl.locale.LanguageTag;
import com.ibm.icu.text.DateFormat;
import com.ibm.icu.text.UnicodeSet$;
import com.ibm.icu.util.GregorianCalendar;
import com.ibm.icu.util.SimpleTimeZone;
import java.util.Calendar;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
class DateTimeFormatterFactory implements FormatterFactory {
    private static final Pattern ISO_PATTERN = Pattern.compile("^(([0-9]{4})-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])){1}(T([01][0-9]|2[0-3]):([0-5][0-9]):([0-5][0-9])(\\.[0-9]{1,3})?(Z|[+-]((0[0-9]|1[0-3]):[0-5][0-9]|14:00))?)?$");
    private final String kind;

    private static class DateTimeFormatter implements Formatter {
        private final DateFormat icuFormatter;
        private final Locale locale;
        private final boolean reportErrors;

        private DateTimeFormatter(Locale locale, DateFormat dateFormat, boolean z) {
            this.locale = locale;
            this.icuFormatter = dateFormat;
            this.reportErrors = z;
        }

        @Override // com.ibm.icu.message2.Formatter
        public FormattedPlaceholder format(Object obj, Map<String, Object> map) {
            Object objTemporalToCalendar;
            if (obj == null) {
                return null;
            }
            if (obj instanceof CharSequence) {
                Object iso8601 = DateTimeFormatterFactory.parseIso8601(obj.toString());
                boolean z = iso8601 instanceof CharSequence;
                objTemporalToCalendar = iso8601;
                if (z) {
                    if (this.reportErrors) {
                        throw new IllegalArgumentException("bad-operand: argument must be ISO 8601");
                    }
                    return new FormattedPlaceholder(iso8601, new PlainStringFormattedValue("{|" + iso8601 + "|}"));
                }
            } else {
                boolean zM$9 = UnicodeSet$.ExternalSyntheticApiModelOutline0.m$9(obj);
                objTemporalToCalendar = obj;
                if (zM$9) {
                    objTemporalToCalendar = JavaTimeConverters.temporalToCalendar(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(obj));
                }
            }
            boolean z2 = objTemporalToCalendar instanceof Calendar;
            Object obj2 = objTemporalToCalendar;
            if (z2) {
                Calendar calendar = (Calendar) objTemporalToCalendar;
                TimeZone timeZone = calendar.getTimeZone();
                long timeInMillis = calendar.getTimeInMillis();
                com.ibm.icu.util.Calendar calendar2 = com.ibm.icu.util.Calendar.getInstance(com.ibm.icu.util.TimeZone.getTimeZone(timeZone.getID()), this.locale);
                calendar2.setTimeInMillis(timeInMillis);
                obj2 = calendar2;
            }
            return new FormattedPlaceholder(obj2, new PlainStringFormattedValue(this.icuFormatter.format(obj2)));
        }

        @Override // com.ibm.icu.message2.Formatter
        public String formatToString(Object obj, Map<String, Object> map) {
            FormattedPlaceholder formattedPlaceholder = format(obj, map);
            if (formattedPlaceholder != null) {
                return formattedPlaceholder.toString();
            }
            return null;
        }
    }

    DateTimeFormatterFactory(String str) {
        str.hashCode();
        switch (str) {
            case "date":
            case "time":
            case "datetime":
                break;
            default:
                str = "datetime";
                break;
        }
        this.kind = str;
    }

    private static String getDateFieldOptions(Map<String, Object> map) {
        StringBuilder sb = new StringBuilder();
        String string = OptUtils.getString(map, "weekday", "");
        string.hashCode();
        switch (string) {
            case "narrow":
                sb.append("EEEEEE");
                break;
            case "long":
                sb.append("EEEE");
                break;
            case "short":
                sb.append("E");
                break;
        }
        String string2 = OptUtils.getString(map, "era", "");
        string2.hashCode();
        switch (string2) {
            case "narrow":
                sb.append("GGGGG");
                break;
            case "long":
                sb.append("GGGG");
                break;
            case "short":
                sb.append("G");
                break;
        }
        String string3 = OptUtils.getString(map, "year", "");
        string3.hashCode();
        if (string3.equals("numeric")) {
            sb.append("y");
        } else if (string3.equals("2-digit")) {
            sb.append("yy");
        }
        String string4 = OptUtils.getString(map, "month", "");
        string4.hashCode();
        switch (string4) {
            case "numeric":
                sb.append("M");
                break;
            case "2-digit":
                sb.append("MM");
                break;
            case "narrow":
                sb.append("MMMMM");
                break;
            case "long":
                sb.append("MMMM");
                break;
            case "short":
                sb.append("MMM");
                break;
        }
        String string5 = OptUtils.getString(map, "day", "");
        string5.hashCode();
        if (string5.equals("numeric")) {
            sb.append("d");
        } else if (string5.equals("2-digit")) {
            sb.append("dd");
        }
        return sb.toString();
    }

    private static int getDateTimeStyle(Map<String, Object> map, String str) {
        String string = OptUtils.getString(map, str);
        if (string != null) {
            return stringToStyle(string);
        }
        return -1;
    }

    private static String getTimeFieldOptions(Map<String, Object> map) {
        char c;
        String str;
        StringBuilder sb = new StringBuilder();
        String string = OptUtils.getString(map, "hour", "");
        string.hashCode();
        if (string.equals("numeric")) {
            c = 1;
        } else {
            c = !string.equals("2-digit") ? (char) 0 : (char) 2;
        }
        if (c > 0) {
            String string2 = OptUtils.getString(map, "hourCycle", "");
            string2.hashCode();
            switch (string2) {
                case "h11":
                    str = "K";
                    break;
                case "h12":
                    str = "h";
                    break;
                case "h23":
                    str = "H";
                    break;
                case "h24":
                    str = "k";
                    break;
                default:
                    str = "j";
                    break;
            }
            sb.append(str);
            if (c == 2) {
                sb.append(str);
            }
        }
        String string3 = OptUtils.getString(map, "minute", "");
        string3.hashCode();
        if (string3.equals("numeric")) {
            sb.append("m");
        } else if (string3.equals("2-digit")) {
            sb.append("mm");
        }
        String string4 = OptUtils.getString(map, "second", "");
        string4.hashCode();
        if (string4.equals("numeric")) {
            sb.append("s");
        } else if (string4.equals("2-digit")) {
            sb.append("ss");
        }
        String string5 = OptUtils.getString(map, "fractionalSecondDigits", "");
        string5.hashCode();
        switch (string5) {
            case "1":
                sb.append("S");
                break;
            case "2":
                sb.append("SS");
                break;
            case "3":
                sb.append("SSS");
                break;
        }
        String string6 = OptUtils.getString(map, "timeZoneName", "");
        string6.hashCode();
        switch (string6) {
            case "longGeneric":
                sb.append("vvvv");
                break;
            case "longOffset":
                sb.append("OOOO");
                break;
            case "long":
                sb.append("z");
                break;
            case "short":
                sb.append("zzzz");
                break;
            case "shortOffset":
                sb.append("O");
                break;
            case "shortGeneric":
                sb.append("v");
                break;
        }
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object parseIso8601(String str) {
        Integer numSafeParse;
        Matcher matcher = ISO_PATTERN.matcher(str);
        if (!matcher.find() || matcher.groupCount() != 12 || matcher.group().isEmpty()) {
            return str;
        }
        Integer numSafeParse2 = safeParse(matcher.group(2));
        Integer numSafeParse3 = safeParse(matcher.group(3));
        Integer numSafeParse4 = safeParse(matcher.group(4));
        Integer numSafeParse5 = safeParse(matcher.group(6));
        Integer numSafeParse6 = safeParse(matcher.group(7));
        Integer numSafeParse7 = safeParse(matcher.group(8));
        Integer.valueOf(0);
        if (matcher.group(9) != null) {
            numSafeParse = safeParse((matcher.group(9) + "000").substring(1, 4));
        } else {
            numSafeParse = 0;
        }
        String strGroup = matcher.group(10);
        if (numSafeParse5 == null) {
            numSafeParse5 = 0;
            numSafeParse6 = 0;
            numSafeParse7 = 0;
        }
        GregorianCalendar gregorianCalendar = new GregorianCalendar(numSafeParse2.intValue(), numSafeParse3.intValue() - 1, numSafeParse4.intValue(), numSafeParse5.intValue(), numSafeParse6.intValue(), numSafeParse7.intValue());
        gregorianCalendar.set(14, numSafeParse.intValue());
        if (strGroup != null) {
            if (strGroup.equals("Z")) {
                gregorianCalendar.setTimeZone(com.ibm.icu.util.TimeZone.GMT_ZONE);
                return gregorianCalendar;
            }
            int i = strGroup.startsWith(LanguageTag.SEP) ? -1 : 1;
            String[] strArrSplit = strGroup.substring(1).split(":");
            if (strArrSplit.length == 2) {
                Integer numSafeParse8 = safeParse(strArrSplit[0]);
                Integer numSafeParse9 = safeParse(strArrSplit[1]);
                if (numSafeParse8 != null && numSafeParse9 != null) {
                    gregorianCalendar.setTimeZone(new SimpleTimeZone(i * ((numSafeParse8.intValue() * 60) + numSafeParse9.intValue()) * 60000, "offset"));
                }
            }
        }
        return gregorianCalendar;
    }

    private static Integer safeParse(String str) {
        if (str == null || str.isEmpty()) {
            return null;
        }
        return Integer.valueOf(Integer.parseInt(str));
    }

    private static int stringToStyle(String str) {
        str.hashCode();
        switch (str) {
            case "medium":
                return 2;
            case "full":
                return 0;
            case "long":
                return 1;
            case "short":
                return 3;
            default:
                throw new IllegalArgumentException("Invalid datetime style: " + str);
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0049  */
    /* JADX WARN: Code duplicated, block: B:40:0x0094  */
    /* JADX WARN: Code duplicated, block: B:67:0x00fc  */
    @Override // com.ibm.icu.message2.FormatterFactory
    public Formatter createFormatter(Locale locale, Map<String, Object> map) {
        byte b;
        int dateTimeStyle;
        int dateTimeStyle2;
        int i;
        byte b2;
        String dateFieldOptions;
        Locale bestLocale = OptUtils.getBestLocale(map, locale);
        OptUtils.getBestDirectionality(map, bestLocale);
        boolean zReportErrors = OptUtils.reportErrors(map);
        String str = this.kind;
        int iHashCode = str.hashCode();
        byte b3 = 0;
        int i2 = -1;
        if (iHashCode != 3076014) {
            if (iHashCode != 3560141) {
                if (iHashCode == 1793702779 && str.equals("datetime")) {
                    b = 2;
                } else {
                    b = -1;
                }
            } else if (str.equals(CrashHianalyticsData.TIME)) {
                b = 1;
            } else {
                b = -1;
            }
        } else if (str.equals("date")) {
            b = 0;
        } else {
            b = -1;
        }
        if (b == 0) {
            dateTimeStyle = getDateTimeStyle(map, AnalyticsEvents.PARAMETER_LIKE_VIEW_STYLE);
            dateTimeStyle2 = -1;
        } else if (b != 1) {
            dateTimeStyle = getDateTimeStyle(map, "dateStyle");
            dateTimeStyle2 = getDateTimeStyle(map, "timeStyle");
        } else {
            dateTimeStyle2 = getDateTimeStyle(map, AnalyticsEvents.PARAMETER_LIKE_VIEW_STYLE);
            dateTimeStyle = -1;
        }
        if (dateTimeStyle == -1 && dateTimeStyle2 == -1) {
            String str2 = this.kind;
            int iHashCode2 = str2.hashCode();
            if (iHashCode2 != 3076014) {
                if (iHashCode2 != 3560141) {
                    if (iHashCode2 == 1793702779 && str2.equals("datetime")) {
                        b2 = 2;
                    } else {
                        b2 = -1;
                    }
                } else if (str2.equals(CrashHianalyticsData.TIME)) {
                    b2 = 1;
                } else {
                    b2 = -1;
                }
            } else if (str2.equals("date")) {
                b2 = 0;
            } else {
                b2 = -1;
            }
            if (b2 == 0) {
                dateFieldOptions = getDateFieldOptions(map);
            } else if (b2 != 1) {
                dateFieldOptions = getDateFieldOptions(map) + getTimeFieldOptions(map);
            } else {
                dateFieldOptions = getTimeFieldOptions(map);
            }
            if (dateFieldOptions.isEmpty()) {
                dateFieldOptions = OptUtils.getString(map, "icu:skeleton", "");
            }
            if (!dateFieldOptions.isEmpty()) {
                return new DateTimeFormatter(bestLocale, DateFormat.getInstanceForSkeleton(dateFieldOptions, bestLocale), zReportErrors);
            }
            String str3 = this.kind;
            int iHashCode3 = str3.hashCode();
            if (iHashCode3 != 3076014) {
                if (iHashCode3 != 3560141) {
                    if (iHashCode3 == 1793702779 && str3.equals("datetime")) {
                        b3 = 2;
                    } else {
                        b3 = -1;
                    }
                } else if (str3.equals(CrashHianalyticsData.TIME)) {
                    b3 = 1;
                } else {
                    b3 = -1;
                }
            } else if (!str3.equals("date")) {
                b3 = -1;
            }
            i = 3;
            if (b3 == 0) {
                i2 = 3;
                i = -1;
            } else if (b3 != 1) {
                i2 = 3;
            }
        } else {
            i2 = dateTimeStyle;
            i = dateTimeStyle2;
        }
        return new DateTimeFormatter(bestLocale, DateFormat.getDateTimeInstance(i2, i, bestLocale), zReportErrors);
    }
}
