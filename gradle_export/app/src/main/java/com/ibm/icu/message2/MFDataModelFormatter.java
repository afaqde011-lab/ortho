package com.ibm.icu.message2;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.huawei.hms.framework.common.hianalytics.CrashHianalyticsData;
import com.ibm.icu.text.UnicodeSet$$ExternalSyntheticApiModelOutline0;
import com.ibm.icu.util.Calendar;
import com.ibm.icu.util.CurrencyAmount;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
class MFDataModelFormatter {
    private static final MFFunctionRegistry EMPTY_REGISTY = MFFunctionRegistry.builder().build();
    private static final char FSI = 8296;
    private static final char LRI = 8294;
    private static final char PDI = 8297;
    private static final char RLI = 8295;
    private final MessageFormatter.BidiIsolation bidiIsolation;
    private final MFFunctionRegistry customFunctions;

    /* JADX INFO: renamed from: dm, reason: collision with root package name */
    private final MFDataModel.Message f88dm;
    private final MessageFormatter.ErrorHandlingBehavior errorHandlingBehavior;
    private final Locale locale;
    private final MFFunctionRegistry standardFunctions;

    MFDataModelFormatter(MFDataModel.Message message, Locale locale, MessageFormatter.ErrorHandlingBehavior errorHandlingBehavior, MessageFormatter.BidiIsolation bidiIsolation, MFFunctionRegistry mFFunctionRegistry) {
        this.locale = locale;
        this.errorHandlingBehavior = errorHandlingBehavior == null ? MessageFormatter.ErrorHandlingBehavior.BEST_EFFORT : errorHandlingBehavior;
        this.bidiIsolation = bidiIsolation == null ? MessageFormatter.BidiIsolation.NONE : bidiIsolation;
        this.f88dm = message;
        this.customFunctions = mFFunctionRegistry == null ? EMPTY_REGISTY : mFFunctionRegistry;
        this.standardFunctions = MFFunctionRegistry.builder().setFormatter("datetime", new DateTimeFormatterFactory("datetime")).setFormatter("date", new DateTimeFormatterFactory("date")).setFormatter(CrashHianalyticsData.TIME, new DateTimeFormatterFactory(CrashHianalyticsData.TIME)).setDefaultFormatterNameForType(Date.class, "datetime").setDefaultFormatterNameForType(Calendar.class, "datetime").setDefaultFormatterNameForType(java.util.Calendar.class, "datetime").setDefaultFormatterNameForType(UnicodeSet$$ExternalSyntheticApiModelOutline0.m(), "datetime").setFormatter("number", new NumberFormatterFactory("number")).setFormatter(TypedValues.Custom.S_INT, new NumberFormatterFactory(TypedValues.Custom.S_INT)).setFormatter(FirebaseAnalytics.Param.CURRENCY, new NumberFormatterFactory(FirebaseAnalytics.Param.CURRENCY)).setFormatter("math", new NumberFormatterFactory("math")).setDefaultFormatterNameForType(Integer.class, "number").setDefaultFormatterNameForType(Double.class, "number").setDefaultFormatterNameForType(Number.class, "number").setDefaultFormatterNameForType(CurrencyAmount.class, FirebaseAnalytics.Param.CURRENCY).setFormatter(TypedValues.Custom.S_STRING, new IdentityFormatterFactory()).setDefaultFormatterNameForType(String.class, TypedValues.Custom.S_STRING).setDefaultFormatterNameForType(CharSequence.class, TypedValues.Custom.S_STRING).setSelector("number", new NumberFormatterFactory("number")).setSelector(TypedValues.Custom.S_INT, new NumberFormatterFactory(TypedValues.Custom.S_INT)).setSelector("math", new NumberFormatterFactory("math")).setSelector(TypedValues.Custom.S_STRING, new TextSelectorFactory()).setSelector("icu:gender", new TextSelectorFactory()).build();
    }

