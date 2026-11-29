package net.fortuna.ical4j.util;

import net.fortuna.ical4j.model.component.VTimeZone;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface TimeZoneCache {
    void clear();

    boolean containsId(String str);

    VTimeZone getTimezone(String str);

    boolean putIfAbsent(String str, VTimeZone vTimeZone);
}
