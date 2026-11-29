package org.apache.poi.ddf;

import java.lang.reflect.Constructor;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class DefaultEscherRecordFactory implements EscherRecordFactory {
    private static Class<?>[] escherRecordClasses;
    private static Map<Short, Constructor<? extends EscherRecord>> recordsMap;

    static {
        Class<?>[] clsArr = {EscherBSERecord.class, EscherOptRecord.class, EscherClientAnchorRecord.class, EscherDgRecord.class, EscherSpgrRecord.class, EscherSpRecord.class, EscherClientDataRecord.class, EscherDggRecord.class, EscherSplitMenuColorsRecord.class, EscherChildAnchorRecord.class, EscherTextboxRecord.class};
        escherRecordClasses = clsArr;
        recordsMap = recordsToMap(clsArr);
    }

    private static Map<Short, Constructor<? extends EscherRecord>> recordsToMap(Class<?>[] clsArr) {
        HashMap map = new HashMap();
        for (Class<?> cls : clsArr) {
            try {
                try {
                    map.put(Short.valueOf(cls.getField("RECORD_ID").getShort(null)), cls.getConstructor(null));
                } catch (NoSuchMethodException e) {
                    throw new RuntimeException(e);
                }
            } catch (IllegalAccessException e2) {
                throw new RuntimeException(e2);
            } catch (IllegalArgumentException e3) {
                throw new RuntimeException(e3);
            } catch (NoSuchFieldException e4) {
                throw new RuntimeException(e4);
            }
        }
        return map;
    }

    @Override // org.apache.poi.ddf.EscherRecordFactory
    public EscherRecord createRecord(byte[] bArr, int i) {
        EscherRecord escherBitmapBlip;
        EscherRecord.EscherRecordHeader header = EscherRecord.EscherRecordHeader.readHeader(bArr, i);
        if ((header.getOptions() & 15) == 15 && header.getRecordId() != -4083) {
            EscherContainerRecord escherContainerRecord = new EscherContainerRecord();
            escherContainerRecord.setRecordId(header.getRecordId());
            escherContainerRecord.setOptions(header.getOptions());
            return escherContainerRecord;
        }
        if (header.getRecordId() < -4072 || header.getRecordId() > -3817) {
            Constructor<? extends EscherRecord> constructor = recordsMap.get(Short.valueOf(header.getRecordId()));
            if (constructor == null) {
                return new UnknownEscherRecord();
            }
            try {
                EscherRecord escherRecordNewInstance = constructor.newInstance(null);
                escherRecordNewInstance.setRecordId(header.getRecordId());
                escherRecordNewInstance.setOptions(header.getOptions());
                return escherRecordNewInstance;
            } catch (Exception unused) {
                return new UnknownEscherRecord();
            }
        }
        if (header.getRecordId() == -4065 || header.getRecordId() == -4067 || header.getRecordId() == -4066) {
            escherBitmapBlip = new EscherBitmapBlip();
        } else {
            escherBitmapBlip = (header.getRecordId() == -4070 || header.getRecordId() == -4069 || header.getRecordId() == -4068) ? new EscherMetafileBlip() : new EscherBlipRecord();
        }
        escherBitmapBlip.setRecordId(header.getRecordId());
        escherBitmapBlip.setOptions(header.getOptions());
        return escherBitmapBlip;
    }
}
