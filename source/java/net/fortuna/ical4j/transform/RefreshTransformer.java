package net.fortuna.ical4j.transform;

import net.fortuna.ical4j.model.property.Method;
import net.fortuna.ical4j.util.UidGenerator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class RefreshTransformer extends AbstractMethodTransformer {
    public RefreshTransformer(UidGenerator uidGenerator) {
        super(Method.REFRESH, uidGenerator, true, false);
    }
}