    String format(Map<String, Object> map) {
        MapWithNfcKeys mapWithNfcKeysResolveDeclarations;
        MFDataModel.Pattern patternFindBestMatchingPattern;
        MapWithNfcKeys mapWithNfcKeys = new MapWithNfcKeys(map);
        MFDataModel.Message message = this.f88dm;
        if (message instanceof MFDataModel.PatternMessage) {
            MFDataModel.PatternMessage patternMessage = (MFDataModel.PatternMessage) message;
            mapWithNfcKeysResolveDeclarations = resolveDeclarations(patternMessage.declarations, mapWithNfcKeys);
            if (patternMessage.pattern == null) {
                fatalFormattingError("The PatternMessage is null.");
            }
            patternFindBestMatchingPattern = patternMessage.pattern;
        } else if (message instanceof MFDataModel.SelectMessage) {
            MFDataModel.SelectMessage selectMessage = (MFDataModel.SelectMessage) message;
            mapWithNfcKeysResolveDeclarations = resolveDeclarations(selectMessage.declarations, mapWithNfcKeys);
            patternFindBestMatchingPattern = findBestMatchingPattern(selectMessage, mapWithNfcKeysResolveDeclarations, mapWithNfcKeys);
            if (patternFindBestMatchingPattern == null) {
                fatalFormattingError("Cannor find a match for the selector.");
            }
        } else {
            fatalFormattingError("Unknown message type.");
            return "ERROR!";
        }
        Directionality directionality = Directionality.LTR;
        StringBuilder sb = new StringBuilder();
        for (MFDataModel.PatternPart patternPart : patternFindBestMatchingPattern.parts) {
            if (patternPart instanceof MFDataModel.StringPart) {
                sb.append(((MFDataModel.StringPart) patternPart).value);
            } else if (patternPart instanceof MFDataModel.Expression) {
                FormattedPlaceholder expression = formatExpression((MFDataModel.Expression) patternPart, mapWithNfcKeysResolveDeclarations, mapWithNfcKeys);
                if (this.bidiIsolation == MessageFormatter.BidiIsolation.DEFAULT) {
                    implementBiDiDefault(sb, directionality, expression);
                } else {
                    sb.append(expression.getFormattedValue().toString());
                }
            } else if (!(patternPart instanceof MFDataModel.Markup)) {
                fatalFormattingError("Unknown part type: " + patternPart);
            }
        }
        return sb.toString();
    }

    private void implementBiDiDefault(StringBuilder sb, Directionality directionality, FormattedPlaceholder formattedPlaceholder) {
        String string = formattedPlaceholder.getFormattedValue().toString();
        Directionality directionality2 = formattedPlaceholder.getDirectionality();
        boolean isolate = formattedPlaceholder.getIsolate();
        int i = AnonymousClass1.$SwitchMap$com$ibm$icu$message2$Directionality[directionality2.ordinal()];
        if (i == 1) {
            if (directionality == Directionality.LTR && !isolate) {
                sb.append(string);
                return;
            }
            sb.append(LRI);
            sb.append(string);
            sb.append(PDI);
            return;
        }
        if (i == 2) {
            sb.append(RLI);
            sb.append(string);
            sb.append(PDI);
        } else {
            sb.append(FSI);
            sb.append(string);
            sb.append(PDI);
        }
    }

