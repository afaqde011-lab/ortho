package net.fortuna.ical4j.model;

import com.facebook.internal.ServerProtocol;
import java.io.IOException;
import java.io.InputStream;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.net.URLConnection;
import java.text.ParseException;
import java.time.DayOfWeek;
import java.time.LocalDateTime;
import java.time.Month;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.time.temporal.TemporalAdjuster;
import java.time.temporal.TemporalAdjusters;
import java.time.temporal.TemporalAmount;
import java.time.zone.ZoneOffsetTransition;
import java.time.zone.ZoneOffsetTransitionRule;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeSet;
import java.util.function.Function;
import java.util.function.Supplier;
import kotlinx.coroutines.time.TimeKt$$ExternalSyntheticApiModelOutline0;
import net.fortuna.ical4j.data.CalendarBuilder;
import net.fortuna.ical4j.data.ParserException;
import net.fortuna.ical4j.model.component.Daylight;
import net.fortuna.ical4j.model.component.Standard;
import net.fortuna.ical4j.model.component.VTimeZone;
import net.fortuna.ical4j.model.property.DtStart;
import net.fortuna.ical4j.model.property.RDate;
import net.fortuna.ical4j.model.property.RRule;
import net.fortuna.ical4j.model.property.TzId;
import net.fortuna.ical4j.model.property.TzOffsetFrom;
import net.fortuna.ical4j.model.property.TzOffsetTo;
import net.fortuna.ical4j.model.property.TzUrl;
import net.fortuna.ical4j.util.Configurator;
import net.fortuna.ical4j.util.ResourceLoader;
import net.fortuna.ical4j.util.TimeZoneCache;
import org.apache.commons.lang3.Validate;
import org.slf4j.LoggerFactory;

/* JADX INFO: loaded from: classes6.dex */
public class TimeZoneLoader {
    private static final String DATE_TIME_TPL = "yyyyMMdd'T'HHmmss";
    private static final String DEFAULT_TZ_CACHE_IMPL = "net.fortuna.ical4j.util.JCacheTimeZoneCache";
    private static final String MESSAGE_MISSING_DEFAULT_TZ_CACHE_IMPL = "Error loading default cache implementation. Please ensure the JCache API dependency is included in the classpath, or override the cache implementation (e.g. via configuration: net.fortuna.ical4j.timezone.cache.impl=net.fortuna.ical4j.util.MapTimeZoneCache)";
    private static final Standard NO_TRANSITIONS;
    private static final String RRULE_TPL = "FREQ=YEARLY;BYMONTH=%d;BYDAY=%d%s";
    private static final Set<String> TIMEZONE_DEFINITIONS;
    private static final String TZ_CACHE_IMPL = "net.fortuna.ical4j.timezone.cache.impl";
    private static final String UPDATE_CONNECT_TIMEOUT = "net.fortuna.ical4j.timezone.update.timeout.connect";
    private static final String UPDATE_ENABLED = "net.fortuna.ical4j.timezone.update.enabled";
    private static final String UPDATE_PROXY_ENABLED = "net.fortuna.ical4j.timezone.update.proxy.enabled";
    private static final String UPDATE_PROXY_HOST = "net.fortuna.ical4j.timezone.update.proxy.host";
    private static final String UPDATE_PROXY_PORT = "net.fortuna.ical4j.timezone.update.proxy.port";
    private static final String UPDATE_PROXY_TYPE = "net.fortuna.ical4j.timezone.update.proxy.type";
    private static final String UPDATE_READ_TIMEOUT = "net.fortuna.ical4j.timezone.update.timeout.read";
    private static Proxy proxy;
    private final TimeZoneCache cache;
    private final String resourcePrefix;

