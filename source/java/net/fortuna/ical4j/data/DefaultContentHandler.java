package net.fortuna.ical4j.data;

import androidx.compose.ui.graphics.Api26Bitmap$;
import com.ibm.icu.text.UnicodeSet$;
import java.io.IOException;
import java.net.URISyntaxException;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.function.Consumer;
import java.util.function.Supplier;
import net.fortuna.ical4j.model.Calendar;
import net.fortuna.ical4j.model.CalendarException;
import net.fortuna.ical4j.model.Component;
import net.fortuna.ical4j.model.ComponentBuilder;
import net.fortuna.ical4j.model.ComponentFactory;
import net.fortuna.ical4j.model.ParameterBuilder;
import net.fortuna.ical4j.model.ParameterFactory;
import net.fortuna.ical4j.model.Property;
import net.fortuna.ical4j.model.PropertyBuilder;
import net.fortuna.ical4j.model.PropertyFactory;
import net.fortuna.ical4j.model.TimeZone;
import net.fortuna.ical4j.model.TimeZoneRegistry;
import net.fortuna.ical4j.model.component.CalendarComponent;
import net.fortuna.ical4j.model.component.VAvailability;
import net.fortuna.ical4j.model.component.VEvent;
import net.fortuna.ical4j.model.component.VTimeZone;
import net.fortuna.ical4j.model.component.VToDo;
import net.fortuna.ical4j.model.parameter.TzId;
import net.fortuna.ical4j.model.property.DateListProperty;
import net.fortuna.ical4j.model.property.DateProperty;
import net.fortuna.ical4j.util.Constants;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class DefaultContentHandler implements ContentHandler {
    private Calendar calendar;
    private ComponentBuilder<CalendarComponent> componentBuilder;
    private final Supplier<List<ComponentFactory>> componentFactorySupplier;
    private final Consumer<Calendar> consumer;
    private final Supplier<List<ParameterFactory>> parameterFactorySupplier;
    private List<TzId> propertiesWithTzId;
    private PropertyBuilder propertyBuilder;
    private final Supplier<List<PropertyFactory>> propertyFactorySupplier;
    private ComponentBuilder<Component> subComponentBuilder;
    private final TimeZoneRegistry tzRegistry;

    public DefaultContentHandler(Consumer<Calendar> consumer, TimeZoneRegistry timeZoneRegistry) {
        this(consumer, timeZoneRegistry, new DefaultParameterFactorySupplier(), new DefaultPropertyFactorySupplier(), new DefaultComponentFactorySupplier());
    }

    public DefaultContentHandler(Consumer<Calendar> consumer, TimeZoneRegistry timeZoneRegistry, Supplier<List<ParameterFactory>> supplier, Supplier<List<PropertyFactory>> supplier2, Supplier<List<ComponentFactory>> supplier3) {
        this.consumer = consumer;
        this.tzRegistry = timeZoneRegistry;
        this.parameterFactorySupplier = supplier;
        this.propertyFactorySupplier = supplier2;
        this.componentFactorySupplier = supplier3;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: net.fortuna.ical4j.model.CalendarException */
    private void assertComponent(ComponentBuilder componentBuilder) throws CalendarException {
        if (componentBuilder == null) {
            throw new CalendarException("Expected component not initialised");
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: net.fortuna.ical4j.model.CalendarException */
    private void assertProperty(PropertyBuilder propertyBuilder) throws CalendarException {
        if (propertyBuilder == null) {
            throw new CalendarException("Expected property not initialised");
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: net.fortuna.ical4j.model.CalendarException */
    private void resolveTimezones(List<Property> list) throws CalendarException, IOException {
        for (TzId tzId : this.propertiesWithTzId) {
            TimeZone timeZone = this.tzRegistry.getTimeZone(tzId.getValue());
            if (timeZone != null) {
                Iterator<Property> it = list.iterator();
                while (it.hasNext()) {
                    DateProperty dateProperty = (Property) it.next();
                    if (tzId.equals(dateProperty.getParameter("TZID"))) {
                        String value = dateProperty.getValue();
                        if (dateProperty instanceof DateProperty) {
                            dateProperty.setTimeZone(timeZone);
                        } else {
                            if (!(dateProperty instanceof DateListProperty)) {
                                throw new CalendarException("Invalid parameter: " + tzId.getName());
                            }
                            ((DateListProperty) dateProperty).setTimeZone(timeZone);
                        }
                        try {
                            dateProperty.setValue(value);
                        } catch (URISyntaxException | ParseException e) {
                            throw new CalendarException(e);
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: net.fortuna.ical4j.model.CalendarException */
    @Override // net.fortuna.ical4j.data.ContentHandler
    public void endCalendar() throws CalendarException, IOException {
        if (this.propertiesWithTzId.size() > 0 && this.tzRegistry != null) {
            for (VToDo vToDo : this.calendar.getComponents()) {
                resolveTimezones(vToDo.getProperties());
                if (vToDo instanceof VAvailability) {
                    Iterator it = ((VAvailability) vToDo).getAvailable().iterator();
                    while (it.hasNext()) {
                        resolveTimezones(((Component) it.next()).getProperties());
                    }
                } else if (vToDo instanceof VEvent) {
                    Iterator it2 = ((VEvent) vToDo).getAlarms().iterator();
                    while (it2.hasNext()) {
                        resolveTimezones(((Component) it2.next()).getProperties());
                    }
                } else if (vToDo instanceof VToDo) {
                    Iterator it3 = vToDo.getAlarms().iterator();
                    while (it3.hasNext()) {
                        resolveTimezones(((Component) it3.next()).getProperties());
                    }
                }
            }
        }
        Api26Bitmap$.ExternalSyntheticApiModelOutline0.m(this.consumer, this.calendar);
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: net.fortuna.ical4j.model.CalendarException */
    @Override // net.fortuna.ical4j.data.ContentHandler
    public void endComponent(String str) throws CalendarException {
        TimeZoneRegistry timeZoneRegistry;
        assertComponent(this.componentBuilder);
        ComponentBuilder<Component> componentBuilder = this.subComponentBuilder;
        if (componentBuilder != null) {
            this.componentBuilder.subComponent(componentBuilder.build());
            this.subComponentBuilder = null;
            return;
        }
        VTimeZone vTimeZone = (CalendarComponent) this.componentBuilder.build();
        this.calendar.getComponents().add(vTimeZone);
        if ((vTimeZone instanceof VTimeZone) && (timeZoneRegistry = this.tzRegistry) != null) {
            timeZoneRegistry.register(new TimeZone(vTimeZone));
        }
        this.componentBuilder = null;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: net.fortuna.ical4j.model.CalendarException */
    @Override // net.fortuna.ical4j.data.ContentHandler
    public void endProperty(String str) throws CalendarException, URISyntaxException, IOException, ParseException {
        assertProperty(this.propertyBuilder);
        Property propertyForProperty = Constants.forProperty(this.propertyBuilder.build());
        ComponentBuilder<CalendarComponent> componentBuilder = this.componentBuilder;
        if (componentBuilder == null) {
            Calendar calendar = this.calendar;
            if (calendar != null) {
                calendar.getProperties().add(propertyForProperty);
                return;
            }
            return;
        }
        ComponentBuilder<Component> componentBuilder2 = this.subComponentBuilder;
        if (componentBuilder2 != null) {
            componentBuilder2.property(propertyForProperty);
        } else {
            componentBuilder.property(propertyForProperty);
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: net.fortuna.ical4j.model.CalendarException */
    @Override // net.fortuna.ical4j.data.ContentHandler
    public void parameter(String str, String str2) throws CalendarException, URISyntaxException {
        assertProperty(this.propertyBuilder);
        TzId tzIdBuild = new ParameterBuilder().factories((List) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(this.parameterFactorySupplier)).name(str).value(str2).build();
        if ((tzIdBuild instanceof TzId) && this.tzRegistry != null) {
            this.propertiesWithTzId.add(tzIdBuild);
        }
        this.propertyBuilder.parameter(tzIdBuild);
    }

    @Override // net.fortuna.ical4j.data.ContentHandler
    public void propertyValue(String str) {
        this.propertyBuilder.value(str);
    }

    @Override // net.fortuna.ical4j.data.ContentHandler
    public void startCalendar() {
        this.calendar = new Calendar();
        this.propertiesWithTzId = new ArrayList();
    }

    @Override // net.fortuna.ical4j.data.ContentHandler
    public void startComponent(String str) {
        if (this.componentBuilder != null) {
            ComponentBuilder<Component> componentBuilder = new ComponentBuilder<>();
            this.subComponentBuilder = componentBuilder;
            componentBuilder.factories((List) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(this.componentFactorySupplier)).name(str);
        } else {
            ComponentBuilder<CalendarComponent> componentBuilder2 = new ComponentBuilder<>();
            this.componentBuilder = componentBuilder2;
            componentBuilder2.factories((List) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(this.componentFactorySupplier)).name(str);
        }
    }

    @Override // net.fortuna.ical4j.data.ContentHandler
    public void startProperty(String str) {
        this.propertyBuilder = new PropertyBuilder().factories((List) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(this.propertyFactorySupplier)).name(str);
    }
}
