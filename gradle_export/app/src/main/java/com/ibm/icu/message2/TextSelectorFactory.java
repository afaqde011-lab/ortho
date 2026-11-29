package com.ibm.icu.message2;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes4.dex */
class TextSelectorFactory implements SelectorFactory {
    TextSelectorFactory() {
    }

    @Override // com.ibm.icu.message2.SelectorFactory
    public Selector createSelector(Locale locale, Map<String, Object> map) {
        return new TextSelector();
    }

    private static class TextSelector implements Selector {
        private TextSelector() {
        }

        @Override // com.ibm.icu.message2.Selector
        public List<String> matches(Object obj, List<String> list, Map<String, Object> map) {
            ArrayList arrayList = new ArrayList();
            if (obj == null) {
                if (OptUtils.reportErrors(map)) {
                    throw new IllegalArgumentException("unresolved-variable: argument to match on can't be null");
                }
                return arrayList;
            }
            for (String str : list) {
                if (matches(obj, str)) {
                    arrayList.add(str);
                }
            }
            arrayList.sort(new Comparator() { // from class: com.ibm.icu.message2.TextSelectorFactory$TextSelector$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj2, Object obj3) {
                    return ((String) obj2).compareTo((String) obj3);
                }
            });
            return arrayList;
        }

        private boolean matches(Object obj, String str) {
            if (MFDataModel.CatchallKey.isCatchAll(str)) {
                return true;
            }
            return str.equals(Objects.toString(obj));
        }
    }
}
