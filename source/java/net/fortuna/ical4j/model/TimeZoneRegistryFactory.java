package net.fortuna.ical4j.model;

import kotlin.io.path.PathTreeWalk$;
import net.fortuna.ical4j.util.Configurator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class TimeZoneRegistryFactory {
    public static final String KEY_FACTORY_CLASS = "net.fortuna.ical4j.timezone.registry";
    private static TimeZoneRegistryFactory instance = (TimeZoneRegistryFactory) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getObjectProperty(KEY_FACTORY_CLASS), new DefaultTimeZoneRegistryFactory());

    public static TimeZoneRegistryFactory getInstance() {
        return instance;
    }

    public abstract TimeZoneRegistry createRegistry();
}
