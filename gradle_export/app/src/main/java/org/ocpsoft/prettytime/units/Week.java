package org.ocpsoft.prettytime.units;

import net.fortuna.ical4j.util.Dates;
import org.ocpsoft.prettytime.TimeUnit;
import org.ocpsoft.prettytime.impl.ResourcesTimeUnit;

/* JADX INFO: loaded from: classes6.dex */
public class Week extends ResourcesTimeUnit implements TimeUnit {
    public Week() {
        setMillisPerUnit(Dates.MILLIS_PER_WEEK);
    }

    @Override // org.ocpsoft.prettytime.impl.ResourcesTimeUnit
    protected String getResourceKeyPrefix() {
        return "Week";
    }
}
