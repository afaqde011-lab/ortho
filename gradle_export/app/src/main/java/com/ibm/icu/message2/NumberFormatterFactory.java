package com.ibm.icu.message2;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import com.facebook.internal.AnalyticsEvents;
import com.google.android.gms.analytics.ecommerce.ProductAction;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.ibm.icu.math.BigDecimal;
import com.ibm.icu.number.LocalizedNumberFormatter;
import com.ibm.icu.number.Notation;
import com.ibm.icu.number.NumberFormatter;
import com.ibm.icu.number.Precision;
import com.ibm.icu.number.UnlocalizedNumberFormatter;
import com.ibm.icu.text.FormattedValue;
import com.ibm.icu.text.NumberingSystem;
import com.ibm.icu.text.PluralRules;
import com.ibm.icu.util.Currency;
import com.ibm.icu.util.CurrencyAmount;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.regex.Pattern;
import kotlinx.coroutines.DebugKt;
import org.apache.http.client.config.CookieSpecs;

/* JADX INFO: loaded from: classes4.dex */
class NumberFormatterFactory implements FormatterFactory, SelectorFactory {
    private static final Pattern CURRENCY_ISO_CODE = Pattern.compile("^[A-Z][A-Z][A-Z]$", 2);
    private final String kind;

    public NumberFormatterFactory(String str) {
        str.hashCode();
        switch (str) {
            case "number":
            case "math":
            case "currency":
            case "integer":
                break;
            default:
                str = "number";
                break;
        }
        this.kind = str;
    }

    @Override // com.ibm.icu.message2.FormatterFactory
    public Formatter createFormatter(Locale locale, Map<String, Object> map) {
        return new NumberFormatterImpl(locale, map, this.kind);
    }

    @Override // com.ibm.icu.message2.SelectorFactory
    public Selector createSelector(Locale locale, Map<String, Object> map) {
        PluralRules.PluralType pluralType;
        String string = OptUtils.getString(map, "select", "");
        int iHashCode = string.hashCode();
        if (iHashCode == -1206994319) {
            if (string.equals("ordinal")) {
                pluralType = PluralRules.PluralType.ORDINAL;
            }
            return new PluralSelectorImpl(locale, PluralRules.forLocale(locale, pluralType), map, this.kind);
        }
        if (iHashCode == -7612640) {
            string.equals("cardinal");
        }
        pluralType = PluralRules.PluralType.CARDINAL;
        return new PluralSelectorImpl(locale, PluralRules.forLocale(locale, pluralType), map, this.kind);
    }

    static class NumberFormatterImpl implements Formatter {
        private final Map<String, Object> fixedOptions;
        private final LocalizedNumberFormatter icuFormatter;
        private final String kind;
        private final Locale locale;

        NumberFormatterImpl(Locale locale, Map<String, Object> map, String str) {
            Locale bestLocale = OptUtils.getBestLocale(map, locale);
            this.locale = bestLocale;
            this.fixedOptions = new HashMap(map);
            OptUtils.getString(map, "icu:skeleton");
            this.icuFormatter = NumberFormatterFactory.formatterForOptions(bestLocale, map, str);
            this.kind = str;
        }

        LocalizedNumberFormatter getIcuFormatter() {
            return this.icuFormatter;
        }

        @Override // com.ibm.icu.message2.Formatter
        public String formatToString(Object obj, Map<String, Object> map) {
            return format(obj, map).toString();
        }

