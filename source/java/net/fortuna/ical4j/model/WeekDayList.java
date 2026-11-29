package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.StringTokenizer;
import java.util.function.Function;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import net.fortuna.ical4j.util.CompatibilityHints;
import org.apache.commons.lang3.StringUtils;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class WeekDayList extends ArrayList<WeekDay> implements Serializable {
    private static final long serialVersionUID = 1243262497035300445L;

    public WeekDayList() {
    }

    public WeekDayList(int i) {
        super(i);
    }

    public WeekDayList(String str) {
        boolean zIsHintEnabled = CompatibilityHints.isHintEnabled(CompatibilityHints.KEY_OUTLOOK_COMPATIBILITY);
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            if (zIsHintEnabled) {
                add(new WeekDay(stringTokenizer.nextToken().replaceAll(StringUtils.SPACE, "")));
            } else {
                add(new WeekDay(stringTokenizer.nextToken()));
            }
        }
    }

    public WeekDayList(WeekDay... weekDayArr) {
        addAll(Arrays.asList(weekDayArr));
    }

    @Override // java.util.AbstractCollection
    public final String toString() {
        return (String) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(stream(), new Function() { // from class: net.fortuna.ical4j.model.WeekDayList$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((WeekDay) obj).toString();
            }
        }), TimeKt$.ExternalSyntheticApiModelOutline0.m(","));
    }
}
