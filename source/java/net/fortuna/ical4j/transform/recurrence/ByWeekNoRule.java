package net.fortuna.ical4j.transform.recurrence;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.util.Calendar;
import java.util.Optional;
import net.fortuna.ical4j.model.Date;
import net.fortuna.ical4j.model.DateList;
import net.fortuna.ical4j.model.NumberList;
import net.fortuna.ical4j.model.Recur;
import net.fortuna.ical4j.model.WeekDay;
import net.fortuna.ical4j.util.Dates;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ByWeekNoRule extends AbstractDateExpansionRule {
    private transient Logger log;
    private final NumberList weekNoList;

    public ByWeekNoRule(NumberList numberList, Recur.Frequency frequency) {
        super(frequency);
        this.log = LoggerFactory.getLogger((Class<?>) ByWeekNoRule.class);
        this.weekNoList = numberList;
    }

    public ByWeekNoRule(NumberList numberList, Recur.Frequency frequency, Optional<WeekDay.Day> optional) {
        super(frequency, optional);
        this.log = LoggerFactory.getLogger((Class<?>) ByWeekNoRule.class);
        this.weekNoList = numberList;
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        objectInputStream.defaultReadObject();
        this.log = LoggerFactory.getLogger((Class<?>) Recur.class);
    }

    @Override // net.fortuna.ical4j.transform.Transformer
    public DateList transform(DateList dateList) {
        if (this.weekNoList.isEmpty()) {
            return dateList;
        }
        DateList dateListInstance = Dates.getDateListInstance(dateList);
        Calendar calendarInstance = getCalendarInstance(dateList.get(0), true);
        for (Date date : dateList) {
            int actualMaximum = calendarInstance.getActualMaximum(3);
            for (Integer num : this.weekNoList) {
                if (num.intValue() != 0 && num.intValue() >= -53 && num.intValue() <= 53) {
                    Calendar calendarInstance2 = getCalendarInstance(date, true);
                    if (num.intValue() > 0) {
                        if (actualMaximum >= num.intValue()) {
                            calendarInstance2.set(3, num.intValue());
                            dateListInstance.add(Dates.getInstance(getTime(date, calendarInstance2), dateListInstance.getType()));
                        }
                    } else if (actualMaximum >= (-num.intValue())) {
                        calendarInstance2.set(3, actualMaximum);
                        calendarInstance2.add(3, num.intValue() + 1);
                        dateListInstance.add(Dates.getInstance(getTime(date, calendarInstance2), dateListInstance.getType()));
                    }
                } else if (this.log.isTraceEnabled()) {
                    this.log.trace("Invalid week of year: " + num);
                }
            }
        }
        return dateListInstance;
    }
}
