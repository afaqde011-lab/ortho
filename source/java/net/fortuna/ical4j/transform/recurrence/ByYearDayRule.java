package net.fortuna.ical4j.transform.recurrence;

import com.ibm.icu.text.UnicodeSet$;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;
import java.util.function.Function;
import net.fortuna.ical4j.model.Date;
import net.fortuna.ical4j.model.DateList;
import net.fortuna.ical4j.model.NumberList;
import net.fortuna.ical4j.model.Recur;
import net.fortuna.ical4j.model.WeekDay;
import net.fortuna.ical4j.model.parameter.Value;
import net.fortuna.ical4j.util.Dates;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ByYearDayRule extends AbstractDateExpansionRule {
    private transient Logger log;
    private final NumberList yearDayList;

    private class ExpansionFilter implements Function<Date, List<Date>> {
        private final Value type;

        public ExpansionFilter(Value value) {
            this.type = value;
        }

        @Override // java.util.function.Function
        public List<Date> apply(Date date) {
            ArrayList arrayList = new ArrayList();
            Calendar calendarInstance = ByYearDayRule.this.getCalendarInstance(date, false);
            Iterator<Integer> it = ByYearDayRule.this.yearDayList.iterator();
            while (it.hasNext()) {
                int iIntValue = it.next().intValue();
                if (iIntValue != 0 && iIntValue >= -366 && iIntValue <= 366) {
                    int actualMaximum = calendarInstance.getActualMaximum(6);
                    if (iIntValue > 0) {
                        if (actualMaximum >= iIntValue) {
                            calendarInstance.set(6, iIntValue);
                            arrayList.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendarInstance), this.type));
                        }
                    } else if (actualMaximum >= (-iIntValue)) {
                        calendarInstance.set(6, actualMaximum);
                        calendarInstance.add(6, iIntValue + 1);
                        arrayList.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendarInstance), this.type));
                    }
                } else if (ByYearDayRule.this.log.isTraceEnabled()) {
                    ByYearDayRule.this.log.trace("Invalid day of year: " + iIntValue);
                }
            }
            return arrayList;
        }
    }

    private class LimitFilter implements Function<Date, Optional<Date>> {
        private LimitFilter() {
        }

        @Override // java.util.function.Function
        public Optional<Date> apply(Date date) {
            return ByYearDayRule.this.yearDayList.contains(Integer.valueOf(ByYearDayRule.this.getCalendarInstance(date, true).get(6))) ? Optional.of(date) : Optional.empty();
        }
    }

    public ByYearDayRule(NumberList numberList, Recur.Frequency frequency) {
        super(frequency);
        this.log = LoggerFactory.getLogger((Class<?>) ByYearDayRule.class);
        this.yearDayList = numberList;
    }

    public ByYearDayRule(NumberList numberList, Recur.Frequency frequency, Optional<WeekDay.Day> optional) {
        super(frequency, optional);
        this.log = LoggerFactory.getLogger((Class<?>) ByYearDayRule.class);
        this.yearDayList = numberList;
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        objectInputStream.defaultReadObject();
        this.log = LoggerFactory.getLogger((Class<?>) Recur.class);
    }

    @Override // net.fortuna.ical4j.transform.Transformer
    public DateList transform(DateList dateList) {
        if (this.yearDayList.isEmpty()) {
            return dateList;
        }
        DateList dateListInstance = Dates.getDateListInstance(dateList);
        for (Date date : dateList) {
            if (getFrequency() == Recur.Frequency.YEARLY) {
                dateListInstance.addAll(new ExpansionFilter(dateListInstance.getType()).apply(date));
            } else {
                Optional<Date> optionalApply = new LimitFilter().apply(date);
                if (UnicodeSet$.ExternalSyntheticApiModelOutline0.m(optionalApply)) {
                    dateListInstance.add((Date) UnicodeSet$.ExternalSyntheticApiModelOutline0.m(optionalApply));
                }
            }
        }
        return dateListInstance;
    }
}
