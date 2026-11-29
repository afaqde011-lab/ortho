package net.fortuna.ical4j.model;

import java.text.ParseException;
import java.time.temporal.TemporalAmount;
import kotlinx.coroutines.time.TimeKt$;
import org.apache.commons.io.IOUtils;
import org.apache.commons.lang3.builder.EqualsBuilder;
import org.apache.commons.lang3.builder.HashCodeBuilder;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class Period extends DateRange implements Comparable<Period> {
    private static final long serialVersionUID = 7321090422911676490L;
    private TemporalAmountAdapter duration;

    public Period(String str) throws ParseException {
        super(parseStartDate(str), parseEndDate(str, true));
        try {
            parseEndDate(str, false);
        } catch (ParseException unused) {
            this.duration = parseDuration(str);
        }
        normalise();
    }

    public Period(DateTime dateTime, TemporalAmount temporalAmount) {
        super(dateTime, new DateTime(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(dateTime), temporalAmount))));
        this.duration = new TemporalAmountAdapter(temporalAmount);
        normalise();
    }

    public Period(DateTime dateTime, DateTime dateTime2) {
        super(dateTime, dateTime2);
        normalise();
    }

    @Deprecated
    public Period(DateTime dateTime, Dur dur) {
        this(dateTime, TemporalAmountAdapter.from(dur).getDuration());
    }

    private void normalise() {
        if (getStart().isUtc()) {
            getEnd().setUtc(true);
        } else {
            getEnd().setTimeZone(getStart().getTimeZone());
        }
    }

    private static TemporalAmountAdapter parseDuration(String str) {
        return TemporalAmountAdapter.parse(str.substring(str.indexOf(47) + 1));
    }

    private static DateTime parseEndDate(String str, boolean z) throws ParseException {
        try {
            return new DateTime(str.substring(str.indexOf(47) + 1));
        } catch (ParseException e) {
            if (!z) {
                throw e;
            }
            return new DateTime(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(parseStartDate(str)), parseDuration(str).getDuration())));
        }
    }

    private static DateTime parseStartDate(String str) throws ParseException {
        return new DateTime(str.substring(0, str.indexOf(47)));
    }

    public final Period add(Period period) {
        DateTime end;
        DateTime start;
        if (period == null) {
            start = getStart();
            end = getEnd();
        } else {
            DateTime start2 = getStart().before(period.getStart()) ? getStart() : period.getStart();
            end = getEnd().after(period.getEnd()) ? getEnd() : period.getEnd();
            start = start2;
        }
        return new Period(start, end);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Period period) {
        int iCompareTo;
        if (period == null) {
            throw new ClassCastException("Cannot compare this object to null");
        }
        int iCompareTo2 = getStart().compareTo((java.util.Date) period.getStart());
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        return (this.duration != null || (iCompareTo = getEnd().compareTo((java.util.Date) period.getEnd())) == 0) ? new TemporalAmountComparator().compare2(getDuration(), period.getDuration()) : iCompareTo;
    }

    @Override // net.fortuna.ical4j.model.DateRange
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Period)) {
            return false;
        }
        Period period = (Period) obj;
        EqualsBuilder equalsBuilderAppend = new EqualsBuilder().append(getStart(), period.getStart());
        Object end = this.duration;
        if (end == null) {
            end = getEnd();
        }
        Object end2 = period.duration;
        if (end2 == null) {
            end2 = period.getEnd();
        }
        return equalsBuilderAppend.append(end, end2).isEquals();
    }

    public final TemporalAmount getDuration() {
        TemporalAmountAdapter temporalAmountAdapter = this.duration;
        return temporalAmountAdapter == null ? TemporalAmountAdapter.fromDateRange(getStart(), getEnd()).getDuration() : temporalAmountAdapter.getDuration();
    }

    public final DateTime getEnd() {
        return (DateTime) getRangeEnd();
    }

    public final DateTime getStart() {
        return (DateTime) getRangeStart();
    }

    @Override // net.fortuna.ical4j.model.DateRange
    public final int hashCode() {
        HashCodeBuilder hashCodeBuilderAppend = new HashCodeBuilder().append(getStart());
        Object end = this.duration;
        if (end == null) {
            end = getEnd();
        }
        return hashCodeBuilderAppend.append(end).toHashCode();
    }

    public final boolean includes(java.util.Date date, boolean z) {
        return z ? includes(date, 3) : includes(date, 0);
    }

    public final boolean isEmpty() {
        return getStart().equals(getEnd());
    }

    public final void setTimeZone(TimeZone timeZone) {
        getStart().setUtc(false);
        getStart().setTimeZone(timeZone);
        getEnd().setUtc(false);
        getEnd().setTimeZone(timeZone);
    }

    public void setUtc(boolean z) {
        getStart().setUtc(z);
        getEnd().setUtc(z);
    }

    public final PeriodList subtract(Period period) {
        DateTime end;
        DateTime end2;
        PeriodList periodList = new PeriodList();
        if (period.contains(this)) {
            return periodList;
        }
        if (!period.intersects(this)) {
            periodList.add(this);
            return periodList;
        }
        if (!period.getStart().after(getStart())) {
            end = period.getEnd();
            end2 = getEnd();
        } else if (period.getEnd().before(getEnd())) {
            periodList.add(new Period(getStart(), period.getStart()));
            end = period.getEnd();
            end2 = getEnd();
        } else {
            DateTime start = getStart();
            end2 = period.getStart();
            end = start;
        }
        periodList.add(new Period(end, end2));
        return periodList;
    }

    public final String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getStart());
        sb.append(IOUtils.DIR_SEPARATOR_UNIX);
        TemporalAmountAdapter temporalAmountAdapter = this.duration;
        if (temporalAmountAdapter == null) {
            sb.append(getEnd());
        } else {
            sb.append(temporalAmountAdapter);
        }
        return sb.toString();
    }
}
