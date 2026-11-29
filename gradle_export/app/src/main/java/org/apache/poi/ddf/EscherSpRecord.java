package org.apache.poi.ddf;

import org.apache.poi.util.HexDump;
import org.apache.poi.util.LittleEndian;

/* JADX INFO: loaded from: classes6.dex */
public class EscherSpRecord extends EscherRecord {
    public static final int FLAG_BACKGROUND = 1024;
    public static final int FLAG_CHILD = 2;
    public static final int FLAG_CONNECTOR = 256;
    public static final int FLAG_DELETED = 8;
    public static final int FLAG_FLIPHORIZ = 64;
    public static final int FLAG_FLIPVERT = 128;
    public static final int FLAG_GROUP = 1;
    public static final int FLAG_HASSHAPETYPE = 2048;
    public static final int FLAG_HAVEANCHOR = 512;
    public static final int FLAG_HAVEMASTER = 32;
    public static final int FLAG_OLESHAPE = 16;
    public static final int FLAG_PATRIARCH = 4;
    public static final String RECORD_DESCRIPTION = "MsofbtSp";
    public static final short RECORD_ID = -4086;
    private int field_1_shapeId;
    private int field_2_flags;

    @Override // org.apache.poi.ddf.EscherRecord
    public short getRecordId() {
        return RECORD_ID;
    }

    @Override // org.apache.poi.ddf.EscherRecord
    public int getRecordSize() {
        return 16;
    }

    @Override // org.apache.poi.ddf.EscherRecord
    public int fillFields(byte[] bArr, int i, EscherRecordFactory escherRecordFactory) {
        readHeader(bArr, i);
        this.field_1_shapeId = LittleEndian.getInt(bArr, i + 8);
        this.field_2_flags = LittleEndian.getInt(bArr, i + 12);
        return getRecordSize();
    }

    @Override // org.apache.poi.ddf.EscherRecord
    public int serialize(int i, byte[] bArr, EscherSerializationListener escherSerializationListener) {
        escherSerializationListener.beforeRecordSerialize(i, getRecordId(), this);
        LittleEndian.putShort(bArr, i, getOptions());
        LittleEndian.putShort(bArr, i + 2, getRecordId());
        LittleEndian.putInt(bArr, i + 4, 8);
        LittleEndian.putInt(bArr, i + 8, this.field_1_shapeId);
        LittleEndian.putInt(bArr, i + 12, this.field_2_flags);
        escherSerializationListener.afterRecordSerialize(i + getRecordSize(), getRecordId(), getRecordSize(), this);
        return 16;
    }

    @Override // org.apache.poi.ddf.EscherRecord
    public String getRecordName() {
        return "Sp";
    }

    public String toString() {
        String property = System.getProperty("line.separator");
        return getClass().getName() + ":" + property + "  RecordId: 0x" + HexDump.toHex(RECORD_ID) + property + "  Options: 0x" + HexDump.toHex(getOptions()) + property + "  ShapeId: " + this.field_1_shapeId + property + "  Flags: " + decodeFlags(this.field_2_flags) + " (0x" + HexDump.toHex(this.field_2_flags) + ")" + property;
    }

    private String decodeFlags(int i) {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        StringBuffer stringBuffer = new StringBuffer();
        String str11 = "";
        stringBuffer.append((i & 1) != 0 ? "|GROUP" : "");
        if ((i & 2) == 0) {
            str = "";
        } else {
            str = "|CHILD";
        }
        stringBuffer.append(str);
        if ((i & 4) == 0) {
            str2 = "";
        } else {
            str2 = "|PATRIARCH";
        }
        stringBuffer.append(str2);
        if ((i & 8) == 0) {
            str3 = "";
        } else {
            str3 = "|DELETED";
        }
        stringBuffer.append(str3);
        if ((i & 16) == 0) {
            str4 = "";
        } else {
            str4 = "|OLESHAPE";
        }
        stringBuffer.append(str4);
        if ((i & 32) == 0) {
            str5 = "";
        } else {
            str5 = "|HAVEMASTER";
        }
        stringBuffer.append(str5);
        if ((i & 64) == 0) {
            str6 = "";
        } else {
            str6 = "|FLIPHORIZ";
        }
        stringBuffer.append(str6);
        if ((i & 128) == 0) {
            str7 = "";
        } else {
            str7 = "|FLIPVERT";
        }
        stringBuffer.append(str7);
        if ((i & 256) == 0) {
            str8 = "";
        } else {
            str8 = "|CONNECTOR";
        }
        stringBuffer.append(str8);
        if ((i & 512) == 0) {
            str9 = "";
        } else {
            str9 = "|HAVEANCHOR";
        }
        stringBuffer.append(str9);
        if ((i & 1024) == 0) {
            str10 = "";
        } else {
            str10 = "|BACKGROUND";
        }
        stringBuffer.append(str10);
        if ((i & 2048) != 0) {
            str11 = "|HASSHAPETYPE";
        }
        stringBuffer.append(str11);
        if (stringBuffer.length() > 0) {
            stringBuffer.deleteCharAt(0);
        }
        return stringBuffer.toString();
    }

    public int getShapeId() {
        return this.field_1_shapeId;
    }

    public void setShapeId(int i) {
        this.field_1_shapeId = i;
    }

    public int getFlags() {
        return this.field_2_flags;
    }

    public void setFlags(int i) {
        this.field_2_flags = i;
    }
}