    /* JADX INFO: renamed from: com.ibm.icu.message2.MFDataModelFormatter$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$ibm$icu$message2$Directionality;

        static {
            int[] iArr = new int[Directionality.values().length];
            $SwitchMap$com$ibm$icu$message2$Directionality = iArr;
            try {
                iArr[Directionality.LTR.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$ibm$icu$message2$Directionality[Directionality.RTL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    private MFDataModel.Pattern findBestMatchingPattern(MFDataModel.SelectMessage selectMessage, MapWithNfcKeys mapWithNfcKeys, MapWithNfcKeys mapWithNfcKeys2) {
        int iIndexOf;
        String str;
        Object objResolveLiteralOrVariable;
        List<MFDataModel.Expression> list = selectMessage.selectors;
        ArrayList arrayList = new ArrayList(list.size());
        Iterator<MFDataModel.Expression> it2 = list.iterator();
        while (it2.hasNext()) {
            FormattedPlaceholder expression = formatExpression(it2.next(), mapWithNfcKeys, mapWithNfcKeys2);
            MapWithNfcKeys mapWithNfcKeys3 = new MapWithNfcKeys();
            if (expression.getInput() instanceof ResolvedExpression) {
                ResolvedExpression resolvedExpression = (ResolvedExpression) expression.getInput();
                objResolveLiteralOrVariable = resolvedExpression.argument;
                str = resolvedExpression.functionName;
                mapWithNfcKeys3.putAll(resolvedExpression.options);
            } else {
                str = null;
                if (expression.getInput() instanceof MFDataModel.VariableExpression) {
                    MFDataModel.VariableExpression variableExpression = (MFDataModel.VariableExpression) expression.getInput();
                    objResolveLiteralOrVariable = resolveLiteralOrVariable(variableExpression.arg, mapWithNfcKeys, mapWithNfcKeys2);
                    if (variableExpression.function instanceof MFDataModel.Function) {
                        str = variableExpression.function.name;
                    }
                } else if (expression.getInput() instanceof MFDataModel.LiteralExpression) {
                    MFDataModel.LiteralExpression literalExpression = (MFDataModel.LiteralExpression) expression.getInput();
                    objResolveLiteralOrVariable = literalExpression.arg;
                    if (literalExpression.function instanceof MFDataModel.Function) {
                        str = literalExpression.function.name;
                    }
                } else {
                    objResolveLiteralOrVariable = null;
                }
            }
            SelectorFactory selector = this.standardFunctions.getSelector(str);
            if (selector == null) {
                selector = this.customFunctions.getSelector(str);
            }
            if (selector != null) {
                arrayList.add(new ResolvedSelector(objResolveLiteralOrVariable, mapWithNfcKeys3, selector.createSelector(this.locale, mapWithNfcKeys3.getMap())));
            } else {
                fatalFormattingError("Unknown selector type: " + str);
            }
        }
        if (arrayList.size() != list.size()) {
            fatalFormattingError("Something went wrong, not enough selector functions, " + arrayList.size() + " vs. " + list.size());
        }
        ArrayList arrayList2 = new ArrayList();
        for (int i = 0; i < arrayList.size(); i++) {
            ArrayList arrayList3 = new ArrayList();
            Iterator<MFDataModel.Variant> it3 = selectMessage.variants.iterator();
            while (it3.hasNext()) {
                MFDataModel.LiteralOrCatchallKey literalOrCatchallKey = it3.next().keys.get(i);
                if (literalOrCatchallKey instanceof MFDataModel.CatchallKey) {
                    arrayList3.add("<<::CatchallKey::>>");
                } else if (literalOrCatchallKey instanceof MFDataModel.Literal) {
                    arrayList3.add(((MFDataModel.Literal) literalOrCatchallKey).value);
                } else {
                    fatalFormattingError("Literal expected, but got " + literalOrCatchallKey);
                }
            }
            arrayList2.add(matchSelectorKeys((ResolvedSelector) arrayList.get(i), arrayList3));
        }
        ArrayList arrayList4 = new ArrayList();
        for (MFDataModel.Variant variant : selectMessage.variants) {
            int i2 = 0;
            for (int i3 = 0; i3 < arrayList2.size(); i3++) {
                MFDataModel.LiteralOrCatchallKey literalOrCatchallKey2 = variant.keys.get(i3);
                if (!(literalOrCatchallKey2 instanceof MFDataModel.CatchallKey)) {
                    if (!(literalOrCatchallKey2 instanceof MFDataModel.Literal)) {
                        fatalFormattingError("Literal expected");
                    }
                    if (!((List) arrayList2.get(i3)).contains(((MFDataModel.Literal) literalOrCatchallKey2).value)) {
                        break;
                    }
                }
                i2++;
            }
            if (i2 == arrayList2.size()) {
                arrayList4.add(variant);
            }
        }
        ArrayList<IntVarTuple> arrayList5 = new ArrayList();
        Iterator it4 = arrayList4.iterator();
        while (it4.hasNext()) {
            arrayList5.add(new IntVarTuple(-1, (MFDataModel.Variant) it4.next()));
        }
        for (int size = arrayList2.size() - 1; size >= 0; size--) {
            List list2 = (List) arrayList2.get(size);
            int size2 = list2.size();
            for (IntVarTuple intVarTuple : arrayList5) {
                MFDataModel.LiteralOrCatchallKey literalOrCatchallKey3 = intVarTuple.variant.keys.get(size);
                if (literalOrCatchallKey3 instanceof MFDataModel.CatchallKey) {
                    iIndexOf = size2;
                } else {
                    if (!(literalOrCatchallKey3 instanceof MFDataModel.Literal)) {
                        fatalFormattingError("Literal expected");
                    }
                    iIndexOf = list2.indexOf(((MFDataModel.Literal) literalOrCatchallKey3).value);
                }
                intVarTuple.integer = iIndexOf;
            }
            arrayList5.sort(new Comparator() { // from class: com.ibm.icu.message2.MFDataModelFormatter$$ExternalSyntheticLambda2
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return MFDataModelFormatter.sortVariants((MFDataModelFormatter.IntVarTuple) obj, (MFDataModelFormatter.IntVarTuple) obj2);
                }
            });
        }
        MFDataModel.Pattern pattern = ((IntVarTuple) arrayList5.get(0)).variant.value;
        if (pattern == null) {
            fatalFormattingError("The selection went wrong, cannot select any option.");
        }
        return pattern;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int sortVariants(IntVarTuple intVarTuple, IntVarTuple intVarTuple2) {
        int iCompare = Integer.compare(intVarTuple.integer, intVarTuple2.integer);
        if (iCompare != 0) {
            return iCompare;
        }
        List<MFDataModel.LiteralOrCatchallKey> list = intVarTuple.variant.keys;
        List<MFDataModel.LiteralOrCatchallKey> list2 = intVarTuple.variant.keys;
        if (list.size() != list2.size()) {
            fatalFormattingError("The number of keys is not equal.");
        }
        for (int i = 0; i < list.size(); i++) {
            MFDataModel.LiteralOrCatchallKey literalOrCatchallKey = list.get(i);
            MFDataModel.LiteralOrCatchallKey literalOrCatchallKey2 = list2.get(i);
            int iCompareTo = (literalOrCatchallKey instanceof MFDataModel.Literal ? ((MFDataModel.Literal) literalOrCatchallKey).value : "<<::CatchallKey::>>").compareTo(literalOrCatchallKey2 instanceof MFDataModel.Literal ? ((MFDataModel.Literal) literalOrCatchallKey2).value : "<<::CatchallKey::>>");
            if (iCompareTo != 0) {
                return iCompareTo;
            }
        }
        return 0;
    }

    private List<String> matchSelectorKeys(ResolvedSelector resolvedSelector, List<String> list) {
        return resolvedSelector.selectorFunction.matches(resolvedSelector.argument, list, resolvedSelector.options.getMap());
    }

    private static class ResolvedSelector {
        final Object argument;
        final MapWithNfcKeys options;
        final Selector selectorFunction;

        public ResolvedSelector(Object obj, MapWithNfcKeys mapWithNfcKeys, Selector selector) {
            this.argument = obj;
            this.options = new MapWithNfcKeys(mapWithNfcKeys);
            this.selectorFunction = selector;
        }
    }

    private static void fatalFormattingError(String str) throws IllegalArgumentException {
        throw new IllegalArgumentException(str);
    }

    private FormatterFactory getFormattingFunctionFactoryByName(Object obj, String str) {
        if (str == null || str.isEmpty()) {
            if (obj == null) {
                return null;
            }
            Class<?> cls = obj.getClass();
            String defaultFormatterNameForType = this.standardFunctions.getDefaultFormatterNameForType(cls);
            str = defaultFormatterNameForType == null ? this.customFunctions.getDefaultFormatterNameForType(cls) : defaultFormatterNameForType;
            if (str == null) {
                fatalFormattingError("Object to format without a function, and unknown type: " + obj.getClass().getName());
            }
        }
        FormatterFactory formatter = this.standardFunctions.getFormatter(str);
        return formatter == null ? this.customFunctions.getFormatter(str) : formatter;
    }

    private static Object resolveLiteralOrVariable(MFDataModel.LiteralOrVariableRef literalOrVariableRef, MapWithNfcKeys mapWithNfcKeys, MapWithNfcKeys mapWithNfcKeys2) {
        if (literalOrVariableRef instanceof MFDataModel.Literal) {
            return ((MFDataModel.Literal) literalOrVariableRef).value;
        }
        if (!(literalOrVariableRef instanceof MFDataModel.VariableRef)) {
            return literalOrVariableRef;
        }
        String str = ((MFDataModel.VariableRef) literalOrVariableRef).name;
        Object obj = mapWithNfcKeys.get(str);
        if (obj == null) {
            obj = mapWithNfcKeys.get(str);
        }
        return obj == null ? mapWithNfcKeys2.get(StringUtils.toNfc(str)) : obj;
    }

    private static MapWithNfcKeys convertOptions(Map<String, MFDataModel.Option> map, MapWithNfcKeys mapWithNfcKeys, MapWithNfcKeys mapWithNfcKeys2) {
        MapWithNfcKeys mapWithNfcKeys3 = new MapWithNfcKeys();
        for (MFDataModel.Option option : map.values()) {
            mapWithNfcKeys3.put(option.name, resolveLiteralOrVariable(option.value, mapWithNfcKeys, mapWithNfcKeys2));
        }
        return mapWithNfcKeys3;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0094 A[PHI: r1 r2 r4
  0x0094: PHI (r1v15 java.lang.Object) = (r1v11 java.lang.Object), (r1v23 java.lang.Object), (r1v25 java.lang.Object) binds: [B:14:0x0070, B:5:0x0030, B:7:0x003a] A[DONT_GENERATE, DONT_INLINE]
  0x0094: PHI (r2v8 java.lang.String) = (r2v6 java.lang.String), (r2v12 java.lang.String), (r2v12 java.lang.String) binds: [B:14:0x0070, B:5:0x0030, B:7:0x003a] A[DONT_GENERATE, DONT_INLINE]
  0x0094: PHI (r4v4 com.ibm.icu.message2.MFDataModel$Function) = 
  (r4v1 com.ibm.icu.message2.MFDataModel$Function)
  (r4v9 com.ibm.icu.message2.MFDataModel$Function)
  (r4v9 com.ibm.icu.message2.MFDataModel$Function)
 binds: [B:14:0x0070, B:5:0x0030, B:7:0x003a] A[DONT_GENERATE, DONT_INLINE]] */
    private FormattedPlaceholder formatExpression(MFDataModel.Expression expression, MapWithNfcKeys mapWithNfcKeys, MapWithNfcKeys mapWithNfcKeys2) {
        String str;
        Object objResolveLiteralOrVariable;
        MFDataModel.Function function;
        String str2;
        HashMap map = new HashMap();
        if (expression instanceof MFDataModel.VariableExpression) {
            MFDataModel.VariableExpression variableExpression = (MFDataModel.VariableExpression) expression;
            str = "{$" + variableExpression.arg.name + "}";
            function = variableExpression.function;
            objResolveLiteralOrVariable = resolveLiteralOrVariable(variableExpression.arg, mapWithNfcKeys, mapWithNfcKeys2);
            if (objResolveLiteralOrVariable instanceof FormattedPlaceholder) {
                objResolveLiteralOrVariable = ((FormattedPlaceholder) objResolveLiteralOrVariable).getInput();
                if (objResolveLiteralOrVariable instanceof ResolvedExpression) {
                    ResolvedExpression resolvedExpression = (ResolvedExpression) objResolveLiteralOrVariable;
                    Object obj = resolvedExpression.argument;
                    str2 = resolvedExpression.functionName;
                    map.putAll(resolvedExpression.options);
                    objResolveLiteralOrVariable = obj;
                } else {
                    str2 = null;
                }
            } else {
                str2 = null;
            }
        } else if (expression instanceof MFDataModel.FunctionExpression) {
            MFDataModel.FunctionExpression functionExpression = (MFDataModel.FunctionExpression) expression;
            str = "{:" + functionExpression.function.name + "}";
            function = functionExpression.function;
            objResolveLiteralOrVariable = null;
            str2 = null;
        } else if (expression instanceof MFDataModel.LiteralExpression) {
            MFDataModel.LiteralExpression literalExpression = (MFDataModel.LiteralExpression) expression;
            function = literalExpression.function;
            str = "{|" + literalExpression.arg.value + "|}";
            objResolveLiteralOrVariable = resolveLiteralOrVariable(literalExpression.arg, mapWithNfcKeys, mapWithNfcKeys2);
            str2 = null;
        } else {
            if (expression instanceof MFDataModel.Markup) {
                return new FormattedPlaceholder(expression, new PlainStringFormattedValue(""));
            }
            if (expression == null) {
                fatalFormattingError("unexpected null expression");
            } else {
                fatalFormattingError("unknown expression type " + expression.getClass().getName());
            }
            str = "{�}";
            objResolveLiteralOrVariable = null;
            function = null;
            str2 = null;
        }
        if (function instanceof MFDataModel.Function) {
            str2 = function.name;
            map.putAll(convertOptions(function.options, mapWithNfcKeys, mapWithNfcKeys2).getMap());
        }
        FormatterFactory formattingFunctionFactoryByName = getFormattingFunctionFactoryByName(objResolveLiteralOrVariable, str2);
        if (formattingFunctionFactoryByName == null) {
            if (this.errorHandlingBehavior == MessageFormatter.ErrorHandlingBehavior.STRICT) {
                fatalFormattingError("unable to find function at " + str);
            }
            return new FormattedPlaceholder(expression, new PlainStringFormattedValue(str));
        }
        map.put("icu:impl:errorPolicy", this.errorHandlingBehavior.name());
        FormattedPlaceholder formattedPlaceholder = formattingFunctionFactoryByName.createFormatter(this.locale, map).format(objResolveLiteralOrVariable, mapWithNfcKeys2.getMap());
        String string = formattedPlaceholder != null ? formattedPlaceholder.toString() : null;
        if (string != null) {
            str = string;
        } else if (this.errorHandlingBehavior == MessageFormatter.ErrorHandlingBehavior.STRICT) {
            fatalFormattingError("unable to format string at " + str);
        }
        if (formattedPlaceholder != null) {
            objResolveLiteralOrVariable = formattedPlaceholder.getInput();
        }
        ResolvedExpression resolvedExpression2 = new ResolvedExpression(objResolveLiteralOrVariable, str2, map);
        if (formattedPlaceholder == null) {
            return new FormattedPlaceholder(resolvedExpression2, new PlainStringFormattedValue(str));
        }
        return new FormattedPlaceholder(resolvedExpression2, new PlainStringFormattedValue(str), formattedPlaceholder.getDirectionality(), formattedPlaceholder.getIsolate());
    }

