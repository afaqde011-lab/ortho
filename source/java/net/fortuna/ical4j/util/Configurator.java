package net.fortuna.ical4j.util;

import com.ibm.icu.text.UnicodeSet$;
import java.io.IOException;
import java.io.InputStream;
import java.util.Optional;
import java.util.Properties;
import kotlinx.coroutines.time.TimeKt$;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class Configurator {
    private static final Properties CONFIG;
    private static final Logger LOG = LoggerFactory.getLogger((Class<?>) Configurator.class);

    static {
        Properties properties = new Properties();
        CONFIG = properties;
        try {
            InputStream resourceAsStream = ResourceLoader.getResourceAsStream("ical4j.properties");
            try {
                properties.load(resourceAsStream);
                if (resourceAsStream != null) {
                    resourceAsStream.close();
                }
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    if (resourceAsStream != null) {
                        try {
                            resourceAsStream.close();
                        } catch (Throwable th3) {
                            th.addSuppressed(th3);
                        }
                    }
                    throw th2;
                }
            }
        } catch (IOException | NullPointerException unused) {
            LOG.info("ical4j.properties not found.");
        }
    }

    private Configurator() {
    }

    public static <T extends Enum<T>> Optional<T> getEnumProperty(Class<T> cls, String str) {
        Optional<String> property = getProperty(str);
        if (!UnicodeSet$.ExternalSyntheticApiModelOutline0.m(property)) {
            return Optional.empty();
        }
        try {
            return Optional.of(Enum.valueOf(cls, (String) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(property)));
        } catch (IllegalArgumentException e) {
            LOG.info(String.format("Invalid configuration value: %s", str), (Throwable) e);
            return Optional.empty();
        }
    }

    public static Optional<Integer> getIntProperty(String str) {
        Optional<String> property = getProperty(str);
        if (!UnicodeSet$.ExternalSyntheticApiModelOutline0.m(property)) {
            return Optional.empty();
        }
        try {
            return Optional.of(Integer.valueOf(Integer.parseInt((String) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(property))));
        } catch (NumberFormatException e) {
            LOG.info(String.format("Invalid configuration value: %s", str), (Throwable) e);
            return Optional.empty();
        }
    }

    public static <T> Optional<T> getObjectProperty(String str) {
        Optional<String> property = getProperty(str);
        if (!UnicodeSet$.ExternalSyntheticApiModelOutline0.m(property)) {
            return Optional.empty();
        }
        try {
            return Optional.of(Class.forName((String) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(property)).newInstance());
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e) {
            LOG.info(String.format("Invalid configuration value: %s", str), e);
            return Optional.empty();
        }
    }

    public static Optional<String> getProperty(String str) {
        String property = CONFIG.getProperty(str);
        if (property == null) {
            property = System.getProperty(str);
        }
        return TimeKt$.ExternalSyntheticApiModelOutline0.m(property);
    }
}