    static {
        HashSet hashSet = new HashSet();
        TIMEZONE_DEFINITIONS = hashSet;
        hashSet.addAll(Arrays.asList(TimeZone.getAvailableIDs()));
        Standard standard = new Standard();
        NO_TRANSITIONS = standard;
        TzOffsetFrom tzOffsetFrom = new TzOffsetFrom(ZoneOffset.UTC);
        TzOffsetTo tzOffsetTo = new TzOffsetTo(ZoneOffset.UTC);
        standard.getProperties().add(tzOffsetFrom);
        standard.getProperties().add(tzOffsetTo);
        DtStart dtStart = new DtStart();
        dtStart.setDate(new DateTime(0L));
        standard.getProperties().add(dtStart);
        try {
            if (ServerProtocol.DIALOG_RETURN_SCOPES_TRUE.equals(Configurator.getProperty(UPDATE_PROXY_ENABLED).orElse("false"))) {
                proxy = new Proxy((Proxy.Type) Configurator.getEnumProperty(Proxy.Type.class, UPDATE_PROXY_TYPE).orElse(Proxy.Type.DIRECT), new InetSocketAddress((String) Configurator.getProperty(UPDATE_PROXY_HOST).orElse(""), ((Integer) Configurator.getIntProperty(UPDATE_PROXY_PORT).orElse(-1)).intValue()));
            }
        } catch (Throwable th) {
            LoggerFactory.getLogger((Class<?>) TimeZoneLoader.class).warn("Error loading proxy server configuration: " + th.getMessage());
        }
    }

    public TimeZoneLoader(String str) {
        this(str, cacheInit());
    }

    public TimeZoneLoader(String str, TimeZoneCache timeZoneCache) {
        this.resourcePrefix = str;
        this.cache = timeZoneCache;
    }

