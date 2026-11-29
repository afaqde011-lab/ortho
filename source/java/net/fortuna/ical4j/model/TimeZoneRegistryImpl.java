package net.fortuna.ical4j.model;

import java.io.IOException;
import java.io.InputStream;
import java.text.ParseException;
import java.util.Map;
import java.util.Properties;
import java.util.concurrent.ConcurrentHashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import net.fortuna.ical4j.data.ParserException;
import net.fortuna.ical4j.model.component.VTimeZone;
import net.fortuna.ical4j.util.CompatibilityHints;
import net.fortuna.ical4j.util.ResourceLoader;
import org.apache.commons.lang3.Validate;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class TimeZoneRegistryImpl implements TimeZoneRegistry {
    private static final Properties ALIASES;
    private static final String DEFAULT_RESOURCE_PREFIX = "zoneinfo/";
    private final TimeZoneLoader timeZoneLoader;
    private Map<String, TimeZone> timezones;
    private static final Pattern TZ_ID_SUFFIX = Pattern.compile("(?<=/)[^/]*/[^/]*$");
    private static final Map<String, TimeZone> DEFAULT_TIMEZONES = new ConcurrentHashMap();

    static {
        Logger logger;
        StringBuilder sb;
        Logger logger2;
        StringBuilder sb2;
        Properties properties = new Properties();
        ALIASES = properties;
        InputStream resourceAsStream = null;
        try {
            try {
                resourceAsStream = ResourceLoader.getResourceAsStream("net/fortuna/ical4j/model/tz.alias");
                properties.load(resourceAsStream);
                if (resourceAsStream != null) {
                    try {
                        resourceAsStream.close();
                    } catch (IOException e) {
                        e = e;
                        logger = LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class);
                        sb = new StringBuilder("Error closing resource stream: ");
                        sb.append(e.getMessage());
                        logger.warn(sb.toString());
                    }
                }
            } catch (IOException e2) {
                LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error loading timezone aliases: " + e2.getMessage());
                if (resourceAsStream != null) {
                    try {
                        resourceAsStream.close();
                    } catch (IOException e3) {
                        e = e3;
                        logger = LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class);
                        sb = new StringBuilder("Error closing resource stream: ");
                        sb.append(e.getMessage());
                        logger.warn(sb.toString());
                    }
                }
            }
            try {
                try {
                    resourceAsStream = ResourceLoader.getResourceAsStream("tz.alias");
                    ALIASES.load(resourceAsStream);
                    if (resourceAsStream != null) {
                        try {
                        } catch (IOException e4) {
                            e = e4;
                            logger2 = LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class);
                            sb2 = new StringBuilder("Error closing resource stream: ");
                            sb2.append(e.getMessage());
                            logger2.warn(sb2.toString());
                        }
                    }
                } finally {
                    if (resourceAsStream != null) {
                        try {
                            resourceAsStream.close();
                        } catch (IOException e5) {
                            LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error closing resource stream: " + e5.getMessage());
                        }
                    }
                }
            } catch (IOException | NullPointerException e6) {
                LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).debug("Error loading custom timezone aliases: " + e6.getMessage());
                if (resourceAsStream != null) {
                    try {
                        resourceAsStream.close();
                    } catch (IOException e7) {
                        e = e7;
                        logger2 = LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class);
                        sb2 = new StringBuilder("Error closing resource stream: ");
                        sb2.append(e.getMessage());
                        logger2.warn(sb2.toString());
                    }
                }
            }
        } catch (Throwable th) {
            if (resourceAsStream != null) {
                try {
                    resourceAsStream.close();
                } catch (IOException e8) {
                    LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error closing resource stream: " + e8.getMessage());
                }
            }
            throw th;
        }
    }

    public TimeZoneRegistryImpl() {
        this(DEFAULT_RESOURCE_PREFIX);
    }

    public TimeZoneRegistryImpl(String str) {
        this.timeZoneLoader = new TimeZoneLoader(str);
        this.timezones = new ConcurrentHashMap();
    }

    @Override // net.fortuna.ical4j.model.TimeZoneRegistry
    public final void clear() {
        this.timezones.clear();
    }

    @Override // net.fortuna.ical4j.model.TimeZoneRegistry
    public final TimeZone getTimeZone(String str) {
        ParserException e;
        TimeZone timeZone;
        Validate.notBlank(str, "Invalid TimeZone ID: [%s]", str);
        TimeZone timeZone2 = this.timezones.get(str);
        if (timeZone2 != null) {
            return timeZone2;
        }
        Map<String, TimeZone> map = DEFAULT_TIMEZONES;
        TimeZone timeZone3 = map.get(str);
        if (timeZone3 != null) {
            return timeZone3;
        }
        String property = ALIASES.getProperty(str);
        if (property != null) {
            return getTimeZone(property);
        }
        synchronized (map) {
            TimeZone timeZone4 = map.get(str);
            if (timeZone4 == null) {
                try {
                    VTimeZone vTimeZoneLoadVTimeZone = this.timeZoneLoader.loadVTimeZone(str);
                    if (vTimeZoneLoadVTimeZone != null) {
                        timeZone = new TimeZone(vTimeZoneLoadVTimeZone);
                        try {
                            map.put(timeZone.getID(), timeZone);
                        } catch (IOException e2) {
                            e = e2;
                            LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error occurred loading VTimeZone", (Throwable) e);
                        } catch (ParserException e3) {
                            e = e3;
                            LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error occurred loading VTimeZone", (Throwable) e);
                        } catch (ParseException e4) {
                            e = e4;
                            LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error occurred loading VTimeZone", (Throwable) e);
                        }
                        timeZone4 = timeZone;
                    } else if (CompatibilityHints.isHintEnabled(CompatibilityHints.KEY_RELAXED_PARSING)) {
                        Matcher matcher = TZ_ID_SUFFIX.matcher(str);
                        if (matcher.find()) {
                            return getTimeZone(matcher.group());
                        }
                    }
                } catch (IOException e5) {
                    e = e5;
                    e = e;
                    timeZone = timeZone4;
                    LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error occurred loading VTimeZone", (Throwable) e);
                    timeZone4 = timeZone;
                    return timeZone4;
                } catch (ParseException e6) {
                    e = e6;
                    e = e;
                    timeZone = timeZone4;
                    LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error occurred loading VTimeZone", (Throwable) e);
                    timeZone4 = timeZone;
                    return timeZone4;
                } catch (ParserException e7) {
                    e = e7;
                    e = e;
                    timeZone = timeZone4;
                    LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error occurred loading VTimeZone", (Throwable) e);
                    timeZone4 = timeZone;
                    return timeZone4;
                }
            }
            return timeZone4;
        }
    }

    @Override // net.fortuna.ical4j.model.TimeZoneRegistry
    public final void register(TimeZone timeZone) {
        register(timeZone, false);
    }

    @Override // net.fortuna.ical4j.model.TimeZoneRegistry
    public final void register(TimeZone timeZone, boolean z) {
        if (!z) {
            this.timezones.put(timeZone.getID(), timeZone);
            return;
        }
        try {
            this.timezones.put(timeZone.getID(), new TimeZone(this.timeZoneLoader.loadVTimeZone(timeZone.getID())));
        } catch (IOException | ParseException | ParserException e) {
            LoggerFactory.getLogger((Class<?>) TimeZoneRegistryImpl.class).warn("Error occurred loading VTimeZone", e);
        }
    }
}
