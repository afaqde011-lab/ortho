package net.fortuna.ical4j.transform.command;

import net.fortuna.ical4j.model.Property;
import net.fortuna.ical4j.model.PropertyList;
import net.fortuna.ical4j.model.component.CalendarComponent;
import net.fortuna.ical4j.model.property.Sequence;
import net.fortuna.ical4j.transform.Transformer;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class SequenceIncrement implements Transformer<CalendarComponent> {
    @Override // net.fortuna.ical4j.transform.Transformer
    public CalendarComponent transform(CalendarComponent calendarComponent) {
        PropertyList<Property> properties = calendarComponent.getProperties();
        Sequence sequence = (Sequence) properties.getProperty(Property.SEQUENCE);
        if (sequence == null) {
            properties.add(new Sequence(0));
            return calendarComponent;
        }
        properties.remove((Property) sequence);
        properties.add(new Sequence(sequence.getSequenceNo() + 1));
        return calendarComponent;
    }
}