    public VTimeZone loadVTimeZone(String str) throws ParserException, IOException, ParseException {
        Validate.notBlank(str, "Invalid TimeZone ID: [%s]", str);
        if (!this.cache.containsId(str)) {
            URL resource = ResourceLoader.getResource(this.resourcePrefix + str + ".ics");
            if (resource != null) {
                InputStream inputStreamOpenStream = resource.openStream();
                try {
                    VTimeZone vTimeZone = (VTimeZone) new CalendarBuilder().build(inputStreamOpenStream).getComponent(Component.VTIMEZONE);
                    if (!"false".equals(Configurator.getProperty(UPDATE_ENABLED).orElse(ServerProtocol.DIALOG_RETURN_SCOPES_TRUE))) {
                        VTimeZone vTimeZoneUpdateDefinition = updateDefinition(vTimeZone);
                        if (inputStreamOpenStream != null) {
                            inputStreamOpenStream.close();
                        }
                        return vTimeZoneUpdateDefinition;
                    }
                    if (vTimeZone != null) {
                        this.cache.putIfAbsent(str, vTimeZone);
                    }
                    if (inputStreamOpenStream != null) {
                        inputStreamOpenStream.close();
                    }
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        if (inputStreamOpenStream != null) {
                            try {
                                inputStreamOpenStream.close();
                            } catch (Throwable th3) {
                                th.addSuppressed(th3);
                            }
                        }
                        throw th2;
                    }
                }
            } else {
                return generateTimezoneForId(str);
            }
        }
        return this.cache.getTimezone(str);
    }

    private VTimeZone updateDefinition(VTimeZone vTimeZone) throws ParserException, IOException {
        URLConnection uRLConnectionOpenConnection;
        Proxy proxy2;
        TzUrl timeZoneUrl = vTimeZone.getTimeZoneUrl();
        if (timeZoneUrl != null) {
            int iIntValue = ((Integer) Configurator.getIntProperty(UPDATE_CONNECT_TIMEOUT).orElse(0)).intValue();
            int iIntValue2 = ((Integer) Configurator.getIntProperty(UPDATE_READ_TIMEOUT).orElse(0)).intValue();
            URL url = timeZoneUrl.getUri().toURL();
            if (ServerProtocol.DIALOG_RETURN_SCOPES_TRUE.equals(Configurator.getProperty(UPDATE_PROXY_ENABLED).orElse("false")) && (proxy2 = proxy) != null) {
                uRLConnectionOpenConnection = url.openConnection(proxy2);
            } else {
                uRLConnectionOpenConnection = url.openConnection();
            }
            uRLConnectionOpenConnection.setConnectTimeout(iIntValue);
            uRLConnectionOpenConnection.setReadTimeout(iIntValue2);
            VTimeZone vTimeZone2 = (VTimeZone) new CalendarBuilder().build(uRLConnectionOpenConnection.getInputStream()).getComponent(Component.VTIMEZONE);
            if (vTimeZone2 != null) {
                return vTimeZone2;
            }
        }
        return vTimeZone;
    }

    private static VTimeZone generateTimezoneForId(String str) throws ParseException {
        if (!TIMEZONE_DEFINITIONS.contains(str)) {
            return null;
        }
        java.util.TimeZone timeZone = java.util.TimeZone.getTimeZone(str);
        ZoneId zoneIdOf = ZoneId.of(timeZone.getID(), ZoneId.SHORT_IDS);
        int rawOffset = timeZone.getRawOffset() / 1000;
        VTimeZone vTimeZone = new VTimeZone();
        vTimeZone.getProperties().add(new TzId(str));
        addTransitions(zoneIdOf, vTimeZone, rawOffset);
        addTransitionRules(zoneIdOf, rawOffset, vTimeZone);
        if (vTimeZone.getObservances() != null && !vTimeZone.getObservances().isEmpty()) {
            return vTimeZone;
        }
        vTimeZone.getObservances().add(NO_TRANSITIONS);
        return vTimeZone;
    }

    private static void addTransitionRules(ZoneId zoneId, int i, VTimeZone vTimeZone) {
        if (!zoneId.getRules().getTransitions().isEmpty()) {
            Collections.min(zoneId.getRules().getTransitions(), Comparator.comparing(new Function() { // from class: net.fortuna.ical4j.model.TimeZoneLoader$$ExternalSyntheticLambda27
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((ZoneOffsetTransition) obj).getDateTimeBefore();
                }
            }));
        }
        LocalDateTime localDateTimeNow = LocalDateTime.now(zoneId);
        Iterator it2 = zoneId.getRules().getTransitionRules().iterator();
        while (it2.hasNext()) {
            ZoneOffsetTransitionRule zoneOffsetTransitionRuleM9389m = TimeKt$$ExternalSyntheticApiModelOutline0.m9389m(it2.next());
            int value = zoneOffsetTransitionRuleM9389m.getMonth().getValue();
            DayOfWeek dayOfWeek = zoneOffsetTransitionRuleM9389m.getDayOfWeek();
            LocalDateTime localDateTimeWith = LocalDateTime.now(zoneId).with(TemporalAdjusters.firstInMonth(dayOfWeek)).withMonth(value).with((TemporalAdjuster) zoneOffsetTransitionRuleM9389m.getLocalTime());
            Month month = localDateTimeWith.getMonth();
            TreeSet treeSet = new TreeSet();
            do {
                treeSet.add(Integer.valueOf(localDateTimeWith.getDayOfMonth()));
                localDateTimeWith = localDateTimeWith.plus((TemporalAmount) java.time.Period.ofWeeks(1));
            } while (localDateTimeWith.getMonth() == month);
            Integer num = (Integer) treeSet.ceiling(Integer.valueOf(zoneOffsetTransitionRuleM9389m.getDayOfMonthIndicator()));
            if (num == null) {
                num = (Integer) treeSet.last();
            }
            Iterator it3 = treeSet.iterator();
            int size = 0;
            while (it3.hasNext() && it3.next() != num) {
                size++;
            }
            if (size >= 3) {
                size -= treeSet.size();
            }
            String str = String.format(RRULE_TPL, Integer.valueOf(value), Integer.valueOf(size), dayOfWeek.name().substring(0, 2));
            try {
                TzOffsetFrom tzOffsetFrom = new TzOffsetFrom(zoneOffsetTransitionRuleM9389m.getOffsetBefore());
                TzOffsetTo tzOffsetTo = new TzOffsetTo(zoneOffsetTransitionRuleM9389m.getOffsetAfter());
                RRule rRule = new RRule(str);
                Component daylight = zoneOffsetTransitionRuleM9389m.getOffsetAfter().getTotalSeconds() > i ? new Daylight() : new Standard();
                daylight.getProperties().add(tzOffsetFrom);
                daylight.getProperties().add(tzOffsetTo);
                daylight.getProperties().add(rRule);
                daylight.getProperties().add(new DtStart(localDateTimeNow.withMonth(zoneOffsetTransitionRuleM9389m.getMonth().getValue()).withDayOfMonth(zoneOffsetTransitionRuleM9389m.getDayOfMonthIndicator()).with((TemporalAdjuster) zoneOffsetTransitionRuleM9389m.getDayOfWeek()).format(DateTimeFormatter.ofPattern(DATE_TIME_TPL))));
                vTimeZone.getObservances().add(daylight);
            } catch (ParseException e) {
                throw new RuntimeException(e);
            }
        }
    }

    private static void addTransitions(ZoneId zoneId, VTimeZone vTimeZone, int i) throws ParseException {
        HashMap map = new HashMap();
        Iterator it2 = zoneId.getRules().getTransitions().iterator();
        while (it2.hasNext()) {
            ZoneOffsetTransition zoneOffsetTransitionM9388m = TimeKt$$ExternalSyntheticApiModelOutline0.m9388m(it2.next());
            ((Set) map.computeIfAbsent(ZoneOffsetKey.of(zoneOffsetTransitionM9388m.getOffsetBefore(), zoneOffsetTransitionM9388m.getOffsetAfter()), new Function() { // from class: net.fortuna.ical4j.model.TimeZoneLoader$$ExternalSyntheticLambda26
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return TimeZoneLoader.lambda$addTransitions$0((TimeZoneLoader.ZoneOffsetKey) obj);
                }
            })).add(zoneOffsetTransitionM9388m);
        }
        for (Map.Entry entry : map.entrySet()) {
            Component daylight = ((ZoneOffsetKey) entry.getKey()).offsetAfter.getTotalSeconds() > i ? new Daylight() : new Standard();
            DtStart dtStart = new DtStart(TimeKt$$ExternalSyntheticApiModelOutline0.m9388m(Collections.min((Collection) entry.getValue())).getDateTimeBefore().format(DateTimeFormatter.ofPattern(DATE_TIME_TPL)));
            TzOffsetFrom tzOffsetFrom = new TzOffsetFrom(((ZoneOffsetKey) entry.getKey()).offsetBefore);
            TzOffsetTo tzOffsetTo = new TzOffsetTo(((ZoneOffsetKey) entry.getKey()).offsetAfter);
            daylight.getProperties().add(dtStart);
            daylight.getProperties().add(tzOffsetFrom);
            daylight.getProperties().add(tzOffsetTo);
            Iterator it3 = ((Set) entry.getValue()).iterator();
            while (it3.hasNext()) {
                daylight.getProperties().add(new RDate(new ParameterList(), TimeKt$$ExternalSyntheticApiModelOutline0.m9388m(it3.next()).getDateTimeBefore().format(DateTimeFormatter.ofPattern(DATE_TIME_TPL))));
            }
            vTimeZone.getObservances().add(daylight);
        }
    }

    static /* synthetic */ Set lambda$addTransitions$0(ZoneOffsetKey zoneOffsetKey) {
        return new HashSet(1);
    }

    private static TimeZoneCache cacheInit() {
        return (TimeZoneCache) Configurator.getObjectProperty(TZ_CACHE_IMPL).orElseGet(new Supplier() { // from class: net.fortuna.ical4j.model.TimeZoneLoader$$ExternalSyntheticLambda28
            @Override // java.util.function.Supplier
            public final Object get() {
                return TimeZoneLoader.lambda$cacheInit$1();
            }
        });
    }

    static /* synthetic */ TimeZoneCache lambda$cacheInit$1() {
        try {
            return (TimeZoneCache) Class.forName(DEFAULT_TZ_CACHE_IMPL).newInstance();
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoClassDefFoundError e) {
            throw new RuntimeException(MESSAGE_MISSING_DEFAULT_TZ_CACHE_IMPL, e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class ZoneOffsetKey {
        private final ZoneOffset offsetAfter;
        private final ZoneOffset offsetBefore;

        private ZoneOffsetKey(ZoneOffset zoneOffset, ZoneOffset zoneOffset2) {
            this.offsetBefore = zoneOffset;
            this.offsetAfter = zoneOffset2;
        }

        public boolean equals(Object obj) {
            if (obj == null) {
                return true;
            }
            if (!(obj instanceof ZoneOffsetKey)) {
                return false;
            }
            ZoneOffsetKey zoneOffsetKey = (ZoneOffsetKey) obj;
            return Objects.equals(this.offsetBefore, zoneOffsetKey.offsetBefore) && Objects.equals(this.offsetAfter, zoneOffsetKey.offsetAfter);
        }

        public int hashCode() {
            ZoneOffset zoneOffset = this.offsetBefore;
            int iHashCode = (zoneOffset == null ? 1 : zoneOffset.hashCode()) * 31;
            ZoneOffset zoneOffset2 = this.offsetAfter;
            return iHashCode * (zoneOffset2 != null ? zoneOffset2.hashCode() : 1);
        }

        static ZoneOffsetKey of(ZoneOffset zoneOffset, ZoneOffset zoneOffset2) {
            return new ZoneOffsetKey(zoneOffset, zoneOffset2);
        }
    }
}
