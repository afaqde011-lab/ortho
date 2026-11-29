package net.fortuna.ical4j.model;

import androidx.compose.material3.internal.Listener$;
import com.huawei.hms.push.g$;
import com.ibm.icu.text.UnicodeSet$;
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
import java.time.zone.ZoneOffsetTransition;
import java.time.zone.ZoneOffsetTransitionRule;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeSet;
import java.util.function.Function;
import java.util.function.Supplier;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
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

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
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

    /* JADX INFO: Access modifiers changed from: private */
    static class ZoneOffsetKey {
        private final ZoneOffset offsetAfter;
        private final ZoneOffset offsetBefore;

        private ZoneOffsetKey(ZoneOffset zoneOffset, ZoneOffset zoneOffset2) {
            this.offsetBefore = zoneOffset;
            this.offsetAfter = zoneOffset2;
        }

        static ZoneOffsetKey of(ZoneOffset zoneOffset, ZoneOffset zoneOffset2) {
            return new ZoneOffsetKey(zoneOffset, zoneOffset2);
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
            int iM = (zoneOffset == null ? 1 : TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffset)) * 31;
            ZoneOffset zoneOffset2 = this.offsetAfter;
            return iM * (zoneOffset2 != null ? TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffset2) : 1);
        }
    }

    static {
        HashSet hashSet = new HashSet();
        TIMEZONE_DEFINITIONS = hashSet;
        hashSet.addAll(Arrays.asList(TimeZone.getAvailableIDs()));
        Standard standard = new Standard();
        NO_TRANSITIONS = standard;
        TzOffsetFrom tzOffsetFrom = new TzOffsetFrom(Listener$.ExternalSyntheticApiModelOutline0.m());
        TzOffsetTo tzOffsetTo = new TzOffsetTo(Listener$.ExternalSyntheticApiModelOutline0.m());
        standard.getProperties().add(tzOffsetFrom);
        standard.getProperties().add(tzOffsetTo);
        DtStart dtStart = new DtStart();
        dtStart.setDate(new DateTime(0L));
        standard.getProperties().add(dtStart);
        try {
            if ("true".equals(PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getProperty(UPDATE_PROXY_ENABLED), "false"))) {
                proxy = new Proxy((Proxy.Type) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getEnumProperty(Proxy.Type.class, UPDATE_PROXY_TYPE), Proxy.Type.DIRECT), new InetSocketAddress((String) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getProperty(UPDATE_PROXY_HOST), ""), ((Integer) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getIntProperty(UPDATE_PROXY_PORT), -1)).intValue()));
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

    private static void addTransitionRules(ZoneId zoneId, int i, VTimeZone vTimeZone) {
        if (!TimeKt$.ExternalSyntheticApiModelOutline0.m(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zoneId)).isEmpty()) {
            Collections.min(TimeKt$.ExternalSyntheticApiModelOutline0.m(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zoneId)), TimeKt$.ExternalSyntheticApiModelOutline0.m(new Function() { // from class: net.fortuna.ical4j.model.TimeZoneLoader$$ExternalSyntheticLambda27
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return TimeKt$.ExternalSyntheticApiModelOutline0.m((ZoneOffsetTransition) obj);
                }
            }));
        }
        LocalDateTime localDateTimeM = TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneId);
        Iterator it = TimeKt$.ExternalSyntheticApiModelOutline0.m$1(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zoneId)).iterator();
        while (it.hasNext()) {
            ZoneOffsetTransitionRule zoneOffsetTransitionRuleM = TimeKt$.ExternalSyntheticApiModelOutline0.m(it.next());
            int iM = Listener$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffsetTransitionRuleM));
            DayOfWeek dayOfWeekM = TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffsetTransitionRuleM);
            LocalDateTime localDateTimeM2 = TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneId), TimeKt$.ExternalSyntheticApiModelOutline0.m(dayOfWeekM)), iM), TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffsetTransitionRuleM));
            Month monthM = TimeKt$.ExternalSyntheticApiModelOutline0.m(localDateTimeM2);
            TreeSet treeSet = new TreeSet();
            do {
                treeSet.add(Integer.valueOf(TimeKt$.ExternalSyntheticApiModelOutline0.m(localDateTimeM2)));
                localDateTimeM2 = TimeKt$.ExternalSyntheticApiModelOutline0.m(localDateTimeM2, TimeKt$.ExternalSyntheticApiModelOutline0.m$1(1));
            } while (TimeKt$.ExternalSyntheticApiModelOutline0.m(localDateTimeM2) == monthM);
            Integer num = (Integer) treeSet.ceiling(Integer.valueOf(TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffsetTransitionRuleM)));
            if (num == null) {
                num = (Integer) treeSet.last();
            }
            Iterator it2 = treeSet.iterator();
            int size = 0;
            while (it2.hasNext() && it2.next() != num) {
                size++;
            }
            if (size >= 3) {
                size -= treeSet.size();
            }
            String str = String.format(RRULE_TPL, Integer.valueOf(iM), Integer.valueOf(size), TimeKt$.ExternalSyntheticApiModelOutline0.m(dayOfWeekM).substring(0, 2));
            try {
                TzOffsetFrom tzOffsetFrom = new TzOffsetFrom(TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffsetTransitionRuleM));
                TzOffsetTo tzOffsetTo = new TzOffsetTo(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(zoneOffsetTransitionRuleM));
                RRule rRule = new RRule(str);
                Component daylight = UnicodeSet$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(zoneOffsetTransitionRuleM)) > i ? new Daylight() : new Standard();
                daylight.getProperties().add(tzOffsetFrom);
                daylight.getProperties().add(tzOffsetTo);
                daylight.getProperties().add(rRule);
                daylight.getProperties().add(new DtStart(g$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(localDateTimeM, Listener$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffsetTransitionRuleM))), TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffsetTransitionRuleM)), TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffsetTransitionRuleM)), Listener$.ExternalSyntheticApiModelOutline0.m(DATE_TIME_TPL))));
                vTimeZone.getObservances().add(daylight);
            } catch (ParseException e) {
                throw new RuntimeException(e);
            }
        }
    }

    private static void addTransitions(ZoneId zoneId, VTimeZone vTimeZone, int i) throws ParseException {
        HashMap map = new HashMap();
        Iterator it = TimeKt$.ExternalSyntheticApiModelOutline0.m(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(zoneId)).iterator();
        while (it.hasNext()) {
            ZoneOffsetTransition zoneOffsetTransitionM = TimeKt$.ExternalSyntheticApiModelOutline0.m(it.next());
            ((Set) TimeKt$.ExternalSyntheticApiModelOutline0.m(map, ZoneOffsetKey.of(TimeKt$.ExternalSyntheticApiModelOutline0.m(zoneOffsetTransitionM), TimeKt$.ExternalSyntheticApiModelOutline0.m$1(zoneOffsetTransitionM)), new Function() { // from class: net.fortuna.ical4j.model.TimeZoneLoader$$ExternalSyntheticLambda26
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return TimeZoneLoader.lambda$addTransitions$0((TimeZoneLoader.ZoneOffsetKey) obj);
                }
            })).add(zoneOffsetTransitionM);
        }
        for (Map.Entry entry : map.entrySet()) {
            Component daylight = UnicodeSet$.ExternalSyntheticApiModelOutline0.m(((ZoneOffsetKey) entry.getKey()).offsetAfter) > i ? new Daylight() : new Standard();
            DtStart dtStart = new DtStart(g$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(Collections.min((Collection) entry.getValue()))), Listener$.ExternalSyntheticApiModelOutline0.m(DATE_TIME_TPL)));
            TzOffsetFrom tzOffsetFrom = new TzOffsetFrom(((ZoneOffsetKey) entry.getKey()).offsetBefore);
            TzOffsetTo tzOffsetTo = new TzOffsetTo(((ZoneOffsetKey) entry.getKey()).offsetAfter);
            daylight.getProperties().add(dtStart);
            daylight.getProperties().add(tzOffsetFrom);
            daylight.getProperties().add(tzOffsetTo);
            Iterator it2 = ((Set) entry.getValue()).iterator();
            while (it2.hasNext()) {
                daylight.getProperties().add(new RDate(new ParameterList(), g$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(it2.next())), Listener$.ExternalSyntheticApiModelOutline0.m(DATE_TIME_TPL))));
            }
            vTimeZone.getObservances().add(daylight);
        }
    }

    private static TimeZoneCache cacheInit() {
        return (TimeZoneCache) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(Configurator.getObjectProperty(TZ_CACHE_IMPL), new Supplier() { // from class: net.fortuna.ical4j.model.TimeZoneLoader$$ExternalSyntheticLambda28
            @Override // java.util.function.Supplier
            public final Object get() {
                return TimeZoneLoader.lambda$cacheInit$1();
            }
        });
    }

    private static VTimeZone generateTimezoneForId(String str) throws ParseException {
        if (!TIMEZONE_DEFINITIONS.contains(str)) {
            return null;
        }
        java.util.TimeZone timeZone = java.util.TimeZone.getTimeZone(str);
        ZoneId zoneIdM = TimeKt$.ExternalSyntheticApiModelOutline0.m(timeZone.getID(), TimeKt$.ExternalSyntheticApiModelOutline0.m());
        int rawOffset = timeZone.getRawOffset() / 1000;
        VTimeZone vTimeZone = new VTimeZone();
        vTimeZone.getProperties().add(new TzId(str));
        addTransitions(zoneIdM, vTimeZone, rawOffset);
        addTransitionRules(zoneIdM, rawOffset, vTimeZone);
        if (vTimeZone.getObservances() != null && !vTimeZone.getObservances().isEmpty()) {
            return vTimeZone;
        }
        vTimeZone.getObservances().add(NO_TRANSITIONS);
        return vTimeZone;
    }

    static /* synthetic */ Set lambda$addTransitions$0(ZoneOffsetKey zoneOffsetKey) {
        return new HashSet(1);
    }

    static /* synthetic */ TimeZoneCache lambda$cacheInit$1() {
        try {
            return (TimeZoneCache) Class.forName(DEFAULT_TZ_CACHE_IMPL).newInstance();
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoClassDefFoundError e) {
            throw new RuntimeException(MESSAGE_MISSING_DEFAULT_TZ_CACHE_IMPL, e);
        }
    }

    private VTimeZone updateDefinition(VTimeZone vTimeZone) throws ParserException, IOException {
        Proxy proxy2;
        TzUrl timeZoneUrl = vTimeZone.getTimeZoneUrl();
        if (timeZoneUrl != null) {
            int iIntValue = ((Integer) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getIntProperty(UPDATE_CONNECT_TIMEOUT), 0)).intValue();
            int iIntValue2 = ((Integer) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getIntProperty(UPDATE_READ_TIMEOUT), 0)).intValue();
            URL url = timeZoneUrl.getUri().toURL();
            URLConnection uRLConnectionOpenConnection = (!"true".equals(PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getProperty(UPDATE_PROXY_ENABLED), "false")) || (proxy2 = proxy) == null) ? url.openConnection() : url.openConnection(proxy2);
            uRLConnectionOpenConnection.setConnectTimeout(iIntValue);
            uRLConnectionOpenConnection.setReadTimeout(iIntValue2);
            VTimeZone vTimeZone2 = (VTimeZone) new CalendarBuilder().build(uRLConnectionOpenConnection.getInputStream()).getComponent(Component.VTIMEZONE);
            if (vTimeZone2 != null) {
                return vTimeZone2;
            }
        }
        return vTimeZone;
    }

    public VTimeZone loadVTimeZone(String str) throws ParserException, IOException, ParseException {
        Validate.notBlank(str, "Invalid TimeZone ID: [%s]", str);
        if (!this.cache.containsId(str)) {
            URL resource = ResourceLoader.getResource(this.resourcePrefix + str + ".ics");
            if (resource == null) {
                return generateTimezoneForId(str);
            }
            InputStream inputStreamOpenStream = resource.openStream();
            try {
                VTimeZone vTimeZone = (VTimeZone) new CalendarBuilder().build(inputStreamOpenStream).getComponent(Component.VTIMEZONE);
                if (!"false".equals(PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getProperty(UPDATE_ENABLED), "true"))) {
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
        }
        return this.cache.getTimezone(str);
    }
}