    static class ResolvedExpression implements MFDataModel.Expression {
        final Object argument;
        final String functionName;
        final Map<String, Object> options;

        public ResolvedExpression(Object obj, String str, Map<String, Object> map) {
            this.argument = obj;
            this.functionName = StringUtils.toNfc(str);
            this.options = map;
        }
    }

    private MapWithNfcKeys resolveDeclarations(List<MFDataModel.Declaration> list, MapWithNfcKeys mapWithNfcKeys) {
        String str;
        MFDataModel.Expression expression;
        MapWithNfcKeys mapWithNfcKeys2 = new MapWithNfcKeys();
        if (list != null) {
            for (MFDataModel.Declaration declaration : list) {
                try {
                    if (declaration instanceof MFDataModel.InputDeclaration) {
                        MFDataModel.InputDeclaration inputDeclaration = (MFDataModel.InputDeclaration) declaration;
                        str = inputDeclaration.name;
                        expression = inputDeclaration.value;
                    } else if (declaration instanceof MFDataModel.LocalDeclaration) {
                        MFDataModel.LocalDeclaration localDeclaration = (MFDataModel.LocalDeclaration) declaration;
                        str = localDeclaration.name;
                        expression = localDeclaration.value;
                    } else {
                        continue;
                    }
                    mapWithNfcKeys2.put(StringUtils.toNfc(str), formatExpression(expression, mapWithNfcKeys2, mapWithNfcKeys));
                } catch (IllegalArgumentException e) {
                    if (this.errorHandlingBehavior == MessageFormatter.ErrorHandlingBehavior.STRICT) {
                        throw e;
                    }
                } catch (Exception unused) {
                }
            }
        }
        return mapWithNfcKeys2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class IntVarTuple {
        int integer;
        final MFDataModel.Variant variant;

        public IntVarTuple(int i, MFDataModel.Variant variant) {
            this.integer = i;
            this.variant = variant;
        }
    }

    private static class MapWithNfcKeys {
        private final Map<String, Object> theMap;

        Map<String, Object> getMap() {
            return this.theMap;
        }

        MapWithNfcKeys() {
            this.theMap = new HashMap();
        }

        MapWithNfcKeys(MapWithNfcKeys mapWithNfcKeys) {
            HashMap map = new HashMap();
            this.theMap = map;
            map.putAll(mapWithNfcKeys.getMap());
        }

        MapWithNfcKeys(Map<String, Object> map) {
            this.theMap = new HashMap();
            if (map != null) {
                for (Map.Entry<String, Object> entry : map.entrySet()) {
                    put(StringUtils.toNfc(entry.getKey()), entry.getValue());
                }
            }
        }

        public Object put(String str, Object obj) {
            return this.theMap.put(StringUtils.toNfc(str), obj);
        }

        public void putAll(Map<? extends String, ? extends Object> map) {
            this.theMap.putAll(map);
        }

        public Object get(String str) {
            return this.theMap.get(str);
        }
    }
}
