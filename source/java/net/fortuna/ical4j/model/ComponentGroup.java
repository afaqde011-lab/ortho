package net.fortuna.ical4j.model;

import java.util.Collections;
import java.util.Iterator;
import java.util.function.Predicate;
import kotlinx.coroutines.time.TimeKt$;
import net.fortuna.ical4j.filter.Filter;
import net.fortuna.ical4j.filter.HasPropertyRule;
import net.fortuna.ical4j.model.Component;
import net.fortuna.ical4j.model.property.RecurrenceId;
import net.fortuna.ical4j.model.property.Uid;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ComponentGroup<T extends Component> {
    private final Filter<T> componentFilter;
    private final ComponentList<T> components;

    public ComponentGroup(ComponentList<T> componentList, Uid uid) {
        this(componentList, uid, null);
    }

    public ComponentGroup(ComponentList<T> componentList, Uid uid, RecurrenceId recurrenceId) {
        this.components = componentList;
        this.componentFilter = new Filter<>(new Predicate[]{recurrenceId != null ? new HasPropertyRule(uid).and(new HasPropertyRule(recurrenceId)) : new HasPropertyRule(uid)});
    }

    public PeriodList calculateRecurrenceSet(Period period) {
        PeriodList periodList = new PeriodList();
        Iterator<T> it = getRevisions().iterator();
        while (it.hasNext()) {
            periodList = periodList.add(it.next().calculateRecurrenceSet(period));
        }
        return periodList;
    }

    public T getLatestRevision() {
        ComponentList<T> revisions = getRevisions();
        TimeKt$.ExternalSyntheticApiModelOutline0.m(revisions, new ComponentSequenceComparator());
        Collections.reverse(revisions);
        return revisions.iterator().next();
    }

    public ComponentList<T> getRevisions() {
        return (ComponentList) this.componentFilter.filter(this.components);
    }
}
