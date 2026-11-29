package net.fortuna.ical4j.model;

import java.time.temporal.TemporalAmount;
import java.time.temporal.TemporalUnit;
import java.util.Comparator;
import java.util.function.Predicate;
import kotlinx.coroutines.time.TimeKt$;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class TemporalAmountComparator implements Comparator<TemporalAmount> {
    @Override // java.util.Comparator
    public /* bridge */ /* synthetic */ int compare(TemporalAmount temporalAmount, TemporalAmount temporalAmount2) {
        return compare2(TimeKt$.ExternalSyntheticApiModelOutline0.m(temporalAmount), TimeKt$.ExternalSyntheticApiModelOutline0.m(temporalAmount2));
    }

    /* JADX INFO: renamed from: compare, reason: avoid collision after fix types in other method */
    public int compare2(TemporalAmount temporalAmount, TemporalAmount temporalAmount2) {
        int iM$2;
        int iM$3;
        int i = Integer.MAX_VALUE;
        if (!temporalAmount.getClass().equals(temporalAmount2.getClass())) {
            boolean zM = TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(temporalAmount)), new Predicate() { // from class: net.fortuna.ical4j.model.TemporalAmountComparator$$ExternalSyntheticLambda5
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return TimeKt$.ExternalSyntheticApiModelOutline0.m((TemporalUnit) obj);
                }
            });
            if (zM != TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(temporalAmount2)), new Predicate() { // from class: net.fortuna.ical4j.model.TemporalAmountComparator$$ExternalSyntheticLambda6
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return TimeKt$.ExternalSyntheticApiModelOutline0.m((TemporalUnit) obj);
                }
            })) {
                return zM ? Integer.MAX_VALUE : Integer.MIN_VALUE;
            }
            return 0;
        }
        if (!TimeKt$.ExternalSyntheticApiModelOutline0.m$1(temporalAmount) || !TimeKt$.ExternalSyntheticApiModelOutline0.m$1(temporalAmount2)) {
            return TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(temporalAmount), TimeKt$.ExternalSyntheticApiModelOutline0.m(temporalAmount2));
        }
        java.time.Period periodM = TimeKt$.ExternalSyntheticApiModelOutline0.m(temporalAmount);
        java.time.Period periodM2 = TimeKt$.ExternalSyntheticApiModelOutline0.m(temporalAmount2);
        if (TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM) == TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM2)) {
            if (TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM) != TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM2)) {
                iM$2 = TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM);
                iM$3 = TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM2);
            } else if (TimeKt$.ExternalSyntheticApiModelOutline0.m$1(periodM) != TimeKt$.ExternalSyntheticApiModelOutline0.m$1(periodM2)) {
                iM$2 = TimeKt$.ExternalSyntheticApiModelOutline0.m$1(periodM);
                iM$3 = TimeKt$.ExternalSyntheticApiModelOutline0.m$1(periodM2);
            } else {
                iM$2 = TimeKt$.ExternalSyntheticApiModelOutline0.m$2(periodM);
                iM$3 = TimeKt$.ExternalSyntheticApiModelOutline0.m$2(periodM2);
            }
            i = iM$2 - iM$3;
        } else if (TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM)) {
            i = Integer.MIN_VALUE;
        }
        return TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM) ? -i : i;
    }
}
