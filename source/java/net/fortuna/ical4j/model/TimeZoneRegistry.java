package net.fortuna.ical4j.model;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface TimeZoneRegistry {
    void clear();

    TimeZone getTimeZone(String str);

    void register(TimeZone timeZone);

    void register(TimeZone timeZone, boolean z);
}
