package com.ibm.icu.number;

import com.google.firebase.analytics.FirebaseAnalytics;
import com.ibm.icu.impl.FormattedStringBuilder;
import com.ibm.icu.impl.IllegalIcuArgumentException;
import com.ibm.icu.impl.StandardPlural;
import com.ibm.icu.impl.number.AffixPatternProvider;
import com.ibm.icu.impl.number.CompactData;
import com.ibm.icu.impl.number.ConstantAffixModifier;
import com.ibm.icu.impl.number.DecimalQuantity;
import com.ibm.icu.impl.number.DecimalQuantity_DualStorageBCD;
import com.ibm.icu.impl.number.Grouper;
import com.ibm.icu.impl.number.LongNameHandler;
import com.ibm.icu.impl.number.LongNameMultiplexer;
import com.ibm.icu.impl.number.MacroProps;
import com.ibm.icu.impl.number.MicroProps;
import com.ibm.icu.impl.number.MicroPropsGenerator;
import com.ibm.icu.impl.number.MixedUnitLongNameHandler;
import com.ibm.icu.impl.number.MultiplierFormatHandler;
import com.ibm.icu.impl.number.MutablePatternModifier;
import com.ibm.icu.impl.number.Padder;
import com.ibm.icu.impl.number.PatternStringParser;
import com.ibm.icu.impl.number.RoundingUtils;
import com.ibm.icu.impl.number.UnitConversionHandler;
import com.ibm.icu.impl.number.UsagePrefsHandler;
import com.ibm.icu.text.DecimalFormatSymbols;
import com.ibm.icu.text.NumberFormat;
import com.ibm.icu.text.NumberingSystem;
import com.ibm.icu.text.PluralRules;
import com.ibm.icu.util.Currency;
import com.ibm.icu.util.MeasureUnit;

/* JADX INFO: loaded from: classes4.dex */
class NumberFormatterImpl {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final Currency DEFAULT_CURRENCY = Currency.getInstance("XXX");
    final MicroPropsGenerator microPropsGenerator;
    final MicroProps micros;

    private static boolean unitIsBaseUnit(MeasureUnit measureUnit) {
        return measureUnit == null;
    }

    public NumberFormatterImpl(MacroProps macroProps) {
        MicroProps microProps = new MicroProps(true);
        this.micros = microProps;
        this.microPropsGenerator = macrosToMicroGenerator(macroProps, microProps, true);
    }

    public static MicroProps formatStatic(MacroProps macroProps, DecimalQuantity decimalQuantity, FormattedStringBuilder formattedStringBuilder) {
        MicroProps microPropsPreProcessUnsafe = preProcessUnsafe(macroProps, decimalQuantity);
        writeAffixes(microPropsPreProcessUnsafe, formattedStringBuilder, 0, writeNumber(microPropsPreProcessUnsafe, decimalQuantity, formattedStringBuilder, 0));
        return microPropsPreProcessUnsafe;
    }

    public static int getPrefixSuffixStatic(MacroProps macroProps, byte b, StandardPlural standardPlural, FormattedStringBuilder formattedStringBuilder) {
        return getPrefixSuffixImpl(macrosToMicroGenerator(macroProps, new MicroProps(false), false), b, formattedStringBuilder);
    }

    public MicroProps format(DecimalQuantity decimalQuantity, FormattedStringBuilder formattedStringBuilder) {
        MicroProps microPropsPreProcess = preProcess(decimalQuantity);
        writeAffixes(microPropsPreProcess, formattedStringBuilder, 0, writeNumber(microPropsPreProcess, decimalQuantity, formattedStringBuilder, 0));
        return microPropsPreProcess;
    }

    public MicroProps preProcess(DecimalQuantity decimalQuantity) {
        MicroProps microPropsProcessQuantity = this.microPropsGenerator.processQuantity(decimalQuantity);
        if (microPropsProcessQuantity.integerWidth.maxInt == -1) {
            decimalQuantity.setMinInteger(microPropsProcessQuantity.integerWidth.minInt);
            return microPropsProcessQuantity;
        }
        decimalQuantity.setMinInteger(microPropsProcessQuantity.integerWidth.minInt);
        decimalQuantity.applyMaxInteger(microPropsProcessQuantity.integerWidth.maxInt);
        return microPropsProcessQuantity;
    }

