package net.fortuna.ical4j.transform;

import net.fortuna.ical4j.model.Calendar;
import net.fortuna.ical4j.model.property.Method;
import net.fortuna.ical4j.util.UidGenerator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ReplyTransformer extends AbstractMethodTransformer {
    public ReplyTransformer(UidGenerator uidGenerator) {
        super(Method.REPLY, uidGenerator, true, false);
    }

    @Override // net.fortuna.ical4j.transform.AbstractMethodTransformer, net.fortuna.ical4j.transform.Transformer
    public Calendar transform(Calendar calendar) {
        if (Method.REQUEST.equals(calendar.getMethod())) {
            return super.transform(calendar);
        }
        throw new IllegalArgumentException("Expecting REQUEST method in source");
    }
}
