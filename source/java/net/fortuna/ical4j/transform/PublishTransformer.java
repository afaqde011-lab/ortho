package net.fortuna.ical4j.transform;

import java.util.Iterator;
import net.fortuna.ical4j.model.Calendar;
import net.fortuna.ical4j.model.Component;
import net.fortuna.ical4j.model.component.CalendarComponent;
import net.fortuna.ical4j.model.property.Method;
import net.fortuna.ical4j.model.property.Organizer;
import net.fortuna.ical4j.transform.command.OrganizerUpdate;
import net.fortuna.ical4j.util.UidGenerator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class PublishTransformer extends AbstractMethodTransformer {
    private final OrganizerUpdate organizerUpdate;

    public PublishTransformer(Organizer organizer, UidGenerator uidGenerator, boolean z) {
        super(Method.PUBLISH, uidGenerator, false, z);
        this.organizerUpdate = new OrganizerUpdate(organizer);
    }

    @Override // net.fortuna.ical4j.transform.AbstractMethodTransformer, net.fortuna.ical4j.transform.Transformer
    public Calendar transform(Calendar calendar) {
        Iterator<CalendarComponent> it = calendar.getComponents().iterator();
        while (it.hasNext()) {
            this.organizerUpdate.transform((Component) it.next());
        }
        return super.transform(calendar);
    }
}
