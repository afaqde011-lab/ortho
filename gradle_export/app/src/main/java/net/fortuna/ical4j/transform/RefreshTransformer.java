package net.fortuna.ical4j.transform;

import net.fortuna.ical4j.model.property.Method;
import net.fortuna.ical4j.util.UidGenerator;

/* JADX INFO: loaded from: classes6.dex */
public class RefreshTransformer extends AbstractMethodTransformer {
    public RefreshTransformer(UidGenerator uidGenerator) {
        super(Method.REFRESH, uidGenerator, true, false);
    }
}
