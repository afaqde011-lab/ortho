package net.fortuna.ical4j.model;

import java.time.Duration;
import java.time.temporal.TemporalAmount;
import java.time.temporal.TemporalUnit;
import java.util.Comparator;
import java.util.function.Predicate;
import kotlinx.coroutines.time.TimeKt$$ExternalSyntheticApiModelOutline0;

/* JADX INFO: loaded from: classes6.dex */
public class TemporalAmountComparator implements Comparator<TemporalAmount> {
    @Override // java.util.Comparator
    public /* bridge */ /* synthetic */ int compare(TemporalAmount temporalAmount, TemporalAmount temporalAmount2) {
        return compare2(TimeKt$$ExternalSyntheticApiModelOutline0.m9387m((Object) temporalAmount), TimeKt$$ExternalSyntheticApiModelOutline0.m9387m((Object) temporalAmount2));
    }

    /* JADX INFO: renamed from: compare, reason: avoid collision after fix types in other method */
    public int compare2(TemporalAmount temporalAmount, TemporalAmount temporalAmount2) {
        int days;
        int days2;
        int i = Integer.MAX_VALUE;
        if (!temporalAmount.getClass().equals(temporalAmount2.getClass())) {
            boolean zAnyMatch = temporalAmount.getUnits().stream().anyMatch(new Predicate() { // from class: net.fortuna.ical4j.model.TemporalAmountComparator$$ExternalSyntheticLambda5
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return ((TemporalUnit) obj).isDateBased();
                }
            });
            if (zAnyMatch != temporalAmount2.getUnits().stream().anyMatch(new Predicate() { // from class: net.fortuna.ical4j.model.TemporalAmountComparator$$ExternalSyntheticLambda6
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return ((TemporalUnit) obj).isDateBased();
                }
            })) {
                return zAnyMatch ? Integer.MAX_VALUE : Integer.MIN_VALUE;
            }
            return 0;
        }
        if (TimeKt$$ExternalSyntheticApiModelOutline0.m$1(temporalAmount) && TimeKt$$ExternalSyntheticApiModelOutline0.m$1(temporalAmount2)) {
            java.time.Period periodM9381m = TimeKt$$ExternalSyntheticApiModelOutline0.m9381m((Object) temporalAmount);
            java.time.Period periodM9381m2 = TimeKt$$ExternalSyntheticApiModelOutline0.m9381m((Object) temporalAmount2);
            if (periodM9381m.isNegative() != periodM9381m2.isNegative()) {
                if (periodM9381m.isNegative()) {
                    i = Integer.MIN_VALUE;
                }
            } else {
                if (periodM9381m.getYears() != periodM9381m2.getYears()) {
                    days = periodM9381m.getYears();
                    days2 = periodM9381m2.getYears();
                } else if (periodM9381m.getMonths() != periodM9381m2.getMonths()) {
                    days = periodM9381m.getMonths();
                    days2 = periodM9381m2.getMonths();
                } else {
                    days = periodM9381m.getDays();
                    days2 = periodM9381m2.getDays();
                }
                i = days - days2;
            }
            return periodM9381m.isNegative() ? -i : i;
        }
        return Duration.from(temporalAmount).compareTo(Duration.from(temporalAmount2));
    }
}
