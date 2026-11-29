package net.fortuna.ical4j.transform.recurrence;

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

/* JADX INFO: loaded from: classes6.dex */
public class BySecondRule extends AbstractDateExpansionRule {
    private final NumberList secondList;

    public BySecondRule(NumberList numberList, Recur.Frequency frequency) {
        super(frequency);
        this.secondList = numberList;
    }

    public BySecondRule(NumberList numberList, Recur.Frequency frequency, Optional<WeekDay.Day> optional) {
        super(frequency, optional);
        this.secondList = numberList;
    }

    @Override // net.fortuna.ical4j.transform.Transformer
    public DateList transform(DateList dateList) {
        if (this.secondList.isEmpty()) {
            return dateList;
        }
        DateList dateListInstance = Dates.getDateListInstance(dateList);
        for (Date date : dateList) {
            if (getFrequency() == Recur.Frequency.SECONDLY) {
                Optional<Date> optionalApply = new LimitFilter().apply(date);
                if (optionalApply.isPresent()) {
                    dateListInstance.add((Date) optionalApply.get());
                }
            } else {
                dateListInstance.addAll(new ExpansionFilter(dateListInstance.getType()).apply(date));
            }
        }
        return dateListInstance;
    }

    private class LimitFilter implements Function<Date, Optional<Date>> {
        private LimitFilter() {
        }

        @Override // java.util.function.Function
        public Optional<Date> apply(Date date) {
            if (BySecondRule.this.secondList.contains(Integer.valueOf(BySecondRule.this.getCalendarInstance(date, true).get(13)))) {
                return Optional.of(date);
            }
            return Optional.empty();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    class ExpansionFilter implements Function<Date, List<Date>> {
        private final Value type;

        public ExpansionFilter(Value value) {
            this.type = value;
        }

        @Override // java.util.function.Function
        public List<Date> apply(final Date date) {
            final ArrayList arrayList = new ArrayList();
            final Calendar calendarInstance = BySecondRule.this.getCalendarInstance(date, true);
            BySecondRule.this.secondList.forEach(new Consumer() { // from class: net.fortuna.ical4j.transform.recurrence.BySecondRule$ExpansionFilter$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m9478xad2c602b(calendarInstance, arrayList, date, (Integer) obj);
                }
            });
            return arrayList;
        }

        /* JADX INFO: renamed from: lambda$apply$0$net-fortuna-ical4j-transform-recurrence-BySecondRule$ExpansionFilter, reason: not valid java name */
        /* synthetic */ void m9478xad2c602b(Calendar calendar, List list, Date date, Integer num) {
            calendar.set(13, num.intValue());
            list.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendar), this.type));
        }
    }
}
