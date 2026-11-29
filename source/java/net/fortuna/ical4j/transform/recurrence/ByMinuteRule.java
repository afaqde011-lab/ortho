package net.fortuna.ical4j.transform.recurrence;

import com.ibm.icu.text.UnicodeSet$;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.EnumSet;
import java.util.List;
import java.util.Optional;
import java.util.function.Consumer;
import java.util.function.Function;
import net.fortuna.ical4j.model.Date;
import net.fortuna.ical4j.model.DateList;
import net.fortuna.ical4j.model.NumberList;
import net.fortuna.ical4j.model.Recur;
import net.fortuna.ical4j.model.WeekDay;
import net.fortuna.ical4j.model.parameter.Value;
import net.fortuna.ical4j.util.Dates;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ByMinuteRule extends AbstractDateExpansionRule {
    private final NumberList minuteList;

    /* JADX INFO: Access modifiers changed from: private */
    class ExpansionFilter implements Function<Date, List<Date>> {
        private final Value type;

        public ExpansionFilter(Value value) {
            this.type = value;
        }

        @Override // java.util.function.Function
        public List<Date> apply(final Date date) {
            final ArrayList arrayList = new ArrayList();
            final Calendar calendarInstance = ByMinuteRule.this.getCalendarInstance(date, true);
            ByMinuteRule.this.minuteList.forEach(new Consumer() { // from class: net.fortuna.ical4j.transform.recurrence.ByMinuteRule$ExpansionFilter$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m15x77cbb1cb(calendarInstance, arrayList, date, (Integer) obj);
                }
            });
            return arrayList;
        }

        /* JADX INFO: renamed from: lambda$apply$0$net-fortuna-ical4j-transform-recurrence-ByMinuteRule$ExpansionFilter, reason: not valid java name */
        /* synthetic */ void m15x77cbb1cb(Calendar calendar, List list, Date date, Integer num) {
            calendar.set(12, num.intValue());
            list.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendar), this.type));
        }
    }

    private class LimitFilter implements Function<Date, Optional<Date>> {
        private LimitFilter() {
        }

        @Override // java.util.function.Function
        public Optional<Date> apply(Date date) {
            return ByMinuteRule.this.minuteList.contains(Integer.valueOf(ByMinuteRule.this.getCalendarInstance(date, true).get(12))) ? Optional.of(date) : Optional.empty();
        }
    }

    public ByMinuteRule(NumberList numberList, Recur.Frequency frequency) {
        super(frequency);
        this.minuteList = numberList;
    }

    public ByMinuteRule(NumberList numberList, Recur.Frequency frequency, Optional<WeekDay.Day> optional) {
        super(frequency, optional);
        this.minuteList = numberList;
    }

    @Override // net.fortuna.ical4j.transform.Transformer
    public DateList transform(DateList dateList) {
        if (this.minuteList.isEmpty()) {
            return dateList;
        }
        DateList dateListInstance = Dates.getDateListInstance(dateList);
        for (Date date : dateList) {
            if (EnumSet.of(Recur.Frequency.HOURLY, Recur.Frequency.DAILY, Recur.Frequency.WEEKLY, Recur.Frequency.MONTHLY, Recur.Frequency.YEARLY).contains(getFrequency())) {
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
