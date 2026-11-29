package net.fortuna.ical4j.model;

/* JADX INFO: loaded from: classes6.dex */
public class DefaultTimeZoneRegistryFactory extends TimeZoneRegistryFactory {
    @Override // net.fortuna.ical4j.model.TimeZoneRegistryFactory
    public TimeZoneRegistry createRegistry() {
        return new TimeZoneRegistryImpl();
    }
}
