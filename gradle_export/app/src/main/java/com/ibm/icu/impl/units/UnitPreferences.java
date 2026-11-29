package com.ibm.icu.impl.units;

import androidx.core.text.util.LocalePreferences;
import com.ibm.icu.impl.ICUData;
import com.ibm.icu.impl.ICUResourceBundle;
import com.ibm.icu.impl.UResource;
import com.ibm.icu.util.ULocale;
import com.ibm.icu.util.UResourceBundle;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public class UnitPreferences {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final Map<String, String> measurementSystem;
    private HashMap<String, HashMap<String, UnitPreference[]>> mapToUnitPreferences;

    static {
        HashMap map = new HashMap();
        map.put("metric", UnitsData.Constants.DEFAULT_REGION);
        map.put("ussystem", "US");
        map.put("uksystem", "GB");
        measurementSystem = Collections.unmodifiableMap(map);
    }

    public UnitPreferences() {
        this.mapToUnitPreferences = new HashMap<>();
        ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) UResourceBundle.getBundleInstance(ICUData.ICU_BASE_NAME, "units");
        UnitPreferencesSink unitPreferencesSink = new UnitPreferencesSink();
        iCUResourceBundle.getAllItemsWithFallback(UnitsData.Constants.UNIT_PREFERENCE_TABLE_NAME, unitPreferencesSink);
        this.mapToUnitPreferences = unitPreferencesSink.getMapToUnitPreferences();
    }

    public static String formMapKey(String str, String str2) {
        return str + "++" + str2;
    }

    private static String[] getAllUsages(String str) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(str);
        int length = str.length();
        while (true) {
            length--;
            if (length < 0) {
                break;
            }
            if (str.charAt(length) == '-') {
                arrayList.add(str.substring(0, length));
            }
        }
        if (!str.equals("default")) {
            arrayList.add("default");
        }
        return (String[]) arrayList.toArray(new String[0]);
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00c9 A[LOOP:0: B:18:0x0059->B:41:0x00c9, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:46:0x00d0 A[EDGE_INSN: B:46:0x00d0->B:42:0x00d0 BREAK  A[LOOP:0: B:18:0x0059->B:41:0x00c9], SYNTHETIC] */
    public UnitPreference[] getPreferencesFor(String str, String str2, ULocale uLocale, UnitsData unitsData) {
        String str3;
        String category;
        int i = 0;
        UnitPreference[] unitPreferences = null;
        boolean z = true;
        if ("temperature".equals(str)) {
            String keywordValue = uLocale.getKeywordValue("mu");
            if (LocalePreferences.TemperatureUnit.FAHRENHEIT.equals(keywordValue)) {
                keywordValue = "fahrenheit";
            }
            if (keywordValue == null) {
                category = null;
            } else {
                try {
                    category = unitsData.getCategory(MeasureUnitImpl.forIdentifier(keywordValue));
                } catch (Exception unused) {
                    category = null;
                }
            }
            if (category != null && str.equals(category)) {
                return new UnitPreference[]{new UnitPreference(keywordValue, null, null)};
            }
        }
        String regionForSupplementalData = ULocale.getRegionForSupplementalData(uLocale, true);
        String keywordValue2 = uLocale.getKeywordValue("measure");
        boolean zContainsKey = measurementSystem.containsKey(keywordValue2);
        String[] allUsages = getAllUsages(str2);
        int length = allUsages.length;
        int i2 = 0;
        while (i2 < length) {
            String str4 = allUsages[i2];
            UnitPreference[] unitPreferences2 = getUnitPreferences(str, str4, regionForSupplementalData);
            if (unitPreferences2 == null || !zContainsKey) {
                str3 = regionForSupplementalData;
            } else {
                ConversionRates conversionRates = new ConversionRates();
                int length2 = unitPreferences2.length;
                boolean z2 = z;
                for (int i3 = i; i3 < length2; i3++) {
                    Iterator it2 = new ArrayList(MeasureUnitImpl.forIdentifier(unitPreferences2[i3].getUnit()).getSingleUnits()).iterator();
                    while (it2.hasNext()) {
                        String strExtractSystems = conversionRates.extractSystems((SingleUnitImpl) it2.next());
                        String str5 = regionForSupplementalData;
                        if (!strExtractSystems.contains("metric_adjacent") && !strExtractSystems.contains(keywordValue2)) {
                            z2 = false;
                        }
                        regionForSupplementalData = str5;
                    }
                }
                str3 = regionForSupplementalData;
                if (!z2) {
                    unitPreferences = getUnitPreferences(str, str4, measurementSystem.get(keywordValue2));
                }
                if (unitPreferences != null) {
                    break;
                }
                i2++;
                regionForSupplementalData = str3;
                i = 0;
                z = true;
            }
            unitPreferences = unitPreferences2;
            if (unitPreferences != null) {
                break;
                break;
            }
            i2++;
            regionForSupplementalData = str3;
            i = 0;
            z = true;
        }
        return unitPreferences;
    }

    private UnitPreference[] getUnitPreferences(String str, String str2, String str3) {
        String strFormMapKey = formMapKey(str, str2);
        if (!this.mapToUnitPreferences.containsKey(strFormMapKey)) {
            return null;
        }
        HashMap<String, UnitPreference[]> map = this.mapToUnitPreferences.get(strFormMapKey);
        if (map.containsKey(str3)) {
            return map.get(str3);
        }
        return map.get(UnitsData.Constants.DEFAULT_REGION);
    }

    public static class UnitPreference {
        private final BigDecimal geq;
        private final String skeleton;
        private final String unit;

        public UnitPreference(String str, String str2, String str3) {
            this.unit = str;
            this.geq = str2 == null ? BigDecimal.valueOf(Double.MIN_VALUE) : new BigDecimal(str2);
            this.skeleton = str3 == null ? "" : str3;
        }

        public String getUnit() {
            return this.unit;
        }

        public BigDecimal getGeq() {
            return this.geq;
        }

        public String getSkeleton() {
            return this.skeleton;
        }
    }

    public static class UnitPreferencesSink extends UResource.Sink {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private HashMap<String, HashMap<String, UnitPreference[]>> mapToUnitPreferences = new HashMap<>();

        public HashMap<String, HashMap<String, UnitPreference[]>> getMapToUnitPreferences() {
            return this.mapToUnitPreferences;
        }

        @Override // com.ibm.icu.impl.UResource.Sink
        public void put(UResource.Key key, UResource.Value value, boolean z) {
            UResource.Value value2 = value;
            UResource.Table table = value2.getTable();
            int i = 0;
            while (table.getKeyAndValue(i, key, value2)) {
                String string = key.toString();
                UResource.Table table2 = value2.getTable();
                int i2 = 0;
                while (table2.getKeyAndValue(i2, key, value2)) {
                    String string2 = key.toString();
                    UResource.Table table3 = value2.getTable();
                    int i3 = 0;
                    while (table3.getKeyAndValue(i3, key, value2)) {
                        String string3 = key.toString();
                        UResource.Array array = value2.getArray();
                        ArrayList arrayList = new ArrayList();
                        int i4 = 0;
                        while (array.getValue(i4, value2)) {
                            UResource.Table table4 = value2.getTable();
                            String string4 = null;
                            UResource.Table table5 = table;
                            String string5 = "1";
                            int i5 = i;
                            String string6 = "";
                            UResource.Table table6 = table2;
                            int i6 = 0;
                            while (table4.getKeyAndValue(i6, key, value2)) {
                                String string7 = key.toString();
                                if ("unit".equals(string7)) {
                                    string4 = value.getString();
                                } else if ("geq".equals(string7)) {
                                    string5 = value.getString();
                                } else if ("skeleton".equals(string7)) {
                                    string6 = value.getString();
                                }
                                i6++;
                                key = key;
                                value2 = value;
                            }
                            arrayList.add(new UnitPreference(string4, string5, string6));
                            i4++;
                            key = key;
                            value2 = value;
                            table = table5;
                            i = i5;
                            table2 = table6;
                        }
                        insertUnitPreferences(string, string2, string3, (UnitPreference[]) arrayList.toArray(new UnitPreference[0]));
                        i3++;
                        key = key;
                        value2 = value;
                        table = table;
                    }
                    i2++;
                    key = key;
                    value2 = value;
                    table = table;
                }
                i++;
                value2 = value;
                table = table;
            }
        }

        private void insertUnitPreferences(String str, String str2, String str3, UnitPreference[] unitPreferenceArr) {
            HashMap<String, UnitPreference[]> map;
            String strFormMapKey = UnitPreferences.formMapKey(str, str2);
            if (this.mapToUnitPreferences.containsKey(strFormMapKey)) {
                map = this.mapToUnitPreferences.get(strFormMapKey);
            } else {
                HashMap<String, UnitPreference[]> map2 = new HashMap<>();
                this.mapToUnitPreferences.put(strFormMapKey, map2);
                map = map2;
            }
            map.put(str3, unitPreferenceArr);
        }
    }
}
