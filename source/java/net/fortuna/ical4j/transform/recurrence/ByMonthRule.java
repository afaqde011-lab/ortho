package net.fortuna.ical4j.transform.recurrence;

import com.ibm.icu.text.UnicodeSet$;
import java.util.ArrayList;
import java.util.Calendar;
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
public class ByMonthRule extends AbstractDateExpansionRule {
    private final NumberList monthList;

    /* JADX INFO: Access modifiers changed from: private */
    class ExpansionFilter implements Function<Date, List<Date>> {
        private final Value type;

        public ExpansionFilter(Value value) {
            this.type = value;
        }

        @Override // java.util.function.Function
        public List<Date> apply(final Date date) {
            final ArrayList arrayList = new ArrayList();
            final Calendar calendarInstance = ByMonthRule.this.getCalendarInstance(date, true);
            ByMonthRule.this.monthList.forEach(new Consumer() { // from class: net.fortuna.ical4j.transform.recurrence.ByMonthRule$ExpansionFilter$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m16x2f20aa7(calendarInstance, arrayList, date, (Integer) obj);
                }
            });
            return arrayList;
        }

        /* JADX INFO: renamed from: lambda$apply$0$net-fortuna-ical4j-transform-recurrence-ByMonthRule$ExpansionFilter, reason: not valid java name */
        /* synthetic */ void m16x2f20aa7(Calendar calendar, List list, Date date, Integer num) {
            calendar.roll(2, (num.intValue() - 1) - calendar.get(2));
            list.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendar), this.type));
        }
    }

    private class LimitFilter implements Function<Date, Optional<Date>> {
        private LimitFilter() {
        }

        @Override // java.util.function.Function
        public Optional<Date> apply(Date date) {
            return ByMonthRule.this.monthList.contains(Integer.valueOf(ByMonthRule.this.getCalendarInstance(date, true).get(2) + 1)) ? Optional.of(date) : Optional.empty();
        }
    }

    public ByMonthRule(NumberList numberList, Recur.Frequency frequency) {
        this(numberList, frequency, Optional.empty());
    }

    public ByMonthRule(NumberList numberList, Recur.Frequency frequency, Optional<WeekDay.Day> optional) {
        super(frequency, optional);
        this.monthList = numberList;
    }

    @Override // net.fortuna.ical4j.transform.Transformer
    public DateList transform(DateList dateList) {
        if (this.monthList.isEmpty()) {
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
