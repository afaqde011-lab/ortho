package net.fortuna.ical4j.model;

import com.ibm.icu.text.UnicodeSet$;
import java.io.Serializable;
import java.time.ZoneOffset;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ZoneOffsetAdapter implements Serializable {
    private final ZoneOffset offset;

    public ZoneOffsetAdapter(ZoneOffset zoneOffset) {
        this.offset = zoneOffset;
    }

    public static ZoneOffset from(UtcOffset utcOffset) {
        return ZoneOffset.of(utcOffset.toString());
    }

    public ZoneOffset getOffset() {
        return this.offset;
    }

    public String toString() {
        ZoneOffset zoneOffset = this.offset;
        if (zoneOffset == null) {
            return "";
        }
        int iAbs = Math.abs(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zoneOffset)) / 3600;
        if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m(this.offset) < 0) {
            iAbs = -iAbs;
        }
        int iAbs2 = (Math.abs(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(this.offset)) % 3600) / 60;
        int iAbs3 = (Math.abs(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(this.offset)) % 3600) % 60;
        return iAbs3 > 0 ? String.format("%+03d%02d%02d", Integer.valueOf(iAbs), Integer.valueOf(iAbs2), Integer.valueOf(iAbs3)) : String.format("%+03d%02d", Integer.valueOf(iAbs), Integer.valueOf(iAbs2));
    }
}
