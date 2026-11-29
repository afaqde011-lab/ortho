package net.fortuna.ical4j.transform;

import net.fortuna.ical4j.model.Calendar;
import net.fortuna.ical4j.model.Component;
import net.fortuna.ical4j.model.Property;
import net.fortuna.ical4j.model.component.CalendarComponent;
import net.fortuna.ical4j.model.property.Method;
import net.fortuna.ical4j.transform.command.MethodUpdate;
import net.fortuna.ical4j.transform.command.SequenceIncrement;
import net.fortuna.ical4j.transform.command.UidUpdate;
import net.fortuna.ical4j.util.UidGenerator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class AbstractMethodTransformer implements Transformer<Calendar> {
    private final boolean incrementSequence;
    private final Method method;
    private final boolean sameUid;
    private final SequenceIncrement sequenceIncrement = new SequenceIncrement();
    private final UidUpdate uidUpdate;

    public AbstractMethodTransformer(Method method, UidGenerator uidGenerator, boolean z, boolean z2) {
        this.method = method;
        this.uidUpdate = new UidUpdate(uidGenerator);
        this.incrementSequence = z2;
        this.sameUid = z;
    }

    @Override // net.fortuna.ical4j.transform.Transformer
    public Calendar transform(Calendar calendar) {
        new MethodUpdate(this.method).transform(calendar);
        Property property = null;
        for (CalendarComponent calendarComponent : calendar.getComponents()) {
            this.uidUpdate.transform((Component) calendarComponent);
            if (property == null) {
                property = calendarComponent.getProperty(Property.UID);
            } else if (this.sameUid && !property.equals(calendarComponent.getProperty(Property.UID))) {
                throw new IllegalArgumentException("All components must share the same non-null UID");
            }
            if (this.incrementSequence) {
                this.sequenceIncrement.transform(calendarComponent);
            }
        }
        return calendar;
    }
}
