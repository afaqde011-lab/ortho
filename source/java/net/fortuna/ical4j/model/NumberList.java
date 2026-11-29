package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.StringTokenizer;
import java.util.function.Function;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import net.fortuna.ical4j.util.Numbers;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class NumberList extends ArrayList<Integer> implements Serializable {
    private static final long serialVersionUID = -1667481795613729889L;
    private final boolean allowsNegativeValues;
    private final int maxValue;
    private final int minValue;

    public NumberList() {
        this(Integer.MIN_VALUE, Integer.MAX_VALUE, true);
    }

    public NumberList(int i, int i2, boolean z) {
        this.minValue = i;
        this.maxValue = i2;
        this.allowsNegativeValues = z;
    }

    public NumberList(String str) {
        this(str, Integer.MIN_VALUE, Integer.MAX_VALUE, true);
    }

    public NumberList(String str, int i, int i2, boolean z) {
        this(i, i2, z);
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            add(Integer.valueOf(Numbers.parseInt(stringTokenizer.nextToken())));
        }
    }

    @Override // java.util.ArrayList, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(Integer num) {
        int iIntValue = num.intValue();
        if (((iIntValue >> 31) | ((-iIntValue) >>> 31)) < 0) {
            if (!this.allowsNegativeValues) {
                throw new IllegalArgumentException("Negative value not allowed: " + num);
            }
            iIntValue = Math.abs(iIntValue);
        }
        if (iIntValue >= this.minValue && iIntValue <= this.maxValue) {
            return super.add(num);
        }
        throw new IllegalArgumentException("Value not in range [" + this.minValue + ".." + this.maxValue + "]: " + num);
    }

    @Override // java.util.AbstractCollection
    public final String toString() {
        return (String) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(stream(), new Function() { // from class: net.fortuna.ical4j.model.NumberList$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Integer) obj).toString();
            }
        }), TimeKt$.ExternalSyntheticApiModelOutline0.m(","));
    }
}
