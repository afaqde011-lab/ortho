package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.text.ParseException;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.Set;
import java.util.StringTokenizer;
import java.util.TreeSet;
import java.util.function.Function;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import org.apache.commons.lang3.builder.EqualsBuilder;
import org.apache.commons.lang3.builder.HashCodeBuilder;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class PeriodList implements Set<Period>, Serializable {
    private static final long serialVersionUID = -2317587285790834492L;
    private final Set<Period> periods;
    private TimeZone timezone;
    private final boolean unmodifiable;
    private boolean utc;

    public PeriodList() {
        this(true);
    }

    public PeriodList(String str) throws ParseException {
        this();
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            add(new Period(stringTokenizer.nextToken()));
        }
    }

    public PeriodList(boolean z) {
        this(z, false);
    }

    public PeriodList(boolean z, boolean z2) {
        this.utc = z;
        this.unmodifiable = z2;
        if (z2) {
            this.periods = Collections.EMPTY_SET;
        } else {
            this.periods = new TreeSet();
        }
    }

    public final PeriodList add(PeriodList periodList) {
        if (periodList == null) {
            return this;
        }
        PeriodList periodList2 = new PeriodList();
        periodList2.addAll(this);
        periodList2.addAll(periodList);
        return periodList2.normalise();
    }

    @Override // java.util.Set, java.util.Collection
    public final boolean add(Period period) {
        if (isUtc()) {
            period.setUtc(true);
        } else {
            period.setTimeZone(this.timezone);
        }
        return this.periods.add(period);
    }

    @Override // java.util.Set, java.util.Collection
    public boolean addAll(Collection<? extends Period> collection) {
        Iterator<? extends Period> it = collection.iterator();
        while (it.hasNext()) {
            add(it.next());
        }
        return true;
    }

    @Override // java.util.Set, java.util.Collection
    public void clear() {
        this.periods.clear();
    }

    @Override // java.util.Set, java.util.Collection
    public boolean contains(Object obj) {
        return this.periods.contains(obj);
    }

    @Override // java.util.Set, java.util.Collection
    public boolean containsAll(Collection<?> collection) {
        return this.periods.containsAll(collection);
    }

    @Override // java.util.Set, java.util.Collection
    public boolean equals(Object obj) {
        if (!(obj instanceof PeriodList)) {
            return false;
        }
        PeriodList periodList = (PeriodList) obj;
        return new EqualsBuilder().append(this.periods, periodList.periods).append(this.timezone, periodList.timezone).append(this.utc, periodList.utc).isEquals();
    }

    public final TimeZone getTimeZone() {
        return this.timezone;
    }

    @Override // java.util.Set, java.util.Collection
    public int hashCode() {
        return new HashCodeBuilder().append(this.periods).append(this.timezone).append(this.utc).toHashCode();
    }

    @Override // java.util.Set, java.util.Collection
    public boolean isEmpty() {
        return this.periods.isEmpty();
    }

    public boolean isUnmodifiable() {
        return this.unmodifiable;
    }

    public final boolean isUtc() {
        return this.utc;
    }

    @Override // java.util.Set, java.util.Collection, java.lang.Iterable
    public Iterator<Period> iterator() {
        return this.periods.iterator();
    }

    public final PeriodList normalise() {
        PeriodList periodList = new PeriodList(isUtc());
        TimeZone timeZone = this.timezone;
        if (timeZone != null) {
            periodList.setTimeZone(timeZone);
        }
        Period periodAdd = null;
        boolean z = false;
        for (Period period : this) {
            if (!period.isEmpty()) {
                if (periodAdd != null) {
                    if (!periodAdd.contains(period)) {
                        if (periodAdd.intersects(period)) {
                            periodAdd = periodAdd.add(period);
                        } else if (periodAdd.adjacent(period)) {
                            periodAdd = periodAdd.add(period);
                        } else {
                            periodList.add(periodAdd);
                        }
                    }
                }
                periodAdd = period;
            }
            z = true;
        }
        if (periodAdd != null) {
            periodList.add(periodAdd);
        }
        return z ? periodList : this;
    }

    @Override // java.util.Set, java.util.Collection
    public final boolean remove(Object obj) {
        return this.periods.remove(obj);
    }

    @Override // java.util.Set, java.util.Collection
    public boolean removeAll(Collection<?> collection) {
        return this.periods.removeAll(collection);
    }

    @Override // java.util.Set, java.util.Collection
    public boolean retainAll(Collection<?> collection) {
        return this.periods.retainAll(collection);
    }

    public final void setTimeZone(TimeZone timeZone) {
        Iterator<Period> it = iterator();
        while (it.hasNext()) {
            it.next().setTimeZone(timeZone);
        }
        this.timezone = timeZone;
        this.utc = false;
    }

    public final void setUtc(boolean z) {
        Iterator<Period> it = iterator();
        while (it.hasNext()) {
            it.next().setUtc(z);
        }
        this.timezone = null;
        this.utc = z;
    }

    @Override // java.util.Set, java.util.Collection
    public int size() {
        return this.periods.size();
    }

    public final PeriodList subtract(PeriodList periodList) {
        if (periodList == null || periodList.isEmpty()) {
            return this;
        }
        PeriodList periodList2 = new PeriodList();
        PeriodList periodList3 = this;
        for (Period period : periodList) {
            Iterator<Period> it = periodList3.iterator();
            while (it.hasNext()) {
                periodList2.addAll(it.next().subtract(period));
            }
            periodList3 = periodList2;
            periodList2 = new PeriodList();
        }
        return periodList3;
    }

    @Override // java.util.Set, java.util.Collection
    public Object[] toArray() {
        return this.periods.toArray();
    }

    @Override // java.util.Set, java.util.Collection
    public <T> T[] toArray(T[] tArr) {
        return (T[]) this.periods.toArray(tArr);
    }

    public final String toString() {
        return (String) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(stream(), new Function() { // from class: net.fortuna.ical4j.model.PeriodList$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Period) obj).toString();
            }
        }), TimeKt$.ExternalSyntheticApiModelOutline0.m(","));
    }
}
