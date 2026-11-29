package com.ibm.icu.message2;

import com.ibm.icu.util.ULocale;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;
import org.apache.commons.codec.language.Soundex;

/* JADX INFO: loaded from: classes4.dex */
class OptUtils {
    private static final Pattern RE_NUMBER_LITERAL = Pattern.compile("^-?(0|[1-9][0-9]*)(\\.[0-9]+)?([eE][+\\-]?[0-9]+)?$");

    private OptUtils() {
    }

    static Number asNumber(Object obj) {
        if (obj instanceof Number) {
            return (Number) obj;
        }
        if (!(obj instanceof CharSequence)) {
            return null;
        }
        try {
            if (RE_NUMBER_LITERAL.matcher(obj.toString()).find()) {
                return Double.valueOf(Double.parseDouble(obj.toString()));
            }
            return null;
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    static Number asNumber(boolean z, String str, Object obj) {
        if (obj instanceof Number) {
            return (Number) obj;
        }
        if (obj instanceof CharSequence) {
            try {
                if (RE_NUMBER_LITERAL.matcher(obj.toString()).find()) {
                    return Double.valueOf(Double.parseDouble(obj.toString()));
                }
            } catch (NumberFormatException unused) {
            }
        }
        if (!z) {
            return null;
        }
        throw new IllegalArgumentException("bad-operand: " + str + " must be numeric");
    }

    static Integer getInteger(Map<String, Object> map, boolean z, String str) {
        Number numberAsNumber;
        Object obj = map.get(str);
        if (obj == null || (numberAsNumber = asNumber(z, str, obj)) == null) {
            return null;
        }
        return Integer.valueOf(numberAsNumber.intValue());
    }

    static String getString(Map<String, Object> map, String str, String str2) {
        Object obj = map.get(str);
        return obj instanceof CharSequence ? obj.toString() : str2;
    }

    static String getString(Map<String, Object> map, String str) {
        return getString(map, str, null);
    }

    static boolean reportErrors(Map<String, Object> map) {
        return "STRICT".equals(getString(map, "icu:impl:errorPolicy"));
    }

    static boolean reportErrors(Map<String, Object> map, Map<String, Object> map2) {
        return reportErrors(map) || reportErrors(map2);
    }

    static Locale getBestLocale(Map<String, Object> map, Locale locale) {
        Locale localeForLanguageTag;
        String string = getString(map, "u:locale");
        if (string != null) {
            try {
                localeForLanguageTag = Locale.forLanguageTag(string.replace('_', Soundex.SILENT_MARKER));
            } catch (Exception unused) {
                if (reportErrors(map)) {
                    throw new IllegalArgumentException("bad-operand: u:locale must be a valid BCP 47 language tag");
                }
                localeForLanguageTag = null;
            }
        } else {
            localeForLanguageTag = null;
        }
        if (localeForLanguageTag == null) {
            return locale == null ? Locale.getDefault() : locale;
        }
        return localeForLanguageTag;
    }

    static Directionality getBestDirectionality(Map<String, Object> map, Locale locale) {
        Directionality directionality = getDirectionality(map);
        return directionality == Directionality.UNKNOWN ? Directionality.of(ULocale.forLocale(locale)) : directionality;
    }

    static Directionality getDirectionality(Map<String, Object> map) {
        String string = getString(map, "u:dir");
        if (string == null) {
            return Directionality.UNKNOWN;
        }
        string.hashCode();
        switch (string) {
            case "ltr":
                return Directionality.LTR;
            case "rtl":
                return Directionality.RTL;
            case "auto":
                return Directionality.AUTO;
            case "inherit":
                return Directionality.INHERIT;
            default:
                return Directionality.UNKNOWN;
        }
    }

    static String getUId(Map<String, Object> map) {
        return getString(map, "u:id");
    }
}
