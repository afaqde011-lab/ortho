package org.apache.poi.hpsf;

import java.io.UnsupportedEncodingException;
import java.util.HashMap;
import java.util.Map;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import org.apache.poi.util.HexDump;
import org.apache.poi.util.LittleEndian;
import org.apache.poi.util.POILogFactory;
import org.apache.poi.util.POILogger;

/* JADX INFO: loaded from: classes6.dex */
public class Property {
    protected long id;
    protected long type;
    protected Object value;

    private boolean typesAreEqual(long j, long j2) {
        if (j == j2) {
            return true;
        }
        if (j == 30 && j2 == 31) {
            return true;
        }
        return j2 == 30 && j == 31;
    }

    public long getID() {
        return this.id;
    }

    public long getType() {
        return this.type;
    }

    public Object getValue() {
        return this.value;
    }

    public Property(long j, long j2, Object obj) {
        this.id = j;
        this.type = j2;
        this.value = obj;
    }

    public Property(long j, byte[] bArr, long j2, int i, int i2) throws UnsupportedEncodingException {
        this.id = j;
        if (j == 0) {
            this.value = readDictionary(bArr, j2, i, i2);
            return;
        }
        int i3 = (int) j2;
        long uInt = LittleEndian.getUInt(bArr, i3);
        this.type = uInt;
        try {
            this.value = VariantSupport.read(bArr, i3 + 4, i, (int) uInt, i2);
        } catch (UnsupportedVariantTypeException e) {
            VariantSupport.writeUnsupportedTypeMessage(e);
            this.value = e.getValue();
        }
    }

    protected Property() {
    }

    protected Map readDictionary(byte[] bArr, long j, int i, int i2) throws UnsupportedEncodingException {
        long j2;
        long j3;
        if (j < 0 || j > bArr.length) {
            throw new HPSFRuntimeException("Illegal offset " + j + " while HPSF stream contains " + i + " bytes.");
        }
        int i3 = (int) j;
        long uInt = LittleEndian.getUInt(bArr, i3);
        int i4 = i3 + 4;
        HashMap map = new HashMap((int) uInt, 1.0f);
        for (int i5 = 0; i5 < uInt; i5++) {
            try {
                Long lValueOf = Long.valueOf(LittleEndian.getUInt(bArr, i4));
                long uInt2 = LittleEndian.getUInt(bArr, i4 + 4);
                int i6 = i4 + 8;
                StringBuffer stringBuffer = new StringBuffer();
                if (i2 == -1) {
                    j2 = 2;
                    stringBuffer.append(new String(bArr, i6, (int) uInt2));
                } else if (i2 == 1200) {
                    j2 = 2;
                    int i7 = (int) (uInt2 * 2);
                    byte[] bArr2 = new byte[i7];
                    for (int i8 = 0; i8 < i7; i8 += 2) {
                        int i9 = i6 + i8;
                        bArr2[i8] = bArr[i9 + 1];
                        bArr2[i8 + 1] = bArr[i9];
                    }
                    stringBuffer.append(new String(bArr2, 0, i7, VariantSupport.codepageToEncoding(i2)));
                } else {
                    j2 = 2;
                    stringBuffer.append(new String(bArr, i6, (int) uInt2, VariantSupport.codepageToEncoding(i2)));
                }
                while (stringBuffer.length() > 0 && stringBuffer.charAt(stringBuffer.length() - 1) == 0) {
                    stringBuffer.setLength(stringBuffer.length() - 1);
                }
                if (i2 == 1200) {
                    if (uInt2 % j2 == 1) {
                        uInt2++;
                    }
                    j3 = i6;
                    uInt2 += uInt2;
                } else {
                    j3 = i6;
                }
                i4 = (int) (j3 + uInt2);
                map.put(lValueOf, stringBuffer.toString());
            } catch (RuntimeException e) {
                POILogFactory.getLogger(getClass()).log(POILogger.WARN, (Object) ("The property set's dictionary contains bogus data. All dictionary entries starting with the one with ID " + this.id + " will be ignored."), (Throwable) e);
                return map;
            }
        }
        return map;
    }

    protected int getSize() throws WritingNotSupportedException {
        int variantLength = VariantSupport.getVariantLength(this.type);
        if (variantLength < 0) {
            if (variantLength == -2) {
                throw new WritingNotSupportedException(this.type, null);
            }
            int i = (int) this.type;
            if (i != 0) {
                if (i == 30) {
                    int length = ((String) this.value).length() + 1;
                    int i2 = length % 4;
                    if (i2 > 0) {
                        length += 4 - i2;
                    }
                    return variantLength + length;
                }
                throw new WritingNotSupportedException(this.type, this.value);
            }
        }
        return variantLength;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof Property)) {
            return false;
        }
        Property property = (Property) obj;
        Object value = property.getValue();
        long id = property.getID();
        long j = this.id;
        if (j == id && (j == 0 || typesAreEqual(this.type, property.getType()))) {
            Object obj2 = this.value;
            if (obj2 == null && value == null) {
                return true;
            }
            if (obj2 != null && value != null) {
                Class<?> cls = obj2.getClass();
                Class<?> cls2 = value.getClass();
                if (!cls.isAssignableFrom(cls2) && !cls2.isAssignableFrom(cls)) {
                    return false;
                }
                Object obj3 = this.value;
                if (obj3 instanceof byte[]) {
                    return Util.equal((byte[]) obj3, (byte[]) value);
                }
                return obj3.equals(value);
            }
        }
        return false;
    }

    public int hashCode() {
        long jHashCode = this.id + this.type;
        Object obj = this.value;
        if (obj != null) {
            jHashCode += (long) obj.hashCode();
        }
        return (int) (jHashCode & 4294967295L);
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(getClass().getName());
        stringBuffer.append("[id: ");
        stringBuffer.append(getID());
        stringBuffer.append(", type: ");
        stringBuffer.append(getType());
        Object value = getValue();
        stringBuffer.append(", value: ");
        stringBuffer.append(value.toString());
        if (value instanceof String) {
            String str = (String) value;
            int length = str.length();
            byte[] bArr = new byte[length * 2];
            for (int i = 0; i < length; i++) {
                char cCharAt = str.charAt(i);
                int i2 = i * 2;
                bArr[i2] = (byte) ((65280 & cCharAt) >> 8);
                bArr[i2 + 1] = (byte) (cCharAt & 255);
            }
            String strDump = HexDump.dump(bArr, 0L, 0);
            stringBuffer.append(" [");
            stringBuffer.append(strDump);
            stringBuffer.append("]");
        }
        stringBuffer.append(AbstractJsonLexerKt.END_LIST);
        return stringBuffer.toString();
    }
}
