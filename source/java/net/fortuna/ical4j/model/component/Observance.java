package net.fortuna.ical4j.model.component;

import com.ibm.icu.text.UnicodeSet$;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.Iterator;
import net.fortuna.ical4j.model.Component;
import net.fortuna.ical4j.model.ConstraintViolationException;
import net.fortuna.ical4j.model.Date;
import net.fortuna.ical4j.model.DateList;
import net.fortuna.ical4j.model.DateTime;
import net.fortuna.ical4j.model.Property;
import net.fortuna.ical4j.model.PropertyList;
import net.fortuna.ical4j.model.parameter.Value;
import net.fortuna.ical4j.model.property.DtStart;
import net.fortuna.ical4j.model.property.RDate;
import net.fortuna.ical4j.model.property.RRule;
import net.fortuna.ical4j.model.property.TzOffsetFrom;
import net.fortuna.ical4j.model.property.TzOffsetTo;
import net.fortuna.ical4j.util.Dates;
import net.fortuna.ical4j.util.TimeZones;
import net.fortuna.ical4j.validate.PropertyValidator;
import net.fortuna.ical4j.validate.ValidationException;
import org.slf4j.LoggerFactory;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class Observance extends Component {
    public static final String DAYLIGHT = "DAYLIGHT";
    public static final String STANDARD = "STANDARD";
    private static final DateFormat UTC_FORMAT;
    private static final String UTC_PATTERN = "yyyyMMdd'T'HHmmss";
    private static final long serialVersionUID = 2523330383042085994L;
    private Date initialOnset;
    private Date onsetLimit;
    private DateTime[] onsetsDates;
    private long[] onsetsMillisec;

    static {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(UTC_PATTERN);
        UTC_FORMAT = simpleDateFormat;
        simpleDateFormat.setTimeZone(TimeZones.getUtcTimeZone());
        simpleDateFormat.setLenient(false);
    }

    protected Observance(String str) {
        super(str);
        this.initialOnset = null;
    }

    protected Observance(String str, PropertyList<Property> propertyList) {
        super(str, propertyList);
        this.initialOnset = null;
    }

    private DateTime applyOffsetFrom(DateTime dateTime) {
        DateTime dateTime2 = new DateTime(true);
        dateTime2.setTime(dateTime.getTime() - (((long) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(getOffsetFrom().getOffset())) * 1000));
        return dateTime2;
    }

    private DateTime calculateOnset(String str) throws ParseException {
        long time;
        DateFormat dateFormat = UTC_FORMAT;
        synchronized (dateFormat) {
            time = dateFormat.parse(str).getTime();
        }
        DateTime dateTime = new DateTime(true);
        dateTime.setTime(time);
        return dateTime;
    }

    private DateTime calculateOnset(Date date) throws ParseException {
        return calculateOnset(date.toString());
    }

    private DateTime getCachedOnset(Date date) {
        int iBinarySearch = Arrays.binarySearch(this.onsetsMillisec, date.getTime());
        return iBinarySearch >= 0 ? this.onsetsDates[iBinarySearch] : this.onsetsDates[(-iBinarySearch) - 2];
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [net.fortuna.ical4j.model.Date] */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v13, types: [net.fortuna.ical4j.model.Date] */
    /* JADX WARN: Type inference failed for: r0v14, types: [java.util.Date] */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v17, types: [java.util.Date] */
    /* JADX WARN: Type inference failed for: r0v18 */
    /* JADX WARN: Type inference failed for: r0v19 */
    /* JADX WARN: Type inference failed for: r0v20 */
    /* JADX WARN: Type inference failed for: r0v23 */
    /* JADX WARN: Type inference failed for: r0v24 */
    /* JADX WARN: Type inference failed for: r2v4, types: [java.util.List, net.fortuna.ical4j.model.DateList] */
    /* JADX WARN: Type inference failed for: r6v9, types: [net.fortuna.ical4j.model.Date, net.fortuna.ical4j.model.DateTime] */
    /* JADX WARN: Type inference failed for: r7v10, types: [net.fortuna.ical4j.model.Date, net.fortuna.ical4j.model.DateTime] */
    public final Date getLatestOnset(Date date) {
        Date date2;
        if (this.initialOnset == null) {
            try {
                this.initialOnset = applyOffsetFrom(calculateOnset(((DtStart) getRequiredProperty(Property.DTSTART)).getDate()));
            } catch (ParseException | ConstraintViolationException e) {
                LoggerFactory.getLogger((Class<?>) Observance.class).error("Unexpected error calculating initial onset", e);
                return null;
            }
        }
        if (date.before(this.initialOnset)) {
            return null;
        }
        if (this.onsetsMillisec != null && ((date2 = this.onsetLimit) == null || date.before(date2))) {
            return getCachedOnset(date);
        }
        ?? r0 = this.initialOnset;
        try {
            DateTime dateTimeCalculateOnset = calculateOnset(((DtStart) getProperty(Property.DTSTART)).getDate());
            ?? dateList = new DateList();
            dateList.setUtc(true);
            dateList.add(this.initialOnset);
            Iterator it = getProperties(Property.RDATE).iterator();
            while (it.hasNext()) {
                Iterator<Date> it2 = ((RDate) it.next()).getDates().iterator();
                while (it2.hasNext()) {
                    try {
                        ?? ApplyOffsetFrom = applyOffsetFrom(calculateOnset(it2.next()));
                        if (!ApplyOffsetFrom.after(date) && ApplyOffsetFrom.after(r0)) {
                            r0 = ApplyOffsetFrom;
                        }
                        dateList.add(ApplyOffsetFrom);
                    } catch (ParseException e2) {
                        LoggerFactory.getLogger((Class<?>) Observance.class).error("Unexpected error calculating onset", (Throwable) e2);
                    }
                }
            }
            for (RRule rRule : getProperties(Property.RRULE)) {
                Calendar calendarInstance = Dates.getCalendarInstance(date);
                calendarInstance.setTime(date);
                calendarInstance.add(1, 10);
                this.onsetLimit = Dates.getInstance(calendarInstance.getTime(), Value.DATE_TIME);
                Iterator<Date> it3 = rRule.getRecur().getDates(dateTimeCalculateOnset, this.onsetLimit, Value.DATE_TIME).iterator();
                r0 = r0;
                while (it3.hasNext()) {
                    ?? ApplyOffsetFrom2 = applyOffsetFrom((DateTime) it3.next());
                    if (!ApplyOffsetFrom2.after(date) && ApplyOffsetFrom2.after(r0)) {
                        r0 = ApplyOffsetFrom2;
                    }
                    dateList.add(ApplyOffsetFrom2);
                    r0 = r0;
                }
            }
            Collections.sort(dateList);
            long[] jArr = new long[dateList.size()];
            this.onsetsMillisec = jArr;
            this.onsetsDates = new DateTime[jArr.length];
            for (int i = 0; i < this.onsetsMillisec.length; i++) {
                DateTime dateTime = (DateTime) dateList.get(i);
                this.onsetsMillisec[i] = dateTime.getTime();
                this.onsetsDates[i] = dateTime;
            }
            return r0;
        } catch (ParseException e3) {
            LoggerFactory.getLogger((Class<?>) Observance.class).error("Unexpected error calculating initial onset", (Throwable) e3);
            return null;
        }
    }

    public final TzOffsetFrom getOffsetFrom() {
        return (TzOffsetFrom) getProperty(Property.TZOFFSETFROM);
    }

    public final TzOffsetTo getOffsetTo() {
        return (TzOffsetTo) getProperty(Property.TZOFFSETTO);
    }

    public final DtStart getStartDate() {
        return (DtStart) getProperty(Property.DTSTART);
    }

    @Override // net.fortuna.ical4j.model.Component
    public final void validate(boolean z) throws ValidationException {
        PropertyValidator.assertOne(Property.TZOFFSETFROM, getProperties());
        PropertyValidator.assertOne(Property.TZOFFSETTO, getProperties());
        PropertyValidator.assertOne(Property.DTSTART, getProperties());
        if (z) {
            validateProperties();
        }
    }
}