        @Override // com.ibm.icu.message2.Formatter
        public FormattedPlaceholder format(Object obj, Map<String, Object> map) {
            LocalizedNumberFormatter localizedNumberFormatter;
            FormattedValue plainStringFormattedValue;
            Map<String, Object> map2;
            boolean z = OptUtils.reportErrors(this.fixedOptions) || OptUtils.reportErrors(map);
            HashMap map3 = new HashMap(this.fixedOptions);
            if (map.isEmpty()) {
                localizedNumberFormatter = this.icuFormatter;
            } else {
                map3.putAll(map);
                localizedNumberFormatter = NumberFormatterFactory.formatterForOptions(this.locale, map3, this.kind);
            }
            Integer integer = OptUtils.getInteger(map, z, "icu:offset");
            if (integer == null && (map2 = this.fixedOptions) != null) {
                integer = OptUtils.getInteger(map2, z, "icu:offset");
            }
            if (integer == null) {
                integer = 0;
            }
            Double d = "math".equals(this.kind) ? ResolvedMathOptions.of(this.fixedOptions).operand : null;
            if (this.kind.equals(FirebaseAnalytics.Param.CURRENCY) && NumberFormatterFactory.getCurrency(map3) == null && !(obj instanceof CurrencyAmount)) {
                throw new IllegalArgumentException("bad-option: the `currency` must be an ISO 4217 code.");
            }
            boolean zEquals = this.kind.equals(TypedValues.Custom.S_INT);
            if (obj == null) {
                throw new NullPointerException("Argument to format can't be null");
            }
            if (obj instanceof Double) {
                if (zEquals) {
                    obj = Double.valueOf(Math.floor(((Double) obj).doubleValue()));
                }
                double dDoubleValue = ((Double) obj).doubleValue() - ((double) integer.intValue());
                if (d != null) {
                    dDoubleValue += d.doubleValue();
                }
                plainStringFormattedValue = localizedNumberFormatter.format(dDoubleValue);
            } else if (obj instanceof Long) {
                if (d != null) {
                    plainStringFormattedValue = localizedNumberFormatter.format((((Long) obj).longValue() - ((long) integer.intValue())) + d.doubleValue());
                } else {
                    plainStringFormattedValue = localizedNumberFormatter.format(((Long) obj).longValue() - ((long) integer.intValue()));
                }
            } else if (obj instanceof Integer) {
                if (d != null) {
                    plainStringFormattedValue = localizedNumberFormatter.format(((double) (((Integer) obj).intValue() - integer.intValue())) + d.doubleValue());
                } else {
                    plainStringFormattedValue = localizedNumberFormatter.format(((Integer) obj).intValue() - integer.intValue());
                }
            } else if (obj instanceof BigDecimal) {
                BigDecimal bigDecimal = (BigDecimal) obj;
                if (zEquals) {
                    obj = Long.valueOf(bigDecimal.longValue());
                }
                BigDecimal bigDecimalSubtract = bigDecimal.subtract(BigDecimal.valueOf(integer.intValue()));
                if (d != null) {
                    bigDecimalSubtract = bigDecimalSubtract.add(BigDecimal.valueOf(d.doubleValue()));
                }
                plainStringFormattedValue = localizedNumberFormatter.format(bigDecimalSubtract);
            } else if (obj instanceof Number) {
                if (zEquals) {
                    obj = Double.valueOf(Math.floor(((Number) obj).doubleValue()));
                }
                double dDoubleValue2 = ((Number) obj).doubleValue() - ((double) integer.intValue());
                if (d != null) {
                    dDoubleValue2 += d.doubleValue();
                }
                plainStringFormattedValue = localizedNumberFormatter.format(dDoubleValue2);
            } else if (obj instanceof CurrencyAmount) {
                plainStringFormattedValue = localizedNumberFormatter.format((CurrencyAmount) obj);
            } else {
                String string = Objects.toString(obj);
                Number numberAsNumber = OptUtils.asNumber(z, "argument", string);
                if (numberAsNumber != null) {
                    if (zEquals) {
                        obj = Double.valueOf(Math.floor(numberAsNumber.doubleValue()));
                    }
                    double dDoubleValue3 = numberAsNumber.doubleValue() - ((double) integer.intValue());
                    if (d != null) {
                        dDoubleValue3 += d.doubleValue();
                    }
                    plainStringFormattedValue = localizedNumberFormatter.format(dDoubleValue3);
                } else {
                    plainStringFormattedValue = new PlainStringFormattedValue("{|" + string + "|}");
                }
            }
            return new FormattedPlaceholder(obj, plainStringFormattedValue, OptUtils.getBestDirectionality(map, this.locale), false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class PluralSelectorImpl implements Selector {
        private static final String NO_MATCH = "�NO_MATCH\ufffe";
        private final Map<String, Object> fixedOptions;
        private final LocalizedNumberFormatter icuFormatter;
        private final String kind;
        private final PluralRules rules;

        private PluralSelectorImpl(Locale locale, PluralRules pluralRules, Map<String, Object> map, String str) {
            this.rules = pluralRules;
            this.fixedOptions = map;
            this.icuFormatter = NumberFormatterFactory.formatterForOptions(locale, map, str);
            this.kind = str;
        }

        @Override // com.ibm.icu.message2.Selector
        public List<String> matches(Object obj, List<String> list, Map<String, Object> map) {
            ArrayList arrayList = new ArrayList();
            if (obj == null) {
                return arrayList;
            }
            for (String str : list) {
                if (matches(obj, str, map)) {
                    arrayList.add(str);
                } else {
                    arrayList.add(NO_MATCH);
                }
            }
            arrayList.sort(new Comparator() { // from class: com.ibm.icu.message2.NumberFormatterFactory$PluralSelectorImpl$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj2, Object obj3) {
                    return NumberFormatterFactory.PluralSelectorImpl.pluralComparator((String) obj2, (String) obj3);
                }
            });
            return arrayList;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static int pluralComparator(String str, String str2) {
            if (str.equals(str2)) {
                return 0;
            }
            if (NO_MATCH.equals(str)) {
                return 1;
            }
            if (NO_MATCH.equals(str2)) {
                return -1;
            }
            if (MFDataModel.CatchallKey.isCatchAll(str)) {
                return 1;
            }
            if (MFDataModel.CatchallKey.isCatchAll(str2) || OptUtils.asNumber(str) != null) {
                return -1;
            }
            if (OptUtils.asNumber(str2) != null) {
                return 1;
            }
            return str.compareTo(str2);
        }

        private boolean matches(Object obj, String str, Map<String, Object> map) {
            Map<String, Object> map2;
            if (MFDataModel.CatchallKey.isCatchAll(str)) {
                return true;
            }
            boolean zReportErrors = OptUtils.reportErrors(this.fixedOptions);
            Integer integer = OptUtils.getInteger(map, zReportErrors, "icu:offset");
            if (integer == null && (map2 = this.fixedOptions) != null) {
                integer = OptUtils.getInteger(map2, zReportErrors, "icu:offset");
            }
            if (integer == null) {
                integer = 0;
            }
            Double.valueOf(Double.MIN_VALUE);
            if (obj instanceof FormattedPlaceholder) {
                obj = ((FormattedPlaceholder) obj).getInput();
            }
            if (obj instanceof Number) {
                Number numberValueOf = Double.valueOf(((Number) obj).doubleValue());
                if (TypedValues.Custom.S_INT.equals(this.kind)) {
                    numberValueOf = Long.valueOf(numberValueOf.longValue());
                }
                Number numberAsNumber = OptUtils.asNumber(str);
                if (numberAsNumber != null && numberValueOf.doubleValue() == numberAsNumber.doubleValue()) {
                    return true;
                }
                String strSelect = this.rules.select(this.icuFormatter.format(numberValueOf.doubleValue() - ((double) integer.intValue())));
                if (strSelect.equals("other")) {
                    strSelect = "<<::CatchallKey::>>";
                }
                return strSelect.equals(str);
            }
            if (obj instanceof CharSequence) {
                return obj.equals(str);
            }
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static LocalizedNumberFormatter formatterForOptions(Locale locale, Map<String, Object> map, String str) {
        byte b;
        NumberFormatter.SignDisplay signDisplay;
        byte b2;
        NumberFormatter.GroupingStrategy groupingStrategy;
        NumberFormatter.UnitWidth unitWidth;
        byte b3;
        Notation notationScientific;
        boolean zReportErrors = OptUtils.reportErrors(map);
        String string = OptUtils.getString(map, "icu:skeleton");
        if (string != null) {
            return NumberFormatter.forSkeleton(string).locale(locale);
        }
        UnlocalizedNumberFormatter unlocalizedNumberFormatterWith = NumberFormatter.with();
        if ("number".equals(str)) {
            switch (OptUtils.getString(map, "notation", CookieSpecs.STANDARD)) {
                case "compact":
                    b3 = 2;
                    break;
                case "standard":
                    b3 = 3;
                    break;
                case "scientific":
                    b3 = 0;
                    break;
                case "engineering":
                    b3 = 1;
                    break;
                default:
                    b3 = -1;
                    break;
            }
            if (b3 == 0) {
                notationScientific = Notation.scientific();
            } else if (b3 == 1) {
                notationScientific = Notation.engineering();
            } else if (b3 == 2) {
                String string2 = OptUtils.getString(map, "compactDisplay", "short");
                int iHashCode = string2.hashCode();
                if (iHashCode != 3327612) {
                    if (iHashCode == 109413500) {
                        string2.equals("short");
                    }
                } else if (string2.equals("long")) {
                    notationScientific = Notation.compactLong();
                }
                notationScientific = Notation.compactShort();
            } else {
                notationScientific = Notation.simple();
            }
            unlocalizedNumberFormatterWith = unlocalizedNumberFormatterWith.notation(notationScientific);
            OptUtils.getString(map, AnalyticsEvents.PARAMETER_LIKE_VIEW_STYLE, "decimal");
            Integer integer = OptUtils.getInteger(map, zReportErrors, "minimumFractionDigits");
            if (integer != null) {
                unlocalizedNumberFormatterWith = unlocalizedNumberFormatterWith.precision(Precision.minFraction(integer.intValue()));
            }
            Integer integer2 = OptUtils.getInteger(map, zReportErrors, "maximumFractionDigits");
            if (integer2 != null) {
                unlocalizedNumberFormatterWith = unlocalizedNumberFormatterWith.precision(Precision.maxFraction(integer2.intValue()));
            }
            Integer integer3 = OptUtils.getInteger(map, zReportErrors, "minimumSignificantDigits");
            if (integer3 != null) {
                unlocalizedNumberFormatterWith = unlocalizedNumberFormatterWith.precision(Precision.minSignificantDigits(integer3.intValue()));
            }
        }
        String string3 = OptUtils.getString(map, "numberingSystem", "");
        if (!string3.isEmpty()) {
            unlocalizedNumberFormatterWith = unlocalizedNumberFormatterWith.symbols(NumberingSystem.getInstanceByName(string3.toLowerCase(Locale.US)));
        }
        OptUtils.getInteger(map, zReportErrors, "minimumIntegerDigits");
        Integer integer4 = OptUtils.getInteger(map, zReportErrors, "maximumSignificantDigits");
        if (integer4 != null) {
            unlocalizedNumberFormatterWith = unlocalizedNumberFormatterWith.precision(Precision.maxSignificantDigits(integer4.intValue()));
        }
        switch (OptUtils.getString(map, "signDisplay", DebugKt.DEBUG_PROPERTY_VALUE_AUTO)) {
            case "always":
                b = 0;
                break;
            case "exceptZero":
                b = 1;
                break;
            case "auto":
                b = 4;
                break;
            case "never":
                b = 3;
                break;
            case "negative":
                b = 2;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            signDisplay = NumberFormatter.SignDisplay.ALWAYS;
        } else if (b == 1) {
            signDisplay = NumberFormatter.SignDisplay.EXCEPT_ZERO;
        } else if (b == 2) {
            signDisplay = NumberFormatter.SignDisplay.NEGATIVE;
        } else if (b == 3) {
            signDisplay = NumberFormatter.SignDisplay.NEVER;
        } else {
            signDisplay = NumberFormatter.SignDisplay.AUTO;
        }
        UnlocalizedNumberFormatter unlocalizedNumberFormatterSign = unlocalizedNumberFormatterWith.sign(signDisplay);
        switch (OptUtils.getString(map, "useGrouping", DebugKt.DEBUG_PROPERTY_VALUE_AUTO)) {
            case "always":
                b2 = 0;
                break;
            case "auto":
                b2 = 3;
                break;
            case "min2":
                b2 = 2;
                break;
            case "never":
                b2 = 1;
                break;
            default:
                b2 = -1;
                break;
        }
        if (b2 == 0) {
            groupingStrategy = NumberFormatter.GroupingStrategy.ON_ALIGNED;
        } else if (b2 == 1) {
            groupingStrategy = NumberFormatter.GroupingStrategy.OFF;
        } else if (b2 == 2) {
            groupingStrategy = NumberFormatter.GroupingStrategy.MIN2;
        } else {
            groupingStrategy = NumberFormatter.GroupingStrategy.AUTO;
        }
        UnlocalizedNumberFormatter unlocalizedNumberFormatterGrouping = unlocalizedNumberFormatterSign.grouping(groupingStrategy);
        if (str.equals(TypedValues.Custom.S_INT)) {
            unlocalizedNumberFormatterGrouping = unlocalizedNumberFormatterGrouping.precision(Precision.integer());
        }
        if (str.equals(FirebaseAnalytics.Param.CURRENCY)) {
            String currency = getCurrency(map);
            if (currency != null) {
                unlocalizedNumberFormatterGrouping = unlocalizedNumberFormatterGrouping.unit(Currency.getInstance(currency));
            }
            String string4 = OptUtils.getString(map, "currencySign", CookieSpecs.STANDARD);
            int iHashCode2 = string4.hashCode();
            if (iHashCode2 == -803323243) {
                string4.equals("accounting");
            } else if (iHashCode2 == 1312628413) {
                string4.equals(CookieSpecs.STANDARD);
            }
            String string5 = OptUtils.getString(map, "currencyDisplay", "symbol");
            string5.hashCode();
            switch (string5) {
                case "narrowSymbol":
                    unitWidth = NumberFormatter.UnitWidth.NARROW;
                    break;
                case "symbol":
                    unitWidth = NumberFormatter.UnitWidth.SHORT;
                    break;
                case "formalSymbol":
                    unitWidth = NumberFormatter.UnitWidth.FORMAL;
                    break;
                case "code":
                    unitWidth = NumberFormatter.UnitWidth.ISO_CODE;
                    break;
                case "name":
                    unitWidth = NumberFormatter.UnitWidth.FULL_NAME;
                    break;
                case "never":
                    unitWidth = NumberFormatter.UnitWidth.HIDDEN;
                    break;
                default:
                    unitWidth = NumberFormatter.UnitWidth.SHORT;
                    break;
            }
            unlocalizedNumberFormatterGrouping = unlocalizedNumberFormatterGrouping.unitWidth(unitWidth);
        }
        return unlocalizedNumberFormatterGrouping.locale(locale);
    }

    static String getCurrency(Map<String, Object> map) {
        String string = OptUtils.getString(map, FirebaseAnalytics.Param.CURRENCY, null);
        if (string != null) {
            if (CURRENCY_ISO_CODE.matcher(string).find()) {
                return string;
            }
            if (OptUtils.reportErrors(map)) {
                throw new IllegalArgumentException("bad-option: the `currency` must be an ISO 4217 code.");
            }
        }
        return null;
    }

    private static class ResolvedMathOptions {
        final Double operand;
        final boolean reportErrors;

        ResolvedMathOptions(Double d, boolean z) {
            this.operand = d;
            this.reportErrors = z;
        }

        static ResolvedMathOptions of(Map<String, Object> map) {
            Double dValueOf;
            boolean zReportErrors = OptUtils.reportErrors(map);
            String string = OptUtils.getString(map, ProductAction.ACTION_ADD, null);
            String string2 = OptUtils.getString(map, "subtract");
            if (string == null) {
                if (string2 == null) {
                    throw new IllegalArgumentException("bad-option: :math function needs an `add` or `subtract` option.");
                }
                dValueOf = Double.valueOf(-OptUtils.asNumber(zReportErrors, "subtract", string2).doubleValue());
            } else if (string2 == null) {
                dValueOf = Double.valueOf(OptUtils.asNumber(zReportErrors, ProductAction.ACTION_ADD, string).doubleValue());
            } else {
                throw new IllegalArgumentException("bad-option: :math function can't have both `add` and `subtract` options.");
            }
            return new ResolvedMathOptions(dValueOf, zReportErrors);
        }
    }
}
