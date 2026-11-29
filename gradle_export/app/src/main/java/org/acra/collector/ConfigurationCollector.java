package org.acra.collector;

import android.content.Context;
import android.content.res.Configuration;
import android.util.SparseArray;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.util.HashMap;
import java.util.Map;
import org.acra.ACRA;
import org.acra.ReportField;
import org.acra.builder.ReportBuilder;
import org.acra.config.CoreConfiguration;
import org.acra.data.CrashReportData;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes6.dex */
public final class ConfigurationCollector extends BaseReportFieldCollector implements ApplicationStartupCollector {
    private static final String FIELD_MCC = "mcc";
    private static final String FIELD_MNC = "mnc";
    private static final String FIELD_SCREENLAYOUT = "screenLayout";
    private static final String FIELD_UIMODE = "uiMode";
    private static final String PREFIX_HARDKEYBOARDHIDDEN = "HARDKEYBOARDHIDDEN_";
    private static final String PREFIX_KEYBOARD = "KEYBOARD_";
    private static final String PREFIX_KEYBOARDHIDDEN = "KEYBOARDHIDDEN_";
    private static final String PREFIX_NAVIGATION = "NAVIGATION_";
    private static final String PREFIX_NAVIGATIONHIDDEN = "NAVIGATIONHIDDEN_";
    private static final String PREFIX_ORIENTATION = "ORIENTATION_";
    private static final String PREFIX_SCREENLAYOUT = "SCREENLAYOUT_";
    private static final String PREFIX_TOUCHSCREEN = "TOUCHSCREEN_";
    private static final String PREFIX_UI_MODE = "UI_MODE_";
    private static final String SUFFIX_MASK = "_MASK";
    private JSONObject initialConfiguration;

    public ConfigurationCollector() {
        super(ReportField.INITIAL_CONFIGURATION, ReportField.CRASH_CONFIGURATION);
    }