    private static MicroProps preProcessUnsafe(MacroProps macroProps, DecimalQuantity decimalQuantity) {
        MicroProps microPropsProcessQuantity = macrosToMicroGenerator(macroProps, new MicroProps(false), false).processQuantity(decimalQuantity);
        if (microPropsProcessQuantity.integerWidth.maxInt == -1) {
            decimalQuantity.setMinInteger(microPropsProcessQuantity.integerWidth.minInt);
            return microPropsProcessQuantity;
        }
        decimalQuantity.setMinInteger(microPropsProcessQuantity.integerWidth.minInt);
        decimalQuantity.applyMaxInteger(microPropsProcessQuantity.integerWidth.maxInt);
        return microPropsProcessQuantity;
    }

    public int getPrefixSuffix(byte b, StandardPlural standardPlural, FormattedStringBuilder formattedStringBuilder) {
        return getPrefixSuffixImpl(this.microPropsGenerator, b, formattedStringBuilder);
    }

    private static int getPrefixSuffixImpl(MicroPropsGenerator microPropsGenerator, byte b, FormattedStringBuilder formattedStringBuilder) {
        DecimalQuantity_DualStorageBCD decimalQuantity_DualStorageBCD = new DecimalQuantity_DualStorageBCD(0);
        if (b < 0) {
            decimalQuantity_DualStorageBCD.negate();
        }
        MicroProps microPropsProcessQuantity = microPropsGenerator.processQuantity(decimalQuantity_DualStorageBCD);
        microPropsProcessQuantity.modMiddle.apply(formattedStringBuilder, 0, 0);
        return microPropsProcessQuantity.modMiddle.getPrefixLength();
    }

    public MicroProps getRawMicroProps() {
        return this.micros;
    }

    private static boolean unitIsCurrency(MeasureUnit measureUnit) {
        return measureUnit != null && FirebaseAnalytics.Param.CURRENCY.equals(measureUnit.getType());
    }

    private static boolean unitIsPercent(MeasureUnit measureUnit) {
        return measureUnit != null && "percent".equals(measureUnit.getSubtype());
    }

    private static boolean unitIsPermille(MeasureUnit measureUnit) {
        return measureUnit != null && "permille".equals(measureUnit.getSubtype());
    }

