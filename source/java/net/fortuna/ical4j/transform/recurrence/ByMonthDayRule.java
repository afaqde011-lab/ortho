package net.fortuna.ical4j.transform.recurrence;

import com.ibm.icu.text.UnicodeSet$;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.EnumSet;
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
public class ByMonthDayRule extends AbstractDateExpansionRule {
    private transient Logger log;
    private final NumberList monthDayList;

    private class ExpansionFilter implements Function<Date, List<Date>> {
        private final Value type;

        public ExpansionFilter(Value value) {
            this.type = value;
        }

        @Override // java.util.function.Function
        public List<Date> apply(Date date) {
            ArrayList arrayList = new ArrayList();
            Calendar calendarInstance = ByMonthDayRule.this.getCalendarInstance(date, false);
            Iterator<Integer> it = ByMonthDayRule.this.monthDayList.iterator();
            while (it.hasNext()) {
                int iIntValue = it.next().intValue();
                if (iIntValue != 0 && iIntValue >= -31 && iIntValue <= 31) {
                    int actualMaximum = calendarInstance.getActualMaximum(5);
                    if (iIntValue > 0) {
                        if (actualMaximum >= iIntValue) {
                            calendarInstance.set(5, iIntValue);
                            arrayList.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendarInstance), this.type));
                        }
                    } else if (actualMaximum >= (-iIntValue)) {
                        calendarInstance.set(5, actualMaximum);
                        calendarInstance.add(5, iIntValue + 1);
                        arrayList.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendarInstance), this.type));
                    }
                } else if (ByMonthDayRule.this.log.isTraceEnabled()) {
                    ByMonthDayRule.this.log.trace("Invalid day of month: " + iIntValue);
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
            return ByMonthDayRule.this.monthDayList.contains(Integer.valueOf(ByMonthDayRule.this.getCalendarInstance(date, true).get(5))) ? Optional.of(date) : Optional.empty();
        }
    }

    public ByMonthDayRule(NumberList numberList, Recur.Frequency frequency) {
        super(frequency);
        this.log = LoggerFactory.getLogger((Class<?>) ByMonthDayRule.class);
        this.monthDayList = numberList;
    }

    public ByMonthDayRule(NumberList numberList, Recur.Frequency frequency, Optional<WeekDay.Day> optional) {
        super(frequency, optional);
        this.log = LoggerFactory.getLogger((Class<?>) ByMonthDayRule.class);
        this.monthDayList = numberList;
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        objectInputStream.defaultReadObject();
        this.log = LoggerFactory.getLogger((Class<?>) Recur.class);
    }

    @Override // net.fortuna.ical4j.transform.Transformer
    public DateList transform(DateList dateList) {
        if (this.monthDayList.isEmpty()) {
            return dateList;
        }
        DateList dateListInstance = Dates.getDateListInstance(dateList);
        for (Date date : dateList) {
            if (EnumSet.of(Recur.Frequency.MONTHLY, Recur.Frequency.YEARLY).contains(getFrequency())) {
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
