package net.fortuna.ical4j.model;

import com.ibm.icu.text.UnicodeSet$;
import java.io.IOException;
import java.io.Serializable;
import java.net.URISyntaxException;
import java.text.ParseException;
import java.time.temporal.TemporalAmount;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import java.util.function.Predicate;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import net.fortuna.ical4j.model.parameter.Value;
import net.fortuna.ical4j.model.property.DateProperty;
import net.fortuna.ical4j.model.property.DtStart;
import net.fortuna.ical4j.model.property.Duration;
import net.fortuna.ical4j.model.property.ExDate;
import net.fortuna.ical4j.model.property.ExRule;
import net.fortuna.ical4j.model.property.RDate;
import net.fortuna.ical4j.model.property.RRule;
import net.fortuna.ical4j.validate.ValidationException;
import org.apache.commons.lang3.builder.EqualsBuilder;
import org.apache.commons.lang3.builder.HashCodeBuilder;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class Component implements Serializable {
    public static final String AVAILABLE = "AVAILABLE";
    public static final String BEGIN = "BEGIN";
    public static final String END = "END";
    public static final String EXPERIMENTAL_PREFIX = "X-";
    public static final String VALARM = "VALARM";
    public static final String VAVAILABILITY = "VAVAILABILITY";
    public static final String VEVENT = "VEVENT";
    public static final String VFREEBUSY = "VFREEBUSY";
    public static final String VJOURNAL = "VJOURNAL";
    public static final String VTIMEZONE = "VTIMEZONE";
    public static final String VTODO = "VTODO";
    public static final String VVENUE = "VVENUE";
    private static final long serialVersionUID = 4943193483665822201L;
    private String name;
    private PropertyList<Property> properties;

    protected Component(String str) {
        this(str, new PropertyList());
    }

    protected Component(String str, PropertyList<Property> propertyList) {
        this.name = str;
        this.properties = propertyList;
    }

    static /* synthetic */ boolean lambda$calculateRecurrenceSet$0(RDate rDate) {
        return rDate.getParameter(Parameter.VALUE) == Value.PERIOD;
    }

    static /* synthetic */ Period lambda$calculateRecurrenceSet$10(TemporalAmount temporalAmount, Date date) {
        return new Period(new DateTime(date), temporalAmount);
    }

    static /* synthetic */ Period lambda$calculateRecurrenceSet$12(TemporalAmount temporalAmount, Date date) {
        return new Period(new DateTime(date), temporalAmount);
    }

    static /* synthetic */ boolean lambda$calculateRecurrenceSet$14(List list, Period period) {
        return list.contains(period.getStart()) || list.contains(new Date(period.getStart()));
    }

    static /* synthetic */ boolean lambda$calculateRecurrenceSet$16(List list, Period period) {
        return list.contains(period.getStart()) || list.contains(new Date(period.getStart()));
    }

    static /* synthetic */ boolean lambda$calculateRecurrenceSet$3(RDate rDate) {
        return rDate.getParameter(Parameter.VALUE) == Value.DATE_TIME;
    }

    static /* synthetic */ Period lambda$calculateRecurrenceSet$6(TemporalAmount temporalAmount, Date date) {
        return new Period((DateTime) date, temporalAmount);
    }

    static /* synthetic */ boolean lambda$calculateRecurrenceSet$7(RDate rDate) {
        return rDate.getParameter(Parameter.VALUE) == Value.DATE;
    }

    public final PeriodList calculateRecurrenceSet(final Period period) {
        final TemporalAmount duration;
        Period period2;
        PeriodList periodList = new PeriodList();
        final DtStart dtStart = (DtStart) getProperty(Property.DTSTART);
        DateProperty dateProperty = (DateProperty) getProperty(Property.DTEND);
        if (dateProperty == null) {
            dateProperty = (DateProperty) getProperty(Property.DUE);
        }
        Duration duration2 = (Duration) getProperty(Property.DURATION);
        if (dtStart == null) {
            return periodList;
        }
        final Value value = (Value) dtStart.getParameter(Parameter.VALUE);
        if (dtStart.isUtc()) {
            periodList.setUtc(true);
        } else if (dtStart.getDate() instanceof DateTime) {
            periodList.setTimeZone(((DateTime) dtStart.getDate()).getTimeZone());
        }
        if (dateProperty == null && duration2 == null) {
            duration = TimeKt$.ExternalSyntheticApiModelOutline0.m();
        } else {
            duration = duration2 == null ? TemporalAmountAdapter.fromDateRange(dtStart.getDate(), dateProperty.getDate()).getDuration() : duration2.getDuration();
        }
        PropertyList properties = getProperties(Property.RDATE);
        periodList.addAll((Collection) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(properties), new Predicate() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda11
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Component.lambda$calculateRecurrenceSet$0((RDate) obj);
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda16
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((RDate) obj).getPeriods();
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda21
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return UnicodeSet$.ExternalSyntheticApiModelOutline0.m((PeriodList) obj);
            }
        }), new Predicate() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda23
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return period.intersects((Period) obj);
            }
        }), PathTreeWalk$.ExternalSyntheticApiModelOutline0.m()));
        periodList.addAll((Collection) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(properties), new Predicate() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda5
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Component.lambda$calculateRecurrenceSet$3((RDate) obj);
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda6
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((RDate) obj).getDates();
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda7
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return UnicodeSet$.ExternalSyntheticApiModelOutline0.m((DateList) obj);
            }
        }), new Predicate() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda8
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return period.includes((Date) obj);
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda9
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Component.lambda$calculateRecurrenceSet$6(duration, (Date) obj);
            }
        }), PathTreeWalk$.ExternalSyntheticApiModelOutline0.m()));
        periodList.addAll((Collection) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(properties), new Predicate() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda10
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Component.lambda$calculateRecurrenceSet$7((RDate) obj);
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda12
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((RDate) obj).getDates();
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda7
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return UnicodeSet$.ExternalSyntheticApiModelOutline0.m((DateList) obj);
            }
        }), new Predicate() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda13
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return period.includes((Date) obj);
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda14
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Component.lambda$calculateRecurrenceSet$10(duration, (Date) obj);
            }
        }), PathTreeWalk$.ExternalSyntheticApiModelOutline0.m()));
        final DateTime dateTime = new DateTime(period.getStart());
        dateTime.setTime(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(period.getStart()), duration)).getTime());
        PropertyList properties2 = getProperties(Property.RRULE);
        if (properties2.isEmpty()) {
            if (dateProperty != null) {
                period2 = new Period(new DateTime(dtStart.getDate()), new DateTime(dateProperty.getDate()));
            } else {
                if (duration2 == null) {
                    duration2 = new Duration(duration);
                }
                period2 = new Period(new DateTime(dtStart.getDate()), duration2.getDuration());
            }
            if (period.intersects(period2)) {
                periodList.add(period2);
            }
        } else {
            periodList.addAll((Collection) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(properties2), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda15
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((RRule) obj).getRecur().getDates(dtStart.getDate(), new Period(dateTime, period.getEnd()), value);
                }
            }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda7
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return UnicodeSet$.ExternalSyntheticApiModelOutline0.m((DateList) obj);
                }
            }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda17
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return Component.lambda$calculateRecurrenceSet$12(duration, (Date) obj);
                }
            }), PathTreeWalk$.ExternalSyntheticApiModelOutline0.m()));
        }
        final List list = (List) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(getProperties(Property.EXDATE)), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda18
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ExDate) obj).getDates();
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda7
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return UnicodeSet$.ExternalSyntheticApiModelOutline0.m((DateList) obj);
            }
        }), PathTreeWalk$.ExternalSyntheticApiModelOutline0.m());
        periodList.removeIf(new Predicate() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda19
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Component.lambda$calculateRecurrenceSet$14(list, (Period) obj);
            }
        });
        final List list2 = (List) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(getProperties(Property.EXRULE)), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda20
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ExRule) obj).getRecur().getDates(dtStart.getDate(), period, value);
            }
        }), new Function() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda7
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return UnicodeSet$.ExternalSyntheticApiModelOutline0.m((DateList) obj);
            }
        }), PathTreeWalk$.ExternalSyntheticApiModelOutline0.m());
        periodList.removeIf(new Predicate() { // from class: net.fortuna.ical4j.model.Component$$ExternalSyntheticLambda22
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Component.lambda$calculateRecurrenceSet$16(list2, (Period) obj);
            }
        });
        return periodList;
    }

    public Component copy() throws URISyntaxException, IOException, ParseException {
        return new ComponentFactoryImpl().createComponent(getName(), new PropertyList(getProperties()));
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof Component)) {
            return super.equals(obj);
        }
        Component component = (Component) obj;
        return new EqualsBuilder().append(getName(), component.getName()).append(getProperties(), component.getProperties()).isEquals();
    }

    public final String getName() {
        return this.name;
    }

    public final PropertyList<Property> getProperties() {
        return this.properties;
    }

    public final <C extends Property> PropertyList<C> getProperties(String str) {
        return (PropertyList<C>) getProperties().getProperties(str);
    }

    public final <T extends Property> T getProperty(String str) {
        return (T) getProperties().getProperty(str);
    }

    protected final Property getRequiredProperty(String str) throws ConstraintViolationException {
        Property property = (Property) getProperties().getProperty(str);
        if (property != null) {
            return property;
        }
        throw new ConstraintViolationException(String.format("Missing %s property", str));
    }

    public int hashCode() {
        return new HashCodeBuilder().append(getName()).append(getProperties()).toHashCode();
    }

    public String toString() {
        return "BEGIN:" + getName() + "\r\n" + getProperties() + "END:" + getName() + "\r\n";
    }

    public final void validate() throws ValidationException {
        validate(true);
    }

    public abstract void validate(boolean z) throws ValidationException;

    protected final void validateProperties() throws ValidationException {
        Iterator<Property> it = getProperties().iterator();
        while (it.hasNext()) {
            it.next().validate();
        }
    }
}
