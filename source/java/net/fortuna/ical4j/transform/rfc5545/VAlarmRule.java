package net.fortuna.ical4j.transform.rfc5545;

import net.fortuna.ical4j.model.component.VAlarm;
import net.fortuna.ical4j.model.property.Action;
import net.fortuna.ical4j.model.property.Description;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class VAlarmRule implements Rfc5545ComponentRule<VAlarm> {
    @Override // net.fortuna.ical4j.transform.rfc5545.Rfc5545Rule
    public void applyTo(VAlarm vAlarm) {
        Action action = vAlarm.getAction();
        if (action == null || !"DISPLAY".equals(action.getValue())) {
            return;
        }
        if (vAlarm.getDescription() == null || vAlarm.getDescription().getValue() == null) {
            vAlarm.getProperties().add(new Description("display"));
        }
    }

    @Override // net.fortuna.ical4j.transform.rfc5545.Rfc5545Rule
    public Class<VAlarm> getSupportedType() {
        return VAlarm.class;
    }
}
