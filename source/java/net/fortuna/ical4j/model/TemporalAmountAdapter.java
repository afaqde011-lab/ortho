package net.fortuna.ical4j.model;

import com.huawei.hms.push.g$;
import java.io.Serializable;
import java.time.Duration;
import java.time.temporal.TemporalAmount;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import org.apache.commons.lang3.builder.EqualsBuilder;
import org.apache.commons.lang3.builder.HashCodeBuilder;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class TemporalAmountAdapter implements Serializable {
    private final TemporalAmount duration;

    public TemporalAmountAdapter(TemporalAmount temporalAmount) {
        this.duration = temporalAmount;
    }

    private String durationToString(Duration duration) {
        String strM;
        Duration durationM$1 = TimeKt$.ExternalSyntheticApiModelOutline0.m$1(duration);
        int iM = PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(durationM$1) != 0 ? ((int) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(durationM$1)) / 86400 : 0;
        if (iM != 0) {
            Duration durationM = TimeKt$.ExternalSyntheticApiModelOutline0.m(durationM$1, iM);
            if (PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(durationM) != 0) {
                int iM2 = ((int) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(durationM)) / 3600;
                long j = iM2;
                int iM3 = ((int) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(durationM, j))) / 60;
                int iM4 = (int) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m$2(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(durationM, j), iM3));
                if (iM2 > 0) {
                    strM = iM4 > 0 ? String.format("P%dDT%dH%dM%dS", Integer.valueOf(iM), Integer.valueOf(iM2), Integer.valueOf(iM3), Integer.valueOf(iM4)) : String.format("P%dDT%dH", Integer.valueOf(iM), Integer.valueOf(iM2));
                } else if (iM3 > 0) {
                    strM = String.format("P%dDT%dM", Integer.valueOf(iM), Integer.valueOf(iM3));
                } else {
                    strM = iM4 > 0 ? String.format("P%dDT%dS", Integer.valueOf(iM), Integer.valueOf(iM4)) : null;
                }
            } else {
                strM = String.format("P%dD", Integer.valueOf(iM));
            }
        } else {
            strM = TimeKt$.ExternalSyntheticApiModelOutline0.m(durationM$1);
        }
        if (!TimeKt$.ExternalSyntheticApiModelOutline0.m(duration)) {
            return strM;
        }
        return "-" + strM;
    }

    public static TemporalAmountAdapter from(Dur dur) {
        TemporalAmount temporalAmountM;
        if (dur.getWeeks() > 0) {
            java.time.Period periodM$1 = TimeKt$.ExternalSyntheticApiModelOutline0.m$1(dur.getWeeks());
            temporalAmountM = periodM$1;
            if (dur.isNegative()) {
                temporalAmountM = TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM$1);
            }
        } else {
            Duration durationM$5 = TimeKt$.ExternalSyntheticApiModelOutline0.m$5(TimeKt$.ExternalSyntheticApiModelOutline0.m$4(TimeKt$.ExternalSyntheticApiModelOutline0.m$3(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(dur.getDays()), dur.getHours()), dur.getMinutes()), dur.getSeconds());
            temporalAmountM = durationM$5;
            if (dur.isNegative()) {
                temporalAmountM = TimeKt$.ExternalSyntheticApiModelOutline0.m(durationM$5);
            }
        }
        return new TemporalAmountAdapter(temporalAmountM);
    }

    public static TemporalAmountAdapter fromDateRange(java.util.Date date, java.util.Date date2) {
        long time = date2.getTime() - date.getTime();
        return new TemporalAmountAdapter(time % 86400000 == 0 ? TimeKt$.ExternalSyntheticApiModelOutline0.m(((int) time) / 86400000) : TimeKt$.ExternalSyntheticApiModelOutline0.m(time));
    }

    public static TemporalAmountAdapter parse(String str) {
        return new TemporalAmountAdapter(str.matches("([+-])?P.*(W|D)") ? TimeKt$.ExternalSyntheticApiModelOutline0.m(str) : TimeKt$.ExternalSyntheticApiModelOutline0.m(str));
    }

    private String periodToString(java.time.Period period) {
        String strM;
        java.time.Period periodM = TimeKt$.ExternalSyntheticApiModelOutline0.m(period) ? TimeKt$.ExternalSyntheticApiModelOutline0.m(period) : period;
        if (TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM) != 0) {
            strM = String.format("P%dW", Integer.valueOf(TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM) * 52));
        } else if (TimeKt$.ExternalSyntheticApiModelOutline0.m$1(periodM) != 0) {
            strM = String.format("P%dW", Integer.valueOf(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(periodM) * 4));
        } else {
            strM = TimeKt$.ExternalSyntheticApiModelOutline0.m$2(periodM) % 7 == 0 ? String.format("P%dW", Integer.valueOf(TimeKt$.ExternalSyntheticApiModelOutline0.m$2(periodM) / 7)) : TimeKt$.ExternalSyntheticApiModelOutline0.m(periodM);
        }
        if (!TimeKt$.ExternalSyntheticApiModelOutline0.m(period)) {
            return strM;
        }
        return "-" + strM;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return new EqualsBuilder().append(this.duration, ((TemporalAmountAdapter) obj).duration).isEquals();
    }

    public TemporalAmount getDuration() {
        return this.duration;
    }

    public final java.util.Date getTime(java.util.Date date) {
        return TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(this.duration, g$.ExternalSyntheticApiModelOutline0.m(date))));
    }

    public int hashCode() {
        return new HashCodeBuilder(17, 37).append(this.duration).toHashCode();
    }

    public String toString() {
        if (TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(), this.duration) || TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(), this.duration)) {
            return this.duration.toString();
        }
        return TimeKt$.ExternalSyntheticApiModelOutline0.m$1(this.duration) ? periodToString(TimeKt$.ExternalSyntheticApiModelOutline0.m$1(TimeKt$.ExternalSyntheticApiModelOutline0.m(this.duration))) : durationToString(TimeKt$.ExternalSyntheticApiModelOutline0.m(this.duration));
    }
}