    /* JADX WARN: Code duplicated, block: B:127:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:53:0x00c7  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private static MicroPropsGenerator macrosToMicroGenerator(MacroProps macroProps, MicroProps microProps, boolean z) {
        NumberingSystem numberingSystem;
        MicroPropsGenerator unitConversionHandler;
        UsagePrefsHandler usagePrefsHandler;
        MutablePatternModifier.ImmutablePatternModifier immutablePatternModifier;
        MicroPropsGenerator microPropsGeneratorForCurrencyLongNames;
        MutablePatternModifier mutablePatternModifier;
        MicroPropsGenerator microPropsGeneratorForMeasureUnit;
        int i;
        boolean zUnitIsCurrency = unitIsCurrency(macroProps.unit);
        boolean zUnitIsBaseUnit = unitIsBaseUnit(macroProps.unit);
        boolean zUnitIsPercent = unitIsPercent(macroProps.unit);
        boolean zUnitIsPermille = unitIsPermille(macroProps.unit);
        boolean z2 = macroProps.notation instanceof CompactNotation;
        boolean z3 = macroProps.sign == NumberFormatter.SignDisplay.ACCOUNTING || macroProps.sign == NumberFormatter.SignDisplay.ACCOUNTING_ALWAYS || macroProps.sign == NumberFormatter.SignDisplay.ACCOUNTING_EXCEPT_ZERO || macroProps.sign == NumberFormatter.SignDisplay.ACCOUNTING_NEGATIVE;
        Currency currency = zUnitIsCurrency ? (Currency) macroProps.unit : DEFAULT_CURRENCY;
        NumberFormatter.UnitWidth unitWidth = NumberFormatter.UnitWidth.SHORT;
        if (macroProps.unitWidth != null) {
            unitWidth = macroProps.unitWidth;
        }
        NumberFormatter.UnitWidth unitWidth2 = unitWidth;
        boolean z4 = (zUnitIsCurrency || zUnitIsBaseUnit || (unitWidth2 != NumberFormatter.UnitWidth.FULL_NAME && ((zUnitIsPercent || zUnitIsPermille) && !z2))) ? false : true;
        boolean z5 = z4 && macroProps.unit.getType() == null && macroProps.unit.getComplexity() == MeasureUnit.Complexity.MIXED;
        PluralRules pluralRulesForLocale = macroProps.rules;
        if (macroProps.symbols instanceof NumberingSystem) {
            numberingSystem = (NumberingSystem) macroProps.symbols;
        } else {
            numberingSystem = NumberingSystem.getInstance(macroProps.loc);
        }
        microProps.nsName = numberingSystem.getName();
        microProps.gender = "";
        if (macroProps.symbols instanceof DecimalFormatSymbols) {
            microProps.symbols = (DecimalFormatSymbols) macroProps.symbols;
        } else {
            microProps.symbols = DecimalFormatSymbols.forNumberingSystem(macroProps.loc, numberingSystem);
            if (zUnitIsCurrency) {
                microProps.symbols.setCurrency(currency);
            }
        }
        String currencyPattern = (!zUnitIsCurrency || microProps.symbols.getCurrencyPattern() == null) ? null : microProps.symbols.getCurrencyPattern();
        if (currencyPattern == null) {
            if (z4) {
                i = 0;
            } else if (zUnitIsPercent || zUnitIsPermille) {
                i = 2;
            } else if (!zUnitIsCurrency || unitWidth2 == NumberFormatter.UnitWidth.FULL_NAME) {
                i = 0;
            } else {
                i = z3 ? 7 : 1;
            }
            currencyPattern = NumberFormat.getPatternForStyleAndNumberingSystem(macroProps.loc, microProps.nsName, i);
        }
        PatternStringParser.ParsedPatternInfo toPatternInfo = PatternStringParser.parseToPatternInfo(currencyPattern);
        if (macroProps.usage == null) {
            unitConversionHandler = z5 ? new UnitConversionHandler(macroProps.unit, microProps) : microProps;
            usagePrefsHandler = 0;
        } else {
            if (!z4) {
                throw new IllegalIcuArgumentException("We only support \"usage\" when the input unit is specified, and is a CLDR Unit.");
            }
            unitConversionHandler = new UsagePrefsHandler(macroProps.loc, macroProps.unit, macroProps.usage, microProps);
            usagePrefsHandler = unitConversionHandler;
        }
        if (macroProps.scale != null) {
            unitConversionHandler = new MultiplierFormatHandler(macroProps.scale, unitConversionHandler);
        }
        if (macroProps.precision != null) {
            microProps.rounder = macroProps.precision;
        } else if (z2) {
            microProps.rounder = Precision.COMPACT_STRATEGY;
        } else if (zUnitIsCurrency) {
            microProps.rounder = Precision.MONETARY_STANDARD;
        } else if (macroProps.usage != null) {
            microProps.rounder = Precision.BOGUS_PRECISION;
        } else {
            microProps.rounder = Precision.DEFAULT_MAX_FRAC_6;
        }
        if (macroProps.roundingMode != null) {
            microProps.rounder = microProps.rounder.withMode(RoundingUtils.mathContextUnlimited(macroProps.roundingMode));
        }
        microProps.rounder = microProps.rounder.withLocaleData(currency);
        if (macroProps.grouping instanceof Grouper) {
            microProps.grouping = (Grouper) macroProps.grouping;
        } else if (macroProps.grouping instanceof NumberFormatter.GroupingStrategy) {
            microProps.grouping = Grouper.forStrategy((NumberFormatter.GroupingStrategy) macroProps.grouping);
        } else if (z2) {
            microProps.grouping = Grouper.forStrategy(NumberFormatter.GroupingStrategy.MIN2);
        } else {
            microProps.grouping = Grouper.forStrategy(NumberFormatter.GroupingStrategy.AUTO);
        }
        microProps.grouping = microProps.grouping.withLocaleData(macroProps.loc, toPatternInfo);
        if (macroProps.padder != null) {
            microProps.padding = macroProps.padder;
        } else {
            microProps.padding = Padder.NONE;
        }
        if (macroProps.integerWidth != null) {
            microProps.integerWidth = macroProps.integerWidth;
        } else {
            microProps.integerWidth = IntegerWidth.DEFAULT;
        }
        if (macroProps.sign != null) {
            microProps.sign = macroProps.sign;
        } else {
            microProps.sign = NumberFormatter.SignDisplay.AUTO;
        }
        if (macroProps.decimal != null) {
            microProps.decimal = macroProps.decimal;
        } else {
            microProps.decimal = NumberFormatter.DecimalSeparatorDisplay.AUTO;
        }
        microProps.useCurrency = zUnitIsCurrency;
        if (macroProps.notation instanceof ScientificNotation) {
            unitConversionHandler = ((ScientificNotation) macroProps.notation).withLocaleData(microProps.symbols, z, unitConversionHandler);
        } else {
            microProps.modInner = ConstantAffixModifier.EMPTY;
        }
        MicroPropsGenerator microPropsGenerator = unitConversionHandler;
        MutablePatternModifier mutablePatternModifier2 = new MutablePatternModifier(false);
        AffixPatternProvider affixPatternProvider = toPatternInfo;
        if (macroProps.affixProvider != null) {
            if (z2) {
                affixPatternProvider = toPatternInfo;
                if (zUnitIsCurrency == macroProps.affixProvider.hasCurrencySign()) {
                    affixPatternProvider = macroProps.affixProvider;
                }
            } else {
                affixPatternProvider = macroProps.affixProvider;
            }
        }
        mutablePatternModifier2.setPatternInfo(affixPatternProvider, null);
        mutablePatternModifier2.setPatternAttributes(microProps.sign, zUnitIsPermille, macroProps.approximately != null ? macroProps.approximately.booleanValue() : false);
        if (mutablePatternModifier2.needsPlurals()) {
            if (pluralRulesForLocale == null) {
                pluralRulesForLocale = PluralRules.forLocale(macroProps.loc);
            }
            mutablePatternModifier2.setSymbols(microProps.symbols, currency, unitWidth2, pluralRulesForLocale);
            immutablePatternModifier = null;
        } else {
            immutablePatternModifier = null;
            mutablePatternModifier2.setSymbols(microProps.symbols, currency, unitWidth2, null);
        }
        MutablePatternModifier.ImmutablePatternModifier immutablePatternModifierCreateImmutable = z ? mutablePatternModifier2.createImmutable() : immutablePatternModifier;
        if (affixPatternProvider.currencyAsDecimal()) {
            microProps.currencyAsDecimal = mutablePatternModifier2.getCurrencySymbolForUnitWidth();
        }
        if (z4) {
            String str = macroProps.unitDisplayCase != null ? macroProps.unitDisplayCase : immutablePatternModifier;
            if (pluralRulesForLocale == null) {
                pluralRulesForLocale = PluralRules.forLocale(macroProps.loc);
            }
            PluralRules pluralRules = pluralRulesForLocale;
            PluralRules pluralRulesForLocale2 = macroProps.rules != null ? macroProps.rules : PluralRules.forLocale(macroProps.loc);
            if (macroProps.usage != null) {
                microPropsGeneratorForMeasureUnit = LongNameMultiplexer.forMeasureUnits(macroProps.loc, usagePrefsHandler.getOutputUnits(), unitWidth2, str, pluralRulesForLocale2, microPropsGenerator);
            } else if (z5) {
                microPropsGeneratorForMeasureUnit = MixedUnitLongNameHandler.forMeasureUnit(macroProps.loc, macroProps.unit, unitWidth2, str, pluralRulesForLocale2, microPropsGenerator);
            } else {
                MeasureUnit measureUnitProduct = macroProps.unit;
                if (macroProps.perUnit != null) {
                    measureUnitProduct = measureUnitProduct.product(macroProps.perUnit.reciprocal());
                    if (measureUnitProduct.getType() == null && (macroProps.unit.getType() == null || macroProps.perUnit.getType() == null)) {
                        throw new UnsupportedOperationException("perUnit() can only be used if unit and perUnit are both built-ins, or the combination is a built-in");
                    }
                }
                microPropsGeneratorForMeasureUnit = LongNameHandler.forMeasureUnit(macroProps.loc, measureUnitProduct, unitWidth2, str, pluralRulesForLocale2, microPropsGenerator);
            }
            microPropsGeneratorForCurrencyLongNames = microPropsGeneratorForMeasureUnit;
            pluralRulesForLocale = pluralRules;
        } else if (zUnitIsCurrency && unitWidth2 == NumberFormatter.UnitWidth.FULL_NAME) {
            if (pluralRulesForLocale == null) {
                pluralRulesForLocale = PluralRules.forLocale(macroProps.loc);
            }
            microPropsGeneratorForCurrencyLongNames = LongNameHandler.forCurrencyLongNames(macroProps.loc, currency, pluralRulesForLocale, microPropsGenerator);
        } else {
            microProps.modOuter = ConstantAffixModifier.EMPTY;
            microPropsGeneratorForCurrencyLongNames = microPropsGenerator;
        }
        if (z2) {
            if (pluralRulesForLocale == null) {
                pluralRulesForLocale = PluralRules.forLocale(macroProps.loc);
            }
            MutablePatternModifier mutablePatternModifier3 = mutablePatternModifier2;
            microPropsGeneratorForCurrencyLongNames = ((CompactNotation) macroProps.notation).withLocaleData(macroProps.loc, microProps.nsName, (!(macroProps.unit instanceof Currency) || macroProps.unitWidth == NumberFormatter.UnitWidth.FULL_NAME) ? CompactData.CompactType.DECIMAL : CompactData.CompactType.CURRENCY, pluralRulesForLocale, mutablePatternModifier3, z, microPropsGeneratorForCurrencyLongNames);
            mutablePatternModifier = mutablePatternModifier3;
        } else {
            mutablePatternModifier = mutablePatternModifier2;
        }
        MicroPropsGenerator microPropsGenerator2 = microPropsGeneratorForCurrencyLongNames;
        if (z) {
            return immutablePatternModifierCreateImmutable.addToChain(microPropsGenerator2);
        }
        return mutablePatternModifier.addToChain(microPropsGenerator2);
    }

    public static int writeAffixes(MicroProps microProps, FormattedStringBuilder formattedStringBuilder, int i, int i2) {
        int iApply = microProps.modInner.apply(formattedStringBuilder, i, i2);
        if (microProps.padding.isValid()) {
            microProps.padding.padAndApply(microProps.modMiddle, microProps.modOuter, formattedStringBuilder, i, i2 + iApply);
            return iApply;
        }
        int iApply2 = iApply + microProps.modMiddle.apply(formattedStringBuilder, i, i2 + iApply);
        return iApply2 + microProps.modOuter.apply(formattedStringBuilder, i, i2 + iApply2);
    }

    public static int writeNumber(MicroProps microProps, DecimalQuantity decimalQuantity, FormattedStringBuilder formattedStringBuilder, int i) {
        int iInsert;
        int iInsert2;
        if (decimalQuantity.isInfinite()) {
            return formattedStringBuilder.insert(i, microProps.symbols.getInfinity(), NumberFormat.Field.INTEGER);
        }
        if (decimalQuantity.isNaN()) {
            return formattedStringBuilder.insert(i, microProps.symbols.getNaN(), NumberFormat.Field.INTEGER);
        }
        int iWriteIntegerDigits = writeIntegerDigits(microProps, decimalQuantity, formattedStringBuilder, i);
        if (decimalQuantity.getLowerDisplayMagnitude() < 0 || microProps.decimal == NumberFormatter.DecimalSeparatorDisplay.ALWAYS) {
            if (microProps.currencyAsDecimal != null) {
                iInsert = formattedStringBuilder.insert(iWriteIntegerDigits + i, microProps.currencyAsDecimal, NumberFormat.Field.CURRENCY);
            } else if (microProps.useCurrency) {
                iInsert = formattedStringBuilder.insert(iWriteIntegerDigits + i, microProps.symbols.getMonetaryDecimalSeparatorString(), NumberFormat.Field.DECIMAL_SEPARATOR);
            } else {
                iInsert = formattedStringBuilder.insert(iWriteIntegerDigits + i, microProps.symbols.getDecimalSeparatorString(), NumberFormat.Field.DECIMAL_SEPARATOR);
            }
            iWriteIntegerDigits += iInsert;
        }
        int iWriteFractionDigits = iWriteIntegerDigits + writeFractionDigits(microProps, decimalQuantity, formattedStringBuilder, iWriteIntegerDigits + i);
        if (iWriteFractionDigits != 0) {
            return iWriteFractionDigits;
        }
        if (microProps.symbols.getCodePointZero() != -1) {
            iInsert2 = formattedStringBuilder.insertCodePoint(i, microProps.symbols.getCodePointZero(), NumberFormat.Field.INTEGER);
        } else {
            iInsert2 = formattedStringBuilder.insert(i, microProps.symbols.getDigitStringsLocal()[0], NumberFormat.Field.INTEGER);
        }
        return iWriteFractionDigits + iInsert2;
    }

    private static int writeIntegerDigits(MicroProps microProps, DecimalQuantity decimalQuantity, FormattedStringBuilder formattedStringBuilder, int i) {
        int iInsert;
        String groupingSeparatorString;
        int upperDisplayMagnitude = decimalQuantity.getUpperDisplayMagnitude() + 1;
        int iInsert2 = 0;
        for (int i2 = 0; i2 < upperDisplayMagnitude; i2++) {
            if (microProps.grouping.groupAtPosition(i2, decimalQuantity)) {
                if (microProps.useCurrency) {
                    groupingSeparatorString = microProps.symbols.getMonetaryGroupingSeparatorString();
                } else {
                    groupingSeparatorString = microProps.symbols.getGroupingSeparatorString();
                }
                iInsert2 += formattedStringBuilder.insert(i, groupingSeparatorString, NumberFormat.Field.GROUPING_SEPARATOR);
            }
            byte digit = decimalQuantity.getDigit(i2);
            if (microProps.symbols.getCodePointZero() != -1) {
                iInsert = formattedStringBuilder.insertCodePoint(i, microProps.symbols.getCodePointZero() + digit, NumberFormat.Field.INTEGER);
            } else {
                iInsert = formattedStringBuilder.insert(i, microProps.symbols.getDigitStringsLocal()[digit], NumberFormat.Field.INTEGER);
            }
            iInsert2 += iInsert;
        }
        return iInsert2;
    }

    private static int writeFractionDigits(MicroProps microProps, DecimalQuantity decimalQuantity, FormattedStringBuilder formattedStringBuilder, int i) {
        int iInsert;
        int i2 = -decimalQuantity.getLowerDisplayMagnitude();
        int i3 = 0;
        for (int i4 = 0; i4 < i2; i4++) {
            byte digit = decimalQuantity.getDigit((-i4) - 1);
            if (microProps.symbols.getCodePointZero() != -1) {
                iInsert = formattedStringBuilder.insertCodePoint(i3 + i, microProps.symbols.getCodePointZero() + digit, NumberFormat.Field.FRACTION);
            } else {
                iInsert = formattedStringBuilder.insert(i3 + i, microProps.symbols.getDigitStringsLocal()[digit], NumberFormat.Field.FRACTION);
            }
            i3 += iInsert;
        }
        return i3;
    }
}
