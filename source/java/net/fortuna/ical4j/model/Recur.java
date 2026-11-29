package net.fortuna.ical4j.model;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.Serializable;
import java.text.ParseException;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.NoSuchElementException;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import net.fortuna.ical4j.model.parameter.Value;
import net.fortuna.ical4j.transform.Transformer;
import net.fortuna.ical4j.transform.recurrence.ByDayRule;
import net.fortuna.ical4j.transform.recurrence.ByHourRule;
import net.fortuna.ical4j.transform.recurrence.ByMinuteRule;
import net.fortuna.ical4j.transform.recurrence.ByMonthDayRule;
import net.fortuna.ical4j.transform.recurrence.ByMonthRule;
import net.fortuna.ical4j.transform.recurrence.BySecondRule;
import net.fortuna.ical4j.transform.recurrence.BySetPosRule;
import net.fortuna.ical4j.transform.recurrence.ByWeekNoRule;
import net.fortuna.ical4j.transform.recurrence.ByYearDayRule;
import net.fortuna.ical4j.util.CompatibilityHints;
import net.fortuna.ical4j.util.Configurator;
import net.fortuna.ical4j.util.Dates;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class Recur implements Serializable {
    private static final String BYDAY = "BYDAY";
    private static final String BYHOUR = "BYHOUR";
    private static final String BYMINUTE = "BYMINUTE";
    private static final String BYMONTH = "BYMONTH";
    private static final String BYMONTHDAY = "BYMONTHDAY";
    private static final String BYSECOND = "BYSECOND";
    private static final String BYSETPOS = "BYSETPOS";
    private static final String BYWEEKNO = "BYWEEKNO";
    private static final String BYYEARDAY = "BYYEARDAY";
    private static final String COUNT = "COUNT";

    @Deprecated
    public static final String DAILY = "DAILY";
    private static final String FREQ = "FREQ";

    @Deprecated
    public static final String HOURLY = "HOURLY";
    private static final String INTERVAL = "INTERVAL";

    @Deprecated
    public static final String MINUTELY = "MINUTELY";

    @Deprecated
    public static final String MONTHLY = "MONTHLY";

    @Deprecated
    public static final String SECONDLY = "SECONDLY";
    private static final String UNTIL = "UNTIL";

    @Deprecated
    public static final String WEEKLY = "WEEKLY";
    private static final String WKST = "WKST";

    @Deprecated
    public static final String YEARLY = "YEARLY";
    private static final long serialVersionUID = -7333226591784095142L;
    private int calIncField;
    private int calendarWeekStartDay;
    private Integer count;
    private WeekDayList dayList;
    private Map<String, String> experimentalValues;
    private Frequency frequency;
    private NumberList hourList;
    private Integer interval;
    private transient Logger log;
    private NumberList minuteList;
    private NumberList monthDayList;
    private NumberList monthList;
    private NumberList secondList;
    private NumberList setPosList;
    private Map<String, Transformer<DateList>> transformers;
    private Date until;
    private NumberList weekNoList;
    private WeekDay.Day weekStartDay;
    private NumberList yearDayList;
    public static final String KEY_MAX_INCREMENT_COUNT = "net.fortuna.ical4j.recur.maxincrementcount";
    private static int maxIncrementCount = ((Integer) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getIntProperty(KEY_MAX_INCREMENT_COUNT), 1000)).intValue();

    public static class Builder {
        private Integer count;
        private WeekDayList dayList;
        private Frequency frequency;
        private NumberList hourList;
        private Integer interval;
        private NumberList minuteList;
        private NumberList monthDayList;
        private NumberList monthList;
        private NumberList secondList;
        private NumberList setPosList;
        private Date until;
        private NumberList weekNoList;
        private WeekDay.Day weekStartDay;
        private NumberList yearDayList;

        public Recur build() {
            Recur recur = new Recur();
            recur.frequency = this.frequency;
            recur.until = this.until;
            recur.count = this.count;
            recur.interval = this.interval;
            recur.secondList = this.secondList;
            recur.minuteList = this.minuteList;
            recur.hourList = this.hourList;
            recur.dayList = this.dayList;
            recur.monthDayList = this.monthDayList;
            recur.yearDayList = this.yearDayList;
            recur.weekNoList = this.weekNoList;
            recur.monthList = this.monthList;
            recur.setPosList = this.setPosList;
            recur.weekStartDay = this.weekStartDay;
            recur.validateFrequency();
            recur.initTransformers();
            return recur;
        }

        public Builder count(Integer num) {
            this.count = num;
            return this;
        }

        public Builder dayList(WeekDayList weekDayList) {
            this.dayList = weekDayList;
            return this;
        }

        public Builder frequency(Frequency frequency) {
            this.frequency = frequency;
            return this;
        }

        public Builder hourList(NumberList numberList) {
            this.hourList = numberList;
            return this;
        }

        public Builder interval(Integer num) {
            this.interval = num;
            return this;
        }

        public Builder minuteList(NumberList numberList) {
            this.minuteList = numberList;
            return this;
        }

        public Builder monthDayList(NumberList numberList) {
            this.monthDayList = numberList;
            return this;
        }

        public Builder monthList(NumberList numberList) {
            this.monthList = numberList;
            return this;
        }

        public Builder secondList(NumberList numberList) {
            this.secondList = numberList;
            return this;
        }

        public Builder setPosList(NumberList numberList) {
            this.setPosList = numberList;
            return this;
        }

        public Builder until(Date date) {
            this.until = date;
            return this;
        }

        public Builder weekNoList(NumberList numberList) {
            this.weekNoList = numberList;
            return this;
        }

        public Builder weekStartDay(WeekDay.Day day) {
            this.weekStartDay = day;
            return this;
        }

        public Builder yearDayList(NumberList numberList) {
            this.yearDayList = numberList;
            return this;
        }
    }

    public enum Frequency {
        SECONDLY,
        MINUTELY,
        HOURLY,
        DAILY,
        WEEKLY,
        MONTHLY,
        YEARLY
    }

    private Recur() {
        this.log = LoggerFactory.getLogger((Class<?>) Recur.class);
        this.experimentalValues = new HashMap();
        this.calendarWeekStartDay = 2;
        initTransformers();
    }

    public Recur(String str) throws ParseException {
        this.log = LoggerFactory.getLogger((Class<?>) Recur.class);
        this.experimentalValues = new HashMap();
        this.calendarWeekStartDay = 2;
        Iterator<String> it = Arrays.asList(str.split("[;=]")).iterator();
        while (it.hasNext()) {
            String next = it.next();
            if (FREQ.equals(next)) {
                this.frequency = Frequency.valueOf(nextToken(it, next));
            } else if (UNTIL.equals(next)) {
                String strNextToken = nextToken(it, next);
                if (strNextToken == null || !strNextToken.contains("T")) {
                    this.until = new Date(strNextToken);
                } else {
                    DateTime dateTime = new DateTime(strNextToken);
                    this.until = dateTime;
                    dateTime.setUtc(true);
                }
            } else if (COUNT.equals(next)) {
                this.count = Integer.valueOf(Integer.parseInt(nextToken(it, next)));
            } else if (INTERVAL.equals(next)) {
                this.interval = Integer.valueOf(Integer.parseInt(nextToken(it, next)));
            } else if (BYSECOND.equals(next)) {
                this.secondList = new NumberList(nextToken(it, next), 0, 59, false);
            } else if (BYMINUTE.equals(next)) {
                this.minuteList = new NumberList(nextToken(it, next), 0, 59, false);
            } else if (BYHOUR.equals(next)) {
                this.hourList = new NumberList(nextToken(it, next), 0, 23, false);
            } else if (BYDAY.equals(next)) {
                this.dayList = new WeekDayList(nextToken(it, next));
            } else if (BYMONTHDAY.equals(next)) {
                this.monthDayList = new NumberList(nextToken(it, next), 1, 31, true);
            } else if (BYYEARDAY.equals(next)) {
                this.yearDayList = new NumberList(nextToken(it, next), 1, Dates.MAX_DAYS_PER_YEAR, true);
            } else if (BYWEEKNO.equals(next)) {
                this.weekNoList = new NumberList(nextToken(it, next), 1, 53, true);
            } else if (BYMONTH.equals(next)) {
                this.monthList = new NumberList(nextToken(it, next), 1, 12, false);
            } else if (BYSETPOS.equals(next)) {
                this.setPosList = new NumberList(nextToken(it, next), 1, Dates.MAX_DAYS_PER_YEAR, true);
            } else if (WKST.equals(next)) {
                WeekDay.Day dayValueOf = WeekDay.Day.valueOf(nextToken(it, next));
                this.weekStartDay = dayValueOf;
                this.calendarWeekStartDay = WeekDay.getCalendarDay(WeekDay.getWeekDay(dayValueOf));
            } else {
                if (!CompatibilityHints.isHintEnabled(CompatibilityHints.KEY_RELAXED_PARSING)) {
                    throw new IllegalArgumentException(String.format("Invalid recurrence rule part: %s=%s", next, nextToken(it, next)));
                }
                this.experimentalValues.put(next, nextToken(it, next));
            }
        }
        validateFrequency();
        initTransformers();
    }

    @Deprecated
    public Recur(String str, int i) {
        this(Frequency.valueOf(str), i);
    }

    @Deprecated
    public Recur(String str, Date date) {
        this(Frequency.valueOf(str), date);
    }

    public Recur(Frequency frequency, int i) {
        this.log = LoggerFactory.getLogger((Class<?>) Recur.class);
        this.experimentalValues = new HashMap();
        this.calendarWeekStartDay = 2;
        this.frequency = frequency;
        this.count = Integer.valueOf(i);
        validateFrequency();
        initTransformers();
    }

    public Recur(Frequency frequency, Date date) {
        this.log = LoggerFactory.getLogger((Class<?>) Recur.class);
        this.experimentalValues = new HashMap();
        this.calendarWeekStartDay = 2;
        this.frequency = frequency;
        this.until = date;
        validateFrequency();
        initTransformers();
    }

    private Frequency deriveFilterType() {
        if (this.frequency == Frequency.DAILY || !getYearDayList().isEmpty() || !getMonthDayList().isEmpty()) {
            return Frequency.DAILY;
        }
        if (this.frequency == Frequency.WEEKLY || !getWeekNoList().isEmpty()) {
            return Frequency.WEEKLY;
        }
        if (this.frequency == Frequency.MONTHLY || !getMonthList().isEmpty()) {
            return Frequency.MONTHLY;
        }
        if (this.frequency == Frequency.YEARLY) {
            return Frequency.YEARLY;
        }
        return null;
    }

    private java.util.Calendar getCalendarInstance(Date date, boolean z) {
        java.util.Calendar calendarInstance = Dates.getCalendarInstance(date);
        calendarInstance.setMinimalDaysInFirstWeek(4);
        calendarInstance.setFirstDayOfWeek(this.calendarWeekStartDay);
        calendarInstance.setLenient(z);
        calendarInstance.setTime(date);
        return calendarInstance;
    }

    private DateList getCandidates(java.util.Calendar calendar, Date date, Value value) {
        DateList dateList = new DateList(value);
        if (date instanceof DateTime) {
            DateTime dateTime = (DateTime) date;
            if (dateTime.isUtc()) {
                dateList.setUtc(true);
            } else {
                dateList.setTimeZone(dateTime.getTimeZone());
            }
        }
        dateList.add(date);
        if (this.transformers.get(BYMONTH) != null) {
            dateList = this.transformers.get(BYMONTH).transform(dateList);
            if (this.log.isDebugEnabled()) {
                this.log.debug("Dates after BYMONTH processing: " + dateList);
            }
        }
        if (this.transformers.get(BYWEEKNO) != null) {
            dateList = this.transformers.get(BYWEEKNO).transform(dateList);
            if (this.log.isDebugEnabled()) {
                this.log.debug("Dates after BYWEEKNO processing: " + dateList);
            }
        }
        if (this.transformers.get(BYYEARDAY) != null) {
            dateList = this.transformers.get(BYYEARDAY).transform(dateList);
            if (this.log.isDebugEnabled()) {
                this.log.debug("Dates after BYYEARDAY processing: " + dateList);
            }
        }
        if (this.transformers.get(BYMONTHDAY) != null) {
            dateList = this.transformers.get(BYMONTHDAY).transform(dateList);
            if (this.log.isDebugEnabled()) {
                this.log.debug("Dates after BYMONTHDAY processing: " + dateList);
            }
        } else if (this.frequency == Frequency.MONTHLY || (this.frequency == Frequency.YEARLY && this.yearDayList.isEmpty() && this.weekNoList.isEmpty() && this.dayList.isEmpty())) {
            NumberList numberList = new NumberList();
            numberList.add(Integer.valueOf(calendar.get(5)));
            dateList = new ByMonthDayRule(numberList, this.frequency, TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)).transform(dateList);
        }
        if (this.transformers.get(BYDAY) != null) {
            dateList = this.transformers.get(BYDAY).transform(dateList);
            if (this.log.isDebugEnabled()) {
                this.log.debug("Dates after BYDAY processing: " + dateList);
            }
        } else if (this.frequency == Frequency.WEEKLY || (this.frequency == Frequency.YEARLY && this.yearDayList.isEmpty() && !this.weekNoList.isEmpty() && this.monthDayList.isEmpty())) {
            dateList = new ByDayRule(new WeekDayList(WeekDay.getWeekDay(calendar)), deriveFilterType(), TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)).transform(dateList);
        }
        if (this.transformers.get(BYHOUR) != null) {
            dateList = this.transformers.get(BYHOUR).transform(dateList);
            if (this.log.isDebugEnabled()) {
                this.log.debug("Dates after BYHOUR processing: " + dateList);
            }
        }
        if (this.transformers.get(BYMINUTE) != null) {
            dateList = this.transformers.get(BYMINUTE).transform(dateList);
            if (this.log.isDebugEnabled()) {
                this.log.debug("Dates after BYMINUTE processing: " + dateList);
            }
        }
        if (this.transformers.get(BYSECOND) != null) {
            dateList = this.transformers.get(BYSECOND).transform(dateList);
            if (this.log.isDebugEnabled()) {
                this.log.debug("Dates after BYSECOND processing: " + dateList);
            }
        }
        if (this.transformers.get(BYSETPOS) == null) {
            return dateList;
        }
        DateList dateListTransform = this.transformers.get(BYSETPOS).transform(dateList);
        if (this.log.isDebugEnabled()) {
            this.log.debug("Dates after SETPOS processing: " + dateListTransform);
        }
        return dateListTransform;
    }

    private void increment(java.util.Calendar calendar) {
        calendar.add(this.calIncField, getInterval() >= 1 ? getInterval() : 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void initTransformers() {
        HashMap map = new HashMap();
        this.transformers = map;
        if (this.secondList != null) {
            map.put(BYSECOND, new BySecondRule(this.secondList, this.frequency, TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)));
        } else {
            this.secondList = new NumberList(0, 59, false);
        }
        if (this.minuteList != null) {
            this.transformers.put(BYMINUTE, new ByMinuteRule(this.minuteList, this.frequency, TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)));
        } else {
            this.minuteList = new NumberList(0, 59, false);
        }
        if (this.hourList != null) {
            this.transformers.put(BYHOUR, new ByHourRule(this.hourList, this.frequency, TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)));
        } else {
            this.hourList = new NumberList(0, 23, false);
        }
        if (this.monthDayList != null) {
            this.transformers.put(BYMONTHDAY, new ByMonthDayRule(this.monthDayList, this.frequency, TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)));
        } else {
            this.monthDayList = new NumberList(1, 31, true);
        }
        if (this.yearDayList != null) {
            this.transformers.put(BYYEARDAY, new ByYearDayRule(this.yearDayList, this.frequency, TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)));
        } else {
            this.yearDayList = new NumberList(1, Dates.MAX_DAYS_PER_YEAR, true);
        }
        if (this.weekNoList != null) {
            this.transformers.put(BYWEEKNO, new ByWeekNoRule(this.weekNoList, this.frequency, TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)));
        } else {
            this.weekNoList = new NumberList(1, 53, true);
        }
        if (this.monthList != null) {
            this.transformers.put(BYMONTH, new ByMonthRule(this.monthList, this.frequency, TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)));
        } else {
            this.monthList = new NumberList(1, 12, false);
        }
        if (this.dayList != null) {
            this.transformers.put(BYDAY, new ByDayRule(this.dayList, deriveFilterType(), TimeKt$.ExternalSyntheticApiModelOutline0.m(this.weekStartDay)));
        } else {
            this.dayList = new WeekDayList();
        }
        if (this.setPosList != null) {
            this.transformers.put(BYSETPOS, new BySetPosRule(this.setPosList));
        } else {
            this.setPosList = new NumberList(1, Dates.MAX_DAYS_PER_YEAR, true);
        }
    }

    private String nextToken(Iterator<String> it, String str) {
        try {
            return it.next();
        } catch (NoSuchElementException unused) {
            throw new IllegalArgumentException("Missing expected token, last token: " + str);
        }
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        objectInputStream.defaultReadObject();
        this.log = LoggerFactory.getLogger((Class<?>) Recur.class);
    }

    private java.util.Calendar smartIncrement(java.util.Calendar calendar) {
        java.util.Calendar calendar2;
        int interval = getInterval() >= 1 ? getInterval() : 1;
        int i = this.calIncField;
        if (i != 2 && i != 1) {
            java.util.Calendar calendar3 = (java.util.Calendar) calendar.clone();
            calendar3.add(this.calIncField, interval);
            return calendar3;
        }
        int i2 = 1;
        do {
            calendar2 = (java.util.Calendar) calendar.clone();
            calendar2.add(this.calIncField, interval * i2);
            i2++;
            if (calendar2.get(5) == calendar.get(5)) {
                break;
            }
        } while (i2 <= 12);
        if (i2 <= 12) {
            return (java.util.Calendar) calendar2.clone();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void validateFrequency() {
        if (this.frequency == null) {
            throw new IllegalArgumentException("A recurrence rule MUST contain a FREQ rule part.");
        }
        if (Frequency.SECONDLY.equals(getFrequency())) {
            this.calIncField = 13;
            return;
        }
        if (Frequency.MINUTELY.equals(getFrequency())) {
            this.calIncField = 12;
            return;
        }
        if (Frequency.HOURLY.equals(getFrequency())) {
            this.calIncField = 11;
            return;
        }
        if (Frequency.DAILY.equals(getFrequency())) {
            this.calIncField = 6;
            return;
        }
        if (Frequency.WEEKLY.equals(getFrequency())) {
            this.calIncField = 3;
            return;
        }
        if (Frequency.MONTHLY.equals(getFrequency())) {
            this.calIncField = 2;
        } else {
            if (Frequency.YEARLY.equals(getFrequency())) {
                this.calIncField = 1;
                return;
            }
            throw new IllegalArgumentException("Invalid FREQ rule part '" + this.frequency + "' in recurrence rule");
        }
    }

    public final int getCount() {
        return ((Integer) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(this.count), -1)).intValue();
    }

    public final DateList getDates(Date date, Date date2, Date date3, Value value) {
        return getDates(date, date2, date3, value, -1);
    }

    public final DateList getDates(Date date, Date date2, Date date3, Value value, int i) {
        DateList dateList = new DateList(value);
        if (date instanceof DateTime) {
            DateTime dateTime = (DateTime) date;
            if (dateTime.isUtc()) {
                dateList.setUtc(true);
            } else {
                dateList.setTimeZone(dateTime.getTimeZone());
            }
        }
        java.util.Calendar calendarInstance = getCalendarInstance(date, true);
        java.util.Calendar calendar = (java.util.Calendar) calendarInstance.clone();
        if (this.count == null) {
            java.util.Calendar calendarSmartIncrement = (java.util.Calendar) calendarInstance.clone();
            while (calendarSmartIncrement.getTime().before(date2)) {
                calendarInstance.setTime(calendarSmartIncrement.getTime());
                calendarSmartIncrement = smartIncrement(calendarSmartIncrement);
                if (calendarSmartIncrement == null) {
                    return dateList;
                }
            }
        }
        HashSet hashSet = new HashSet();
        Date next = null;
        int i2 = 0;
        do {
            if (i >= 0 && dateList.size() >= i) {
                break;
            }
            Date dates = Dates.getInstance(calendarInstance.getTime(), value);
            if ((getUntil() != null && next != null && next.after(getUntil())) || ((date3 != null && next != null && next.after(date3)) || (getCount() >= 1 && dateList.size() + hashSet.size() >= getCount()))) {
                break;
            }
            if (dates instanceof DateTime) {
                if (dateList.isUtc()) {
                    ((DateTime) dates).setUtc(true);
                } else {
                    ((DateTime) dates).setTimeZone(dateList.getTimeZone());
                }
            }
            DateList candidates = getCandidates(calendar, dates, value);
            if (candidates.isEmpty()) {
                i2++;
                int i3 = maxIncrementCount;
                if (i3 > 0 && i2 > i3) {
                    break;
                }
            } else {
                Collections.sort(candidates);
                Iterator<Date> it = candidates.iterator();
                while (it.hasNext()) {
                    next = it.next();
                    if (!next.before(date)) {
                        if (!next.before(date2) && !next.after(date3)) {
                            if (getCount() >= 1 && dateList.size() + hashSet.size() >= getCount()) {
                                break;
                            }
                            if (!next.before(date2) && !next.after(date3) && (getUntil() == null || !next.after(getUntil()))) {
                                dateList.add(next);
                            }
                        } else {
                            hashSet.add(next);
                        }
                    }
                }
                i2 = 0;
            }
            calendarInstance = smartIncrement(calendarInstance);
        } while (calendarInstance != null);
        Collections.sort(dateList);
        return dateList;
    }

    public final DateList getDates(Date date, Date date2, Value value) {
        return getDates(date, date, date2, value, -1);
    }

    public final DateList getDates(Date date, Period period, Value value) {
        return getDates(date, period.getStart(), period.getEnd(), value, -1);
    }

    public final WeekDayList getDayList() {
        return this.dayList;
    }

    public final Map<String, String> getExperimentalValues() {
        return this.experimentalValues;
    }

    public final Frequency getFrequency() {
        return this.frequency;
    }

    public final NumberList getHourList() {
        return this.hourList;
    }

    public final int getInterval() {
        return ((Integer) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(this.interval), -1)).intValue();
    }

    public final NumberList getMinuteList() {
        return this.minuteList;
    }

    public final NumberList getMonthDayList() {
        return this.monthDayList;
    }

    public final NumberList getMonthList() {
        return this.monthList;
    }

    public final Date getNextDate(Date date, Date date2) {
        java.util.Calendar calendarInstance = getCalendarInstance(date, true);
        java.util.Calendar calendar = (java.util.Calendar) calendarInstance.clone();
        if (this.count == null) {
            java.util.Calendar calendar2 = (java.util.Calendar) calendarInstance.clone();
            while (calendar2.getTime().before(date2)) {
                calendarInstance.setTime(calendar2.getTime());
                increment(calendar2);
            }
        }
        Value value = date instanceof DateTime ? Value.DATE_TIME : Value.DATE;
        Date next = null;
        int i = 0;
        int i2 = 0;
        while (true) {
            Date dates = Dates.getInstance(calendarInstance.getTime(), value);
            if ((getUntil() != null && next != null && next.after(getUntil())) || (getCount() > 0 && i >= getCount())) {
                break;
            }
            if (Value.DATE_TIME.equals(value)) {
                DateTime dateTime = (DateTime) date;
                if (dateTime.isUtc()) {
                    ((DateTime) dates).setUtc(true);
                } else {
                    ((DateTime) dates).setTimeZone(dateTime.getTimeZone());
                }
            }
            DateList candidates = getCandidates(calendar, dates, value);
            if (candidates.isEmpty()) {
                i2++;
                int i3 = maxIncrementCount;
                if (i3 > 0 && i2 > i3) {
                    break;
                }
            } else {
                Collections.sort(candidates);
                Iterator<Date> it = candidates.iterator();
                while (it.hasNext()) {
                    next = it.next();
                    if (!next.before(date)) {
                        if (!next.after(date2)) {
                            i++;
                        } else {
                            if (getCount() > 0 && i >= getCount()) {
                                break;
                            }
                            if (getUntil() == null || !next.after(getUntil())) {
                                return next;
                            }
                        }
                    }
                }
                i2 = 0;
            }
            increment(calendarInstance);
        }
        return null;
    }

    public final NumberList getSecondList() {
        return this.secondList;
    }

    public final NumberList getSetPosList() {
        return this.setPosList;
    }

    public final Date getUntil() {
        return this.until;
    }

    public final NumberList getWeekNoList() {
        return this.weekNoList;
    }

    public final WeekDay.Day getWeekStartDay() {
        return this.weekStartDay;
    }

    public final NumberList getYearDayList() {
        return this.yearDayList;
    }

    @Deprecated
    public final void setCount(int i) {
        this.count = Integer.valueOf(i);
        this.until = null;
    }

    @Deprecated
    public final void setFrequency(String str) {
        this.frequency = Frequency.valueOf(str);
        validateFrequency();
    }

    @Deprecated
    public final void setInterval(int i) {
        this.interval = Integer.valueOf(i);
    }

    @Deprecated
    public final void setUntil(Date date) {
        this.until = date;
        this.count = -1;
    }

    @Deprecated
    public final void setWeekStartDay(WeekDay.Day day) {
        this.weekStartDay = day;
        if (day != null) {
            this.calendarWeekStartDay = WeekDay.getCalendarDay(WeekDay.getWeekDay(day));
        }
    }

    public final String toString() {
        StringBuilder sb = new StringBuilder("FREQ=");
        sb.append(this.frequency);
        if (this.weekStartDay != null) {
            sb.append(";WKST=");
            sb.append(this.weekStartDay);
        }
        if (this.until != null) {
            sb.append(";UNTIL=");
            sb.append(this.until);
        }
        if (this.count != null) {
            sb.append(";COUNT=");
            sb.append(this.count);
        }
        if (this.interval != null) {
            sb.append(";INTERVAL=");
            sb.append(this.interval);
        }
        if (!this.monthList.isEmpty()) {
            sb.append(";BYMONTH=");
            sb.append(this.monthList);
        }
        if (!this.weekNoList.isEmpty()) {
            sb.append(";BYWEEKNO=");
            sb.append(this.weekNoList);
        }
        if (!this.yearDayList.isEmpty()) {
            sb.append(";BYYEARDAY=");
            sb.append(this.yearDayList);
        }
        if (!this.monthDayList.isEmpty()) {
            sb.append(";BYMONTHDAY=");
            sb.append(this.monthDayList);
        }
        if (!this.dayList.isEmpty()) {
            sb.append(";BYDAY=");
            sb.append(this.dayList);
        }
        if (!this.hourList.isEmpty()) {
            sb.append(";BYHOUR=");
            sb.append(this.hourList);
        }
        if (!this.minuteList.isEmpty()) {
            sb.append(";BYMINUTE=");
            sb.append(this.minuteList);
        }
        if (!this.secondList.isEmpty()) {
            sb.append(";BYSECOND=");
            sb.append(this.secondList);
        }
        if (!this.setPosList.isEmpty()) {
            sb.append(";BYSETPOS=");
            sb.append(this.setPosList);
        }
        return sb.toString();
    }
}
