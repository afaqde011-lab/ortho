package net.fortuna.ical4j.transform.recurrence;

import com.huawei.hms.push.g$;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.stream.Collectors;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import net.fortuna.ical4j.model.Date;
import net.fortuna.ical4j.model.DateList;
import net.fortuna.ical4j.model.Recur;
import net.fortuna.ical4j.model.WeekDay;
import net.fortuna.ical4j.model.WeekDayList;
import net.fortuna.ical4j.model.parameter.Value;
import net.fortuna.ical4j.util.Dates;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ByDayRule extends AbstractDateExpansionRule {
    private final WeekDayList dayList;

    /* JADX INFO: renamed from: net.fortuna.ical4j.transform.recurrence.ByDayRule$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$net$fortuna$ical4j$model$Recur$Frequency;

        static {
            int[] iArr = new int[Recur.Frequency.values().length];
            $SwitchMap$net$fortuna$ical4j$model$Recur$Frequency = iArr;
            try {
                iArr[Recur.Frequency.WEEKLY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$net$fortuna$ical4j$model$Recur$Frequency[Recur.Frequency.MONTHLY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$net$fortuna$ical4j$model$Recur$Frequency[Recur.Frequency.YEARLY.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$net$fortuna$ical4j$model$Recur$Frequency[Recur.Frequency.DAILY.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    private class LimitFilter implements Function<Date, List<Date>> {
        private LimitFilter() {
        }

        /* synthetic */ LimitFilter(ByDayRule byDayRule, AnonymousClass1 anonymousClass1) {
            this();
        }

        @Override // java.util.function.Function
        public List<Date> apply(Date date) {
            return ByDayRule.this.dayList.contains(WeekDay.getWeekDay(ByDayRule.this.getCalendarInstance(date, true))) ? Arrays.asList(date) : Collections.EMPTY_LIST;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    class MonthlyExpansionFilter implements Function<Date, List<Date>> {
        private final Value type;

        public MonthlyExpansionFilter(Value value) {
            this.type = value;
        }

        static /* synthetic */ boolean lambda$apply$1(Calendar calendar, Integer num) {
            return calendar.get(7) == num.intValue();
        }

        @Override // java.util.function.Function
        public List<Date> apply(Date date) {
            ArrayList arrayList = new ArrayList();
            final Calendar calendarInstance = ByDayRule.this.getCalendarInstance(date, true);
            int i = calendarInstance.get(2);
            calendarInstance.set(5, 1);
            while (calendarInstance.get(2) == i) {
                if (!((List) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(ByDayRule.this.dayList.stream(), new Function() { // from class: net.fortuna.ical4j.transform.recurrence.ByDayRule$MonthlyExpansionFilter$$ExternalSyntheticLambda0
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return Integer.valueOf(WeekDay.getCalendarDay((WeekDay) obj));
                    }
                }), new Predicate() { // from class: net.fortuna.ical4j.transform.recurrence.ByDayRule$MonthlyExpansionFilter$$ExternalSyntheticLambda1
                    @Override // java.util.function.Predicate
                    public final boolean test(Object obj) {
                        return ByDayRule.MonthlyExpansionFilter.lambda$apply$1(calendarInstance, (Integer) obj);
                    }
                }), PathTreeWalk$.ExternalSyntheticApiModelOutline0.m())).isEmpty()) {
                    arrayList.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendarInstance), this.type));
                }
                calendarInstance.add(5, 1);
            }
            return arrayList;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    class WeeklyExpansionFilter implements Function<Date, List<Date>> {
        private final Value type;

        public WeeklyExpansionFilter(Value value) {
            this.type = value;
        }

        static /* synthetic */ boolean lambda$apply$1(Calendar calendar, Integer num) {
            return calendar.get(7) == num.intValue();
        }

        @Override // java.util.function.Function
        public List<Date> apply(Date date) {
            ArrayList arrayList = new ArrayList();
            final Calendar calendarInstance = ByDayRule.this.getCalendarInstance(date, true);
            int i = calendarInstance.get(3);
            calendarInstance.set(7, calendarInstance.getFirstDayOfWeek());
            while (calendarInstance.get(3) == i) {
                if (!((List) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(ByDayRule.this.dayList.stream(), new Function() { // from class: net.fortuna.ical4j.transform.recurrence.ByDayRule$WeeklyExpansionFilter$$ExternalSyntheticLambda0
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return Integer.valueOf(WeekDay.getCalendarDay((WeekDay) obj));
                    }
                }), new Predicate() { // from class: net.fortuna.ical4j.transform.recurrence.ByDayRule$WeeklyExpansionFilter$$ExternalSyntheticLambda1
                    @Override // java.util.function.Predicate
                    public final boolean test(Object obj) {
                        return ByDayRule.WeeklyExpansionFilter.lambda$apply$1(calendarInstance, (Integer) obj);
                    }
                }), PathTreeWalk$.ExternalSyntheticApiModelOutline0.m())).isEmpty()) {
                    arrayList.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendarInstance), this.type));
                }
                calendarInstance.add(7, 1);
            }
            return arrayList;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    class YearlyExpansionFilter implements Function<Date, List<Date>> {
        private final Value type;

        public YearlyExpansionFilter(Value value) {
            this.type = value;
        }

        static /* synthetic */ boolean lambda$apply$1(Calendar calendar, Integer num) {
            return calendar.get(7) == num.intValue();
        }

        @Override // java.util.function.Function
        public List<Date> apply(Date date) {
            ArrayList arrayList = new ArrayList();
            final Calendar calendarInstance = ByDayRule.this.getCalendarInstance(date, true);
            int i = calendarInstance.get(1);
            calendarInstance.set(6, 1);
            while (calendarInstance.get(1) == i) {
                if (!((List) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(ByDayRule.this.dayList.stream(), new Function() { // from class: net.fortuna.ical4j.transform.recurrence.ByDayRule$YearlyExpansionFilter$$ExternalSyntheticLambda0
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return Integer.valueOf(WeekDay.getCalendarDay((WeekDay) obj));
                    }
                }), new Predicate() { // from class: net.fortuna.ical4j.transform.recurrence.ByDayRule$YearlyExpansionFilter$$ExternalSyntheticLambda1
                    @Override // java.util.function.Predicate
                    public final boolean test(Object obj) {
                        return ByDayRule.YearlyExpansionFilter.lambda$apply$1(calendarInstance, (Integer) obj);
                    }
                }), PathTreeWalk$.ExternalSyntheticApiModelOutline0.m())).isEmpty()) {
                    arrayList.add(Dates.getInstance(AbstractDateExpansionRule.getTime(date, calendarInstance), this.type));
                }
                calendarInstance.add(6, 1);
            }
            return arrayList;
        }
    }

    public ByDayRule(WeekDayList weekDayList, Recur.Frequency frequency) {
        super(frequency);
        this.dayList = weekDayList;
    }

    public ByDayRule(WeekDayList weekDayList, Recur.Frequency frequency, Optional<WeekDay.Day> optional) {
        super(frequency, optional);
        this.dayList = weekDayList;
    }

    private List<Date> getOffsetDates(DateList dateList, int i) {
        if (i == 0) {
            return dateList;
        }
        DateList dateListInstance = Dates.getDateListInstance(dateList);
        int size = dateList.size();
        if (i < 0 && i >= (-size)) {
            dateListInstance.add(dateList.get(size + i));
            return dateListInstance;
        }
        if (i > 0 && i <= size) {
            dateListInstance.add(dateList.get(i - 1));
        }
        return dateListInstance;
    }

    /* JADX INFO: renamed from: lambda$transform$0$net-fortuna-ical4j-transform-recurrence-ByDayRule, reason: not valid java name */
    /* synthetic */ boolean m12x1f65eaee(WeekDay weekDay, Date date) {
        return getCalendarInstance(date, true).get(7) == WeekDay.getCalendarDay(weekDay);
    }

    /* JADX INFO: renamed from: lambda$transform$2$net-fortuna-ical4j-transform-recurrence-ByDayRule, reason: not valid java name */
    /* synthetic */ void m13xa67c2670(List list, List list2, final DateList dateList, final WeekDay weekDay) {
        list.addAll(getOffsetDates((DateList) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(list2), new Predicate() { // from class: net.fortuna.ical4j.transform.recurrence.ByDayRule$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.m12x1f65eaee(weekDay, (Date) obj);
            }
        }), Collectors.toCollection(new Supplier() { // from class: net.fortuna.ical4j.transform.recurrence.ByDayRule$$ExternalSyntheticLambda3
            @Override // java.util.function.Supplier
            public final Object get() {
                return Dates.getDateListInstance(dateList);
            }
        })), weekDay.getOffset()));
    }

    @Override // net.fortuna.ical4j.transform.Transformer
    public DateList transform(DateList dateList) {
        Function weeklyExpansionFilter;
        if (this.dayList.isEmpty()) {
            return dateList;
        }
        final DateList dateListInstance = Dates.getDateListInstance(dateList);
        int i = AnonymousClass1.$SwitchMap$net$fortuna$ical4j$model$Recur$Frequency[getFrequency().ordinal()];
        if (i == 1) {
            weeklyExpansionFilter = new WeeklyExpansionFilter(dateList.getType());
        } else if (i != 2) {
            weeklyExpansionFilter = i != 3 ? new LimitFilter(this, null) : new YearlyExpansionFilter(dateList.getType());
        } else {
            weeklyExpansionFilter = new MonthlyExpansionFilter(dateList.getType());
        }
        Iterator<Date> it = dateList.iterator();
        while (it.hasNext()) {
            final List list = (List) g$.ExternalSyntheticApiModelOutline0.m(weeklyExpansionFilter, it.next());
            final ArrayList arrayList = new ArrayList();
            this.dayList.forEach(new Consumer() { // from class: net.fortuna.ical4j.transform.recurrence.ByDayRule$$ExternalSyntheticLambda4
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m13xa67c2670(arrayList, list, dateListInstance, (WeekDay) obj);
                }
            });
            dateListInstance.addAll(arrayList);
        }
        return dateListInstance;
    }
}
