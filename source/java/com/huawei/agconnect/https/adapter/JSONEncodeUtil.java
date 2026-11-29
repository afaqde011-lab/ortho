package com.huawei.agconnect.https.adapter;

import com.huawei.agconnect.https.h;
import java.lang.reflect.Field;
import java.security.AccessController;
import java.security.PrivilegedAction;
import java.util.Collection;
import java.util.Map;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import org.json.JSONException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class JSONEncodeUtil {
    boolean expectObjectNull;
    boolean useAnnotation;

    public JSONEncodeUtil() {
        this(true);
    }

    public JSONEncodeUtil(boolean z) {
        this.expectObjectNull = false;
        this.useAnnotation = z;
    }

    public JSONEncodeUtil(boolean z, boolean z2) {
        this.useAnnotation = z;
        this.expectObjectNull = z2;
    }

    private void accessible(final Field field) {
        if (field.isAccessible()) {
            return;
        }
        AccessController.doPrivileged(new PrivilegedAction() { // from class: com.huawei.agconnect.https.adapter.JSONEncodeUtil.1
            @Override // java.security.PrivilegedAction
            public Object run() {
                field.setAccessible(true);
                return null;
            }
        });
    }

    private String addJsonArrayEnding(StringBuilder sb) {
        if (sb.length() == 1) {
            sb.append(AbstractJsonLexerKt.END_LIST);
        } else {
            sb.setCharAt(sb.length() - 1, AbstractJsonLexerKt.END_LIST);
        }
        return sb.toString();
    }

    private String array2Json(Object[] objArr) throws JSONException {
        StringBuilder sb = new StringBuilder(objArr.length << 4);
        sb.append(AbstractJsonLexerKt.BEGIN_LIST);
        for (Object obj : objArr) {
            sb.append(toJson(obj));
            sb.append(AbstractJsonLexerKt.COMMA);
        }
        return addJsonArrayEnding(sb);
    }

    private String baseTypeArray2Json(Object obj) {
        if (obj instanceof int[]) {
            return intArray2Json((int[]) obj);
        }
        if (obj instanceof boolean[]) {
            return booleanArray2Json((boolean[]) obj);
        }
        if (obj instanceof long[]) {
            return longArray2Json((long[]) obj);
        }
        if (obj instanceof float[]) {
            return floatArray2Json((float[]) obj);
        }
        if (obj instanceof double[]) {
            return doubleArray2Json((double[]) obj);
        }
        if (obj instanceof short[]) {
            return shortArray2Json((short[]) obj);
        }
        if (obj instanceof byte[]) {
            return byteArray2Json((byte[]) obj);
        }
        return null;
    }

    private String boolean2Json(Boolean bool) {
        return bool.toString();
    }

    private String booleanArray2Json(boolean[] zArr) {
        StringBuilder sb = new StringBuilder(zArr.length << 4);
        sb.append(AbstractJsonLexerKt.BEGIN_LIST);
        for (boolean z : zArr) {
            sb.append(z);
            sb.append(AbstractJsonLexerKt.COMMA);
        }
        return addJsonArrayEnding(sb);
    }

    private String byteArray2Json(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length << 4);
        sb.append(AbstractJsonLexerKt.BEGIN_LIST);
        for (byte b : bArr) {
            sb.append(Byte.toString(b));
            sb.append(AbstractJsonLexerKt.COMMA);
        }
        return addJsonArrayEnding(sb);
    }

    private String collection2Json(Collection<Object> collection) throws JSONException {
        return toJson(collection.toArray(new Object[0]));
    }

    private String doubleArray2Json(double[] dArr) {
        StringBuilder sb = new StringBuilder(dArr.length << 4);
        sb.append(AbstractJsonLexerKt.BEGIN_LIST);
        for (double d : dArr) {
            sb.append(d);
            sb.append(AbstractJsonLexerKt.COMMA);
        }
        return addJsonArrayEnding(sb);
    }

    private String floatArray2Json(float[] fArr) {
        StringBuilder sb = new StringBuilder(fArr.length << 4);
        sb.append(AbstractJsonLexerKt.BEGIN_LIST);
        for (float f : fArr) {
            sb.append(f);
            sb.append(AbstractJsonLexerKt.COMMA);
        }
        return addJsonArrayEnding(sb);
    }

    private String getKey(Field field) {
        if (!this.useAnnotation) {
            return field.getName();
        }
        if (!field.isAnnotationPresent(com.huawei.agconnect.https.annotation.Field.class)) {
            return "";
        }
        String strValue = ((com.huawei.agconnect.https.annotation.Field) field.getAnnotation(com.huawei.agconnect.https.annotation.Field.class)).value();
        return h.a(strValue) ? field.getName() : strValue;
    }

    private String intArray2Json(int[] iArr) {
        StringBuilder sb = new StringBuilder(iArr.length << 4);
        sb.append(AbstractJsonLexerKt.BEGIN_LIST);
        for (int i : iArr) {
            sb.append(i);
            sb.append(AbstractJsonLexerKt.COMMA);
        }
        return addJsonArrayEnding(sb);
    }

    private String longArray2Json(long[] jArr) {
        StringBuilder sb = new StringBuilder(jArr.length << 4);
        sb.append(AbstractJsonLexerKt.BEGIN_LIST);
        for (long j : jArr) {
            sb.append(j);
            sb.append(AbstractJsonLexerKt.COMMA);
        }
        return addJsonArrayEnding(sb);
    }

    private String map2Json(Map<String, Object> map) throws JSONException {
        if (map.isEmpty()) {
            return "{}";
        }
        StringBuilder sb = new StringBuilder(map.size() << 4);
        sb.append(AbstractJsonLexerKt.BEGIN_OBJ);
        for (Map.Entry<String, Object> entry : map.entrySet()) {
            Object value = entry.getValue();
            sb.append(AbstractJsonLexerKt.STRING);
            sb.append((Object) entry.getKey());
            sb.append("\":");
            sb.append(toJson(value));
            sb.append(AbstractJsonLexerKt.COMMA);
        }
        sb.setCharAt(sb.length() - 1, AbstractJsonLexerKt.END_OBJ);
        return sb.toString();
    }

    private String number2Json(Number number) {
        return number.toString();
    }

    private String obj2Json(Object obj) throws JSONException {
        if (obj == null) {
            return "{}";
        }
        Class<?> superclass = obj.getClass();
        StringBuilder sb = new StringBuilder();
        sb.append(AbstractJsonLexerKt.BEGIN_OBJ);
        do {
            for (Field field : superclass.getDeclaredFields()) {
                if (field.getType() != superclass) {
                    String key = getKey(field);
                    if (!h.a(key)) {
                        accessible(field);
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append(toJson(key));
                        sb2.append(AbstractJsonLexerKt.COLON);
                        try {
                            Object obj2 = field.get(obj);
                            if (!this.expectObjectNull || obj2 != null) {
                                sb2.append(toJson(obj2));
                                sb2.append(AbstractJsonLexerKt.COMMA);
                                sb.append((CharSequence) sb2);
                            }
                        } catch (IllegalAccessException unused) {
                            sb2.append(AbstractJsonLexerKt.NULL);
                        }
                    }
                }
            }
            superclass = superclass.getSuperclass();
        } while (superclass != Object.class);
        if (sb.length() == 1) {
            return obj.toString();
        }
        sb.setCharAt(sb.length() - 1, AbstractJsonLexerKt.END_OBJ);
        return sb.toString();
    }

    private String shortArray2Json(short[] sArr) {
        StringBuilder sb = new StringBuilder(sArr.length << 4);
        sb.append(AbstractJsonLexerKt.BEGIN_LIST);
        for (short s : sArr) {
            sb.append((int) s);
            sb.append(AbstractJsonLexerKt.COMMA);
        }
        return addJsonArrayEnding(sb);
    }

    private String string2Json(String str) {
        String str2;
        StringBuilder sb = new StringBuilder(str.length() + 20);
        sb.append(AbstractJsonLexerKt.STRING);
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt == '\f') {
                str2 = "\\f";
            } else if (cCharAt == '\r') {
                str2 = "\\r";
            } else if (cCharAt == '\"') {
                str2 = "\\\"";
            } else if (cCharAt == '/') {
                str2 = "\\/";
            } else if (cCharAt != '\\') {
                switch (cCharAt) {
                    case '\b':
                        str2 = "\\b";
                        break;
                    case '\t':
                        str2 = "\\t";
                        break;
                    case '\n':
                        str2 = "\\n";
                        break;
                    default:
                        sb.append(cCharAt);
                        continue;
                        break;
                }
            } else {
                str2 = "\\\\";
            }
            sb.append(str2);
        }
        sb.append(AbstractJsonLexerKt.STRING);
        return sb.toString();
    }

    public String toJson(Object obj) throws JSONException {
        if (obj == null) {
            return AbstractJsonLexerKt.NULL;
        }
        if (obj instanceof String) {
            return string2Json((String) obj);
        }
        if (obj instanceof Boolean) {
            return boolean2Json((Boolean) obj);
        }
        if (obj instanceof Number) {
            return number2Json((Number) obj);
        }
        if (obj instanceof Map) {
            return map2Json((Map) obj);
        }
        if (obj instanceof Collection) {
            return collection2Json((Collection) obj);
        }
        if (obj instanceof Object[]) {
            return array2Json((Object[]) obj);
        }
        String strBaseTypeArray2Json = baseTypeArray2Json(obj);
        return strBaseTypeArray2Json != null ? strBaseTypeArray2Json : obj2Json(obj);
    }
}
