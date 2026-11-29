package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.time.ZoneOffset;

/* JADX INFO: loaded from: classes6.dex */
public class ZoneOffsetAdapter implements Serializable {
    private final ZoneOffset offset;

    public ZoneOffsetAdapter(ZoneOffset zoneOffset) {
        this.offset = zoneOffset;
    }

    public ZoneOffset getOffset() {
        return this.offset;
    }

    public String toString() {
        ZoneOffset zoneOffset = this.offset;
        if (zoneOffset != null) {
            int iAbs = Math.abs(zoneOffset.getTotalSeconds()) / 3600;
            if (this.offset.getTotalSeconds() < 0) {
                iAbs = -iAbs;
            }
            int iAbs2 = (Math.abs(this.offset.getTotalSeconds()) % 3600) / 60;
            int iAbs3 = (Math.abs(this.offset.getTotalSeconds()) % 3600) % 60;
            return iAbs3 > 0 ? String.format("%+03d%02d%02d", Integer.valueOf(iAbs), Integer.valueOf(iAbs2), Integer.valueOf(iAbs3)) : String.format("%+03d%02d", Integer.valueOf(iAbs), Integer.valueOf(iAbs2));
        }
        return "";
    }

    public static ZoneOffset from(UtcOffset utcOffset) {
        return ZoneOffset.of(utcOffset.toString());
    }
}
