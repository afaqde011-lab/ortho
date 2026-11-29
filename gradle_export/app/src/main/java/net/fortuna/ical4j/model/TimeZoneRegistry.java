package net.fortuna.ical4j.model;

/* JADX INFO: loaded from: classes6.dex */
public interface TimeZoneRegistry {
    void clear();

    TimeZone getTimeZone(String str);

    void register(TimeZone timeZone);

    void register(TimeZone timeZone, boolean z);
}