    /* JADX INFO: renamed from: org.acra.collector.ConfigurationCollector$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$org$acra$ReportField;

        static {
            int[] iArr = new int[ReportField.values().length];
            $SwitchMap$org$acra$ReportField = iArr;
            try {
                iArr[ReportField.INITIAL_CONFIGURATION.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$org$acra$ReportField[ReportField.CRASH_CONFIGURATION.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    @Override // org.acra.collector.BaseReportFieldCollector
    void collect(ReportField reportField, Context context, CoreConfiguration coreConfiguration, ReportBuilder reportBuilder, CrashReportData crashReportData) {
        int i = AnonymousClass1.$SwitchMap$org$acra$ReportField[reportField.ordinal()];
        if (i == 1) {
            crashReportData.put(ReportField.INITIAL_CONFIGURATION, this.initialConfiguration);
        } else {
            if (i == 2) {
                crashReportData.put(ReportField.CRASH_CONFIGURATION, collectConfiguration(context));
                return;
            }
            throw new IllegalArgumentException();
        }
    }

    @Override // org.acra.collector.ApplicationStartupCollector
    public void collectApplicationStartUp(Context context, CoreConfiguration coreConfiguration) {
        if (coreConfiguration.reportContent().contains(ReportField.INITIAL_CONFIGURATION)) {
            this.initialConfiguration = collectConfiguration(context);
        }
    }

    private JSONObject configToJson(Configuration configuration) {
        JSONObject jSONObject = new JSONObject();
        Map<String, SparseArray<String>> valueArrays = getValueArrays();
        for (Field field : configuration.getClass().getFields()) {
            try {
                if (!Modifier.isStatic(field.getModifiers())) {
                    String name = field.getName();
                    try {
                        if (field.getType().equals(Integer.TYPE)) {
                            jSONObject.put(name, getFieldValueName(valueArrays, configuration, field));
                        } else if (field.get(configuration) != null) {
                            jSONObject.put(name, field.get(configuration));
                        }
                    } catch (JSONException e) {
                        ACRA.log.w(ACRA.LOG_TAG, "Could not collect configuration field " + name, e);
                    }
                }
            } catch (IllegalAccessException e2) {
                ACRA.log.e(ACRA.LOG_TAG, "Error while inspecting device configuration: ", e2);
            } catch (IllegalArgumentException e3) {
                ACRA.log.e(ACRA.LOG_TAG, "Error while inspecting device configuration: ", e3);
            }
        }
        return jSONObject;
    }

    private Map<String, SparseArray<String>> getValueArrays() {
        int i;
        SparseArray sparseArray;
        SparseArray sparseArray2;
        String str = "Error while inspecting device configuration: ";
        HashMap map = new HashMap();
        SparseArray sparseArray3 = new SparseArray();
        SparseArray sparseArray4 = new SparseArray();
        SparseArray sparseArray5 = new SparseArray();
        SparseArray sparseArray6 = new SparseArray();
        SparseArray sparseArray7 = new SparseArray();
        SparseArray sparseArray8 = new SparseArray();
        SparseArray sparseArray9 = new SparseArray();
        SparseArray sparseArray10 = new SparseArray();
        SparseArray sparseArray11 = new SparseArray();
        Field[] fields = Configuration.class.getFields();
        int length = fields.length;
        int i2 = 0;
        while (true) {
            int i3 = i2;
            Field[] fieldArr = fields;
            HashMap map2 = map;
            String str2 = str;
            SparseArray sparseArray12 = sparseArray11;
            SparseArray sparseArray13 = sparseArray10;
            if (i3 < length) {
                int i4 = length;
                Field field = fieldArr[i3];
                if (Modifier.isStatic(field.getModifiers()) && Modifier.isFinal(field.getModifiers())) {
                    i = i3;
                    String name = field.getName();
                    try {
                        try {
                            if (name.startsWith(PREFIX_HARDKEYBOARDHIDDEN)) {
                                sparseArray3.put(field.getInt(null), name);
                            } else {
                                try {
                                    if (name.startsWith(PREFIX_KEYBOARD)) {
                                        sparseArray4.put(field.getInt(null), name);
                                    } else if (name.startsWith(PREFIX_KEYBOARDHIDDEN)) {
                                        sparseArray5.put(field.getInt(null), name);
                                    } else if (name.startsWith(PREFIX_NAVIGATION)) {
                                        sparseArray6.put(field.getInt(null), name);
                                    } else if (name.startsWith(PREFIX_NAVIGATIONHIDDEN)) {
                                        sparseArray7.put(field.getInt(null), name);
                                    } else if (name.startsWith(PREFIX_ORIENTATION)) {
                                        sparseArray8.put(field.getInt(null), name);
                                    } else {
                                        if (name.startsWith(PREFIX_SCREENLAYOUT)) {
                                            sparseArray9.put(field.getInt(null), name);
                                        } else if (name.startsWith(PREFIX_TOUCHSCREEN)) {
                                            try {
                                                sparseArray2 = sparseArray13;
                                                try {
                                                    try {
                                                        sparseArray2.put(field.getInt(null), name);
                                                        sparseArray = sparseArray12;
                                                    } catch (IllegalAccessException e) {
                                                        e = e;
                                                        sparseArray = sparseArray12;
                                                        str2 = str2;
                                                        ACRA.log.w(ACRA.LOG_TAG, str2, e);
                                                    }
                                                } catch (IllegalArgumentException e2) {
                                                    e = e2;
                                                    sparseArray = sparseArray12;
                                                    ACRA.log.w(ACRA.LOG_TAG, str2, e);
                                                }
                                            } catch (IllegalAccessException e3) {
                                                e = e3;
                                                sparseArray2 = sparseArray13;
                                            } catch (IllegalArgumentException e4) {
                                                e = e4;
                                                sparseArray2 = sparseArray13;
                                            }
                                        } else {
                                            sparseArray2 = sparseArray13;
                                            try {
                                                if (name.startsWith(PREFIX_UI_MODE)) {
                                                    int i5 = field.getInt(null);
                                                    sparseArray = sparseArray12;
                                                    try {
                                                        sparseArray.put(i5, name);
                                                    } catch (IllegalAccessException e5) {
                                                        e = e5;
                                                        str2 = str2;
                                                        ACRA.log.w(ACRA.LOG_TAG, str2, e);
                                                    } catch (IllegalArgumentException e6) {
                                                        e = e6;
                                                        ACRA.log.w(ACRA.LOG_TAG, str2, e);
                                                    }
                                                } else {
                                                    sparseArray = sparseArray12;
                                                }
                                            } catch (IllegalArgumentException e7) {
                                                e = e7;
                                                sparseArray = sparseArray12;
                                            }
                                        }
                                        str2 = str2;
                                    }
                                } catch (IllegalArgumentException e8) {
                                    e = e8;
                                    sparseArray = sparseArray12;
                                    sparseArray2 = sparseArray13;
                                }
                            }
                            sparseArray = sparseArray12;
                            sparseArray2 = sparseArray13;
                            str2 = str2;
                        } catch (IllegalAccessException e9) {
                            e = e9;
                            sparseArray = sparseArray12;
                            sparseArray2 = sparseArray13;
                        }
                    } catch (IllegalArgumentException e10) {
                        e = e10;
                        sparseArray = sparseArray12;
                        sparseArray2 = sparseArray13;
                    }
                } else {
                    i = i3;
                    str2 = str2;
                    sparseArray = sparseArray12;
                    sparseArray2 = sparseArray13;
                }
                i2 = i + 1;
                sparseArray10 = sparseArray2;
                sparseArray11 = sparseArray;
                str = str2;
                fields = fieldArr;
                map = map2;
                length = i4;
            } else {
                map2.put(PREFIX_HARDKEYBOARDHIDDEN, sparseArray3);
                map2.put(PREFIX_KEYBOARD, sparseArray4);
                map2.put(PREFIX_KEYBOARDHIDDEN, sparseArray5);
                map2.put(PREFIX_NAVIGATION, sparseArray6);
                map2.put(PREFIX_NAVIGATIONHIDDEN, sparseArray7);
                map2.put(PREFIX_ORIENTATION, sparseArray8);
                map2.put(PREFIX_SCREENLAYOUT, sparseArray9);
                map2.put(PREFIX_TOUCHSCREEN, sparseArray13);
                map2.put(PREFIX_UI_MODE, sparseArray12);
                return map2;
            }
        }
    }

    private Object getFieldValueName(Map<String, SparseArray<String>> map, Configuration configuration, Field field) throws IllegalAccessException {
        String name = field.getName();
        name.hashCode();
        switch (name) {
            case "screenLayout":
                return activeFlags(map.get(PREFIX_SCREENLAYOUT), field.getInt(configuration));
            case "uiMode":
                return activeFlags(map.get(PREFIX_UI_MODE), field.getInt(configuration));
            case "mcc":
            case "mnc":
                return Integer.valueOf(field.getInt(configuration));
            default:
                SparseArray<String> sparseArray = map.get(name.toUpperCase() + '_');
                if (sparseArray == null) {
                    return Integer.valueOf(field.getInt(configuration));
                }
                String str = sparseArray.get(field.getInt(configuration));
                return str == null ? Integer.valueOf(field.getInt(configuration)) : str;
        }
    }

    private String activeFlags(SparseArray<String> sparseArray, int i) {
        int i2;
        StringBuilder sb = new StringBuilder();
        for (int i3 = 0; i3 < sparseArray.size(); i3++) {
            int iKeyAt = sparseArray.keyAt(i3);
            if (sparseArray.get(iKeyAt).endsWith(SUFFIX_MASK) && (i2 = iKeyAt & i) > 0) {
                if (sb.length() > 0) {
                    sb.append('+');
                }
                sb.append(sparseArray.get(i2));
            }
        }
        return sb.toString();
    }

    private JSONObject collectConfiguration(Context context) {
        try {
            return configToJson(context.getResources().getConfiguration());
        } catch (RuntimeException e) {
            ACRA.log.w(ACRA.LOG_TAG, "Couldn't retrieve CrashConfiguration for : " + context.getPackageName(), e);
            return null;
        }
    }
}
