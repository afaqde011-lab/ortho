package net.fortuna.ical4j.util;

import com.ibm.icu.text.UnicodeSet$;
import java.io.IOException;
import java.net.URL;
import java.nio.charset.Charset;
import java.nio.file.OpenOption;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import kotlin.io.path.PathTreeWalk$;
import net.fortuna.ical4j.data.CalendarBuilder;
import net.fortuna.ical4j.data.ParserException;
import net.fortuna.ical4j.model.Calendar;
import net.fortuna.ical4j.model.Component;
import net.fortuna.ical4j.model.ComponentList;
import net.fortuna.ical4j.model.ConstraintViolationException;
import net.fortuna.ical4j.model.IndexedComponentList;
import net.fortuna.ical4j.model.Property;
import net.fortuna.ical4j.model.component.CalendarComponent;
import net.fortuna.ical4j.model.component.VTimeZone;
import net.fortuna.ical4j.model.parameter.TzId;
import net.fortuna.ical4j.model.property.Method;
import net.fortuna.ical4j.model.property.Uid;
import org.apache.http.protocol.HTTP;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class Calendars {
    private Calendars() {
    }

    public static String getContentType(Calendar calendar, Charset charset) {
        StringBuilder sb = new StringBuilder("text/calendar");
        Method method = (Method) calendar.getProperty(Property.METHOD);
        if (method != null) {
            sb.append("; method=");
            sb.append(method.getValue());
        }
        if (charset != null) {
            sb.append(HTTP.CHARSET_PARAM);
            sb.append(charset);
        }
        return sb.toString();
    }

    public static Uid getUid(Calendar calendar) throws ConstraintViolationException {
        Iterator<CalendarComponent> it = calendar.getComponents().iterator();
        Uid uid = null;
        while (it.hasNext()) {
            for (Property property : it.next().getProperties(Property.UID)) {
                if (uid != null && !uid.equals(property)) {
                    throw new ConstraintViolationException("More than one UID found in calendar");
                }
                uid = (Uid) property;
            }
        }
        if (uid != null) {
            return uid;
        }
        throw new ConstraintViolationException("Calendar must specify a single unique identifier (UID)");
    }

    public static Calendar load(String str) throws ParserException, IOException {
        return new CalendarBuilder().build(PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(UnicodeSet$.ExternalSyntheticApiModelOutline0.m(str, new String[0]), new OpenOption[0]));
    }

    public static Calendar load(URL url) throws ParserException, IOException {
        return new CalendarBuilder().build(url.openStream());
    }

    public static Calendar merge(Calendar calendar, Calendar calendar2) {
        Calendar calendar3 = new Calendar();
        calendar3.getProperties().addAll(calendar.getProperties());
        for (Property property : calendar2.getProperties()) {
            if (!calendar3.getProperties().contains(property)) {
                calendar3.getProperties().add(property);
            }
        }
        calendar3.getComponents().addAll(calendar.getComponents());
        for (CalendarComponent calendarComponent : calendar2.getComponents()) {
            if (!calendar3.getComponents().contains(calendarComponent)) {
                calendar3.getComponents().add(calendarComponent);
            }
        }
        return calendar3;
    }

    public static Calendar[] split(Calendar calendar) {
        if (calendar.getComponents().size() <= 1 || calendar.getComponents(Component.VTIMEZONE).size() == calendar.getComponents().size()) {
            return new Calendar[]{calendar};
        }
        IndexedComponentList indexedComponentList = new IndexedComponentList(calendar.getComponents(Component.VTIMEZONE), "TZID");
        HashMap map = new HashMap();
        for (CalendarComponent calendarComponent : calendar.getComponents()) {
            if (!(calendarComponent instanceof VTimeZone)) {
                Uid uid = (Uid) calendarComponent.getProperty(Property.UID);
                Calendar calendar2 = (Calendar) map.get(uid);
                if (calendar2 == null) {
                    calendar2 = new Calendar(calendar.getProperties(), new ComponentList());
                    Iterator<Property> it = calendar2.getProperties(Property.METHOD).iterator();
                    while (it.hasNext()) {
                        calendar2.getProperties().remove(it.next());
                    }
                    map.put(uid, calendar2);
                }
                Iterator<Property> it2 = calendarComponent.getProperties().iterator();
                while (it2.hasNext()) {
                    TzId tzId = (TzId) it2.next().getParameter("TZID");
                    if (tzId != null) {
                        VTimeZone vTimeZone = (VTimeZone) indexedComponentList.getComponent(tzId.getValue());
                        if (!calendar2.getComponents().contains(vTimeZone)) {
                            calendar2.getComponents().add(vTimeZone);
                        }
                    }
                }
                calendar2.getComponents().add(calendarComponent);
            }
        }
        return (Calendar[]) map.values().toArray(new Calendar[0]);
    }

    public static Calendar wrap(CalendarComponent... calendarComponentArr) {
        return new Calendar((ComponentList<CalendarComponent>) new ComponentList(Arrays.asList(calendarComponentArr)));
    }
}
