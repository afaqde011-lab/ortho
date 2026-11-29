package net.fortuna.ical4j.validate.component;

import java.util.function.Consumer;
import net.fortuna.ical4j.model.component.VAlarm;
import net.fortuna.ical4j.validate.Validator;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final /* synthetic */ class VEventValidator$$ExternalSyntheticLambda1 implements Consumer {
    public final /* synthetic */ Validator f$0;

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        this.f$0.validate((VAlarm) obj);
    }
}
