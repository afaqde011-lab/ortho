package com.ibm.icu.util;

import com.ibm.icu.impl.locale.LSR;
import com.ibm.icu.impl.locale.LikelySubtags;
import com.ibm.icu.impl.locale.LocaleDistance;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: loaded from: classes5.dex */
public final class LocaleMatcher {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final boolean TRACE_MATCHER = false;
    private final Locale defaultLocale;
    private final ULocale defaultULocale;
    private final int demotionPerDesiredLocale;
    private final Direction direction;
    private final FavorSubtag favorSubtag;
    private final int[] supportedIndexes;
    private final LSR[] supportedLSRs;
    private final int supportedLSRsLength;
    private final Locale[] supportedLocales;
    private final Map<LSR, Integer> supportedLsrToIndex;
    private final ULocale[] supportedULocales;
    private final int thresholdDistance;
    private static final LSR UND_LSR = new LSR("und", "", "", 7);
    private static final ULocale UND_ULOCALE = new ULocale("und");
    private static final Locale UND_LOCALE = new Locale("und");
    private static final Locale EMPTY_LOCALE = new Locale("");

    public enum Demotion {
        NONE,
        REGION
    }

    public enum Direction {
        WITH_ONE_WAY,
        ONLY_TWO_WAY
    }

    public enum FavorSubtag {
        LANGUAGE,
        SCRIPT
    }

    private static abstract class LsrIterator implements Iterator<LSR> {
        int bestDesiredIndex;

        public abstract void rememberCurrent(int i);

        private LsrIterator() {
            this.bestDesiredIndex = -1;
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }
    }

    public static final class Result {
        private final int desiredIndex;
        private final Locale desiredLocale;
        private final ULocale desiredULocale;
        private final int supportedIndex;
        private final Locale supportedLocale;
        private final ULocale supportedULocale;

        private Result(ULocale uLocale, ULocale uLocale2, Locale locale, Locale locale2, int i, int i2) {
            this.desiredULocale = uLocale;
            this.supportedULocale = uLocale2;
            this.desiredLocale = locale;
            this.supportedLocale = locale2;
            this.desiredIndex = i;
            this.supportedIndex = i2;
        }

        public ULocale getDesiredULocale() {
            Locale locale;
            ULocale uLocale = this.desiredULocale;
            return (uLocale != null || (locale = this.desiredLocale) == null) ? uLocale : ULocale.forLocale(locale);
        }

        public Locale getDesiredLocale() {
            ULocale uLocale;
            Locale locale = this.desiredLocale;
            return (locale != null || (uLocale = this.desiredULocale) == null) ? locale : uLocale.toLocale();
        }

        public ULocale getSupportedULocale() {
            return this.supportedULocale;
        }

        public Locale getSupportedLocale() {
            return this.supportedLocale;
        }

        public int getDesiredIndex() {
            return this.desiredIndex;
        }

        public int getSupportedIndex() {
            return this.supportedIndex;
        }

        public ULocale makeResolvedULocale() {
            ULocale desiredULocale = getDesiredULocale();
            ULocale uLocale = this.supportedULocale;
            if (uLocale == null || desiredULocale == null || uLocale.equals(desiredULocale)) {
                return this.supportedULocale;
            }
            ULocale.Builder locale = new ULocale.Builder().setLocale(this.supportedULocale);
            String country = desiredULocale.getCountry();
            if (!country.isEmpty()) {
                locale.setRegion(country);
            }
            String variant = desiredULocale.getVariant();
            if (!variant.isEmpty()) {
                locale.setVariant(variant);
            }
            Iterator<Character> it2 = desiredULocale.getExtensionKeys().iterator();
            while (it2.hasNext()) {
                char cCharValue = it2.next().charValue();
                locale.setExtension(cCharValue, desiredULocale.getExtension(cCharValue));
            }
            return locale.build();
        }

        public Locale makeResolvedLocale() {
            ULocale uLocaleMakeResolvedULocale = makeResolvedULocale();
            if (uLocaleMakeResolvedULocale != null) {
                return uLocaleMakeResolvedULocale.toLocale();
            }
            return null;
        }
    }

    public static final class Builder {
        private ULocale defaultLocale;
        private Demotion demotion;
        private Direction direction;
        private FavorSubtag favor;
        private ULocale maxDistanceDesired;
        private ULocale maxDistanceSupported;
        private List<ULocale> supportedLocales;
        private int thresholdDistance;
        private boolean withDefault;

        private Builder() {
            this.thresholdDistance = -1;
            this.withDefault = true;
        }

        public Builder setSupportedLocales(String str) {
            return setSupportedULocales(LocalePriorityList.add(str).build().getULocales());
        }

        public Builder setSupportedULocales(Collection<ULocale> collection) {
            this.supportedLocales = new ArrayList(collection);
            return this;
        }

        public Builder setSupportedLocales(Collection<Locale> collection) {
            this.supportedLocales = new ArrayList(collection.size());
            Iterator<Locale> it2 = collection.iterator();
            while (it2.hasNext()) {
                this.supportedLocales.add(ULocale.forLocale(it2.next()));
            }
            return this;
        }

        public Builder addSupportedULocale(ULocale uLocale) {
            if (this.supportedLocales == null) {
                this.supportedLocales = new ArrayList();
            }
            this.supportedLocales.add(uLocale);
            return this;
        }

        public Builder addSupportedLocale(Locale locale) {
            return addSupportedULocale(ULocale.forLocale(locale));
        }

        public Builder setNoDefaultLocale() {
            this.defaultLocale = null;
            this.withDefault = false;
            return this;
        }

        public Builder setDefaultULocale(ULocale uLocale) {
            this.defaultLocale = uLocale;
            this.withDefault = true;
            return this;
        }

        public Builder setDefaultLocale(Locale locale) {
            this.defaultLocale = ULocale.forLocale(locale);
            this.withDefault = true;
            return this;
        }

        public Builder setFavorSubtag(FavorSubtag favorSubtag) {
            this.favor = favorSubtag;
            return this;
        }

        public Builder setDemotionPerDesiredLocale(Demotion demotion) {
            this.demotion = demotion;
            return this;
        }

        public Builder setDirection(Direction direction) {
            this.direction = direction;
            return this;
        }

        public Builder setMaxDistance(Locale locale, Locale locale2) {
            if (locale == null || locale2 == null) {
                throw new IllegalArgumentException("desired/supported locales must not be null");
            }
            return setMaxDistance(ULocale.forLocale(locale), ULocale.forLocale(locale2));
        }

        public Builder setMaxDistance(ULocale uLocale, ULocale uLocale2) {
            if (uLocale == null || uLocale2 == null) {
                throw new IllegalArgumentException("desired/supported locales must not be null");
            }
            this.maxDistanceDesired = uLocale;
            this.maxDistanceSupported = uLocale2;
            return this;
        }

        @Deprecated
        public Builder internalSetThresholdDistance(int i) {
            if (i > 100) {
                i = 100;
            }
            this.thresholdDistance = i;
            return this;
        }

        public LocaleMatcher build() {
            return new LocaleMatcher(this);
        }

        public String toString() {
            StringBuilder sb = new StringBuilder("{LocaleMatcher.Builder");
            List<ULocale> list = this.supportedLocales;
            if (list != null && !list.isEmpty()) {
                sb.append(" supported={");
                sb.append(this.supportedLocales);
                sb.append(AbstractJsonLexerKt.END_OBJ);
            }
            if (this.defaultLocale != null) {
                sb.append(" default=");
                sb.append(this.defaultLocale);
            }
            if (this.favor != null) {
                sb.append(" distance=");
                sb.append(this.favor);
            }
            int i = this.thresholdDistance;
            if (i >= 0) {
                sb.append(String.format(" threshold=%d", Integer.valueOf(i)));
            }
            if (this.demotion != null) {
                sb.append(" demotion=");
                sb.append(this.demotion);
            }
            sb.append(AbstractJsonLexerKt.END_OBJ);
            return sb.toString();
        }
    }

    public static Builder builder() {
        return new Builder();
    }

    public LocaleMatcher(LocalePriorityList localePriorityList) {
        this(builder().setSupportedULocales(localePriorityList.getULocales()));
    }

    public LocaleMatcher(String str) {
        this(builder().setSupportedLocales(str));
    }

    private LocaleMatcher(Builder builder) {
        Locale locale;
        LSR maximalLsrOrUnd;
        int defaultScriptDistance;
        int i;
        ULocale uLocale = builder.defaultLocale;
        if (uLocale != null) {
            locale = uLocale.toLocale();
            maximalLsrOrUnd = getMaximalLsrOrUnd(uLocale);
        } else {
            locale = null;
            maximalLsrOrUnd = null;
        }
        int i2 = 0;
        int size = builder.supportedLocales != null ? builder.supportedLocales.size() : 0;
        this.supportedULocales = new ULocale[size];
        this.supportedLocales = new Locale[size];
        LSR[] lsrArr = new LSR[size];
        if (size > 0) {
            int i3 = 0;
            for (ULocale uLocale2 : builder.supportedLocales) {
                this.supportedULocales[i3] = uLocale2;
                this.supportedLocales[i3] = uLocale2.toLocale();
                lsrArr[i3] = getMaximalLsrOrUnd(uLocale2);
                i3++;
            }
        }
        this.supportedLsrToIndex = new HashMap(size);
        this.supportedLSRs = new LSR[size];
        this.supportedIndexes = new int[size];
        byte[] bArr = new byte[size];
        ULocale[] uLocaleArr = this.supportedULocales;
        int length = uLocaleArr.length;
        int i4 = 0;
        int iPutIfAbsent = 0;
        int i5 = 0;
        int i6 = 0;
        while (i4 < length) {
            ULocale uLocale3 = uLocaleArr[i4];
            LSR lsr = lsrArr[i6];
            if (maximalLsrOrUnd == null && builder.withDefault) {
                Locale locale2 = this.supportedLocales[i2];
                iPutIfAbsent = putIfAbsent(lsr, i2, iPutIfAbsent);
                locale = locale2;
                maximalLsrOrUnd = lsr;
                uLocale = uLocale3;
            } else {
                if (maximalLsrOrUnd != null && lsr.isEquivalentTo(maximalLsrOrUnd)) {
                    iPutIfAbsent = putIfAbsent(lsr, i6, iPutIfAbsent);
                } else {
                    i = i2;
                    if (LocaleDistance.INSTANCE.isParadigmLSR(lsr)) {
                        bArr[i6] = 2;
                        i5++;
                    } else {
                        bArr[i6] = 3;
                    }
                }
                i6++;
                i4++;
                i2 = i;
            }
            i = i2;
            i6++;
            i4++;
            i2 = i;
        }
        int i7 = i2;
        byte b = 3;
        int i8 = i5 + iPutIfAbsent;
        for (int i9 = i7; i9 < size && iPutIfAbsent < i8; i9++) {
            if (bArr[i9] == 2) {
                iPutIfAbsent = putIfAbsent(lsrArr[i9], i9, iPutIfAbsent);
            }
        }
        int i10 = i7;
        while (i10 < size) {
            byte b2 = b;
            if (bArr[i10] == b2) {
                iPutIfAbsent = putIfAbsent(lsrArr[i10], i10, iPutIfAbsent);
            }
            i10++;
            b = b2;
        }
        this.supportedLSRsLength = iPutIfAbsent;
        this.defaultULocale = uLocale;
        this.defaultLocale = locale;
        this.demotionPerDesiredLocale = builder.demotion == Demotion.NONE ? i7 : LocaleDistance.INSTANCE.getDefaultDemotionPerDesiredLocale();
        FavorSubtag favorSubtag = builder.favor;
        this.favorSubtag = favorSubtag;
        Direction direction = builder.direction;
        this.direction = direction;
        if (builder.thresholdDistance >= 0) {
            defaultScriptDistance = builder.thresholdDistance;
        } else if (builder.maxDistanceDesired != null) {
            LocaleDistance localeDistance = LocaleDistance.INSTANCE;
            LSR maximalLsrOrUnd2 = getMaximalLsrOrUnd(builder.maxDistanceDesired);
            LSR[] lsrArr2 = new LSR[1];
            lsrArr2[i7] = getMaximalLsrOrUnd(builder.maxDistanceSupported);
            defaultScriptDistance = 1 + LocaleDistance.getDistanceFloor(localeDistance.getBestIndexAndDistance(maximalLsrOrUnd2, lsrArr2, 1, LocaleDistance.shiftDistance(100), favorSubtag, direction));
        } else {
            defaultScriptDistance = LocaleDistance.INSTANCE.getDefaultScriptDistance();
        }
        this.thresholdDistance = defaultScriptDistance;
    }

    private final int putIfAbsent(LSR lsr, int i, int i2) {
        if (this.supportedLsrToIndex.containsKey(lsr)) {
            return i2;
        }
        this.supportedLsrToIndex.put(lsr, Integer.valueOf(i));
        this.supportedLSRs[i2] = lsr;
        int i3 = i2 + 1;
        this.supportedIndexes[i2] = i;
        return i3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final LSR getMaximalLsrOrUnd(ULocale uLocale) {
        if (uLocale.equals(UND_ULOCALE)) {
            return UND_LSR;
        }
        return LikelySubtags.INSTANCE.makeMaximizedLsrFrom(uLocale, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final LSR getMaximalLsrOrUnd(Locale locale) {
        if (locale.equals(UND_LOCALE) || locale.equals(EMPTY_LOCALE)) {
            return UND_LSR;
        }
        return LikelySubtags.INSTANCE.makeMaximizedLsrFrom(locale);
    }

    private static final class ULocaleLsrIterator extends LsrIterator {
        private ULocale current;
        private Iterator<ULocale> locales;
        private ULocale remembered;

        ULocaleLsrIterator(Iterator<ULocale> it2) {
            super();
            this.locales = it2;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.locales.hasNext();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.Iterator
        public LSR next() {
            ULocale next = this.locales.next();
            this.current = next;
            return LocaleMatcher.getMaximalLsrOrUnd(next);
        }

        @Override // com.ibm.icu.util.LocaleMatcher.LsrIterator
        public void rememberCurrent(int i) {
            this.bestDesiredIndex = i;
            this.remembered = this.current;
        }
    }

    private static final class LocaleLsrIterator extends LsrIterator {
        private Locale current;
        private Iterator<Locale> locales;
        private Locale remembered;

        LocaleLsrIterator(Iterator<Locale> it2) {
            super();
            this.locales = it2;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.locales.hasNext();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.Iterator
        public LSR next() {
            Locale next = this.locales.next();
            this.current = next;
            return LocaleMatcher.getMaximalLsrOrUnd(next);
        }

        @Override // com.ibm.icu.util.LocaleMatcher.LsrIterator
        public void rememberCurrent(int i) {
            this.bestDesiredIndex = i;
            this.remembered = this.current;
        }
    }

    public ULocale getBestMatch(ULocale uLocale) {
        int bestSuppIndex = getBestSuppIndex(getMaximalLsrOrUnd(uLocale), null);
        return bestSuppIndex >= 0 ? this.supportedULocales[bestSuppIndex] : this.defaultULocale;
    }

    public ULocale getBestMatch(Iterable<ULocale> iterable) {
        Iterator<ULocale> it2 = iterable.iterator();
        if (!it2.hasNext()) {
            return this.defaultULocale;
        }
        ULocaleLsrIterator uLocaleLsrIterator = new ULocaleLsrIterator(it2);
        int bestSuppIndex = getBestSuppIndex(uLocaleLsrIterator.next(), uLocaleLsrIterator);
        return bestSuppIndex >= 0 ? this.supportedULocales[bestSuppIndex] : this.defaultULocale;
    }

    public ULocale getBestMatch(String str) {
        return getBestMatch(LocalePriorityList.add(str).build());
    }

    public Locale getBestLocale(Locale locale) {
        int bestSuppIndex = getBestSuppIndex(getMaximalLsrOrUnd(locale), null);
        return bestSuppIndex >= 0 ? this.supportedLocales[bestSuppIndex] : this.defaultLocale;
    }

    public Locale getBestLocale(Iterable<Locale> iterable) {
        Iterator<Locale> it2 = iterable.iterator();
        if (!it2.hasNext()) {
            return this.defaultLocale;
        }
        LocaleLsrIterator localeLsrIterator = new LocaleLsrIterator(it2);
        int bestSuppIndex = getBestSuppIndex(localeLsrIterator.next(), localeLsrIterator);
        return bestSuppIndex >= 0 ? this.supportedLocales[bestSuppIndex] : this.defaultLocale;
    }

    private Result defaultResult() {
        return new Result(null, this.defaultULocale, null, this.defaultLocale, -1, -1);
    }

    private Result makeResult(ULocale uLocale, ULocaleLsrIterator uLocaleLsrIterator, int i) {
        if (i < 0) {
            return defaultResult();
        }
        if (uLocale != null) {
            return new Result(uLocale, this.supportedULocales[i], null, this.supportedLocales[i], 0, i);
        }
        return new Result(uLocaleLsrIterator.remembered, this.supportedULocales[i], null, this.supportedLocales[i], uLocaleLsrIterator.bestDesiredIndex, i);
    }

    private Result makeResult(Locale locale, LocaleLsrIterator localeLsrIterator, int i) {
        if (i < 0) {
            return defaultResult();
        }
        if (locale != null) {
            return new Result(null, this.supportedULocales[i], locale, this.supportedLocales[i], 0, i);
        }
        return new Result(null, this.supportedULocales[i], localeLsrIterator.remembered, this.supportedLocales[i], localeLsrIterator.bestDesiredIndex, i);
    }

    public Result getBestMatchResult(ULocale uLocale) {
        return makeResult(uLocale, (ULocaleLsrIterator) null, getBestSuppIndex(getMaximalLsrOrUnd(uLocale), null));
    }

    public Result getBestMatchResult(Iterable<ULocale> iterable) {
        Iterator<ULocale> it2 = iterable.iterator();
        if (!it2.hasNext()) {
            return defaultResult();
        }
        ULocaleLsrIterator uLocaleLsrIterator = new ULocaleLsrIterator(it2);
        return makeResult((ULocale) null, uLocaleLsrIterator, getBestSuppIndex(uLocaleLsrIterator.next(), uLocaleLsrIterator));
    }

    public Result getBestLocaleResult(Locale locale) {
        return makeResult(locale, (LocaleLsrIterator) null, getBestSuppIndex(getMaximalLsrOrUnd(locale), null));
    }

    public Result getBestLocaleResult(Iterable<Locale> iterable) {
        Iterator<Locale> it2 = iterable.iterator();
        if (!it2.hasNext()) {
            return defaultResult();
        }
        LocaleLsrIterator localeLsrIterator = new LocaleLsrIterator(it2);
        return makeResult((Locale) null, localeLsrIterator, getBestSuppIndex(localeLsrIterator.next(), localeLsrIterator));
    }

    private int getBestSuppIndex(LSR lsr, LsrIterator lsrIterator) {
        int i = 0;
        LSR next = lsr;
        int iShiftDistance = LocaleDistance.shiftDistance(this.thresholdDistance);
        int index = -1;
        while (true) {
            Integer num = this.supportedLsrToIndex.get(next);
            if (num != null) {
                int iIntValue = num.intValue();
                if (lsrIterator != null) {
                    lsrIterator.rememberCurrent(i);
                }
                return iIntValue;
            }
            int bestIndexAndDistance = LocaleDistance.INSTANCE.getBestIndexAndDistance(next, this.supportedLSRs, this.supportedLSRsLength, iShiftDistance, this.favorSubtag, this.direction);
            if (bestIndexAndDistance >= 0) {
                iShiftDistance = LocaleDistance.getShiftedDistance(bestIndexAndDistance);
                if (lsrIterator != null) {
                    lsrIterator.rememberCurrent(i);
                }
                index = LocaleDistance.getIndex(bestIndexAndDistance);
            }
            iShiftDistance -= LocaleDistance.shiftDistance(this.demotionPerDesiredLocale);
            if (iShiftDistance <= 0 || lsrIterator == null || !lsrIterator.hasNext()) {
                if (index < 0) {
                    return -1;
                }
                return this.supportedIndexes[index];
            }
            next = lsrIterator.next();
            i++;
        }
    }

    public boolean isMatch(Locale locale, Locale locale2) {
        return LocaleDistance.INSTANCE.getBestIndexAndDistance(getMaximalLsrOrUnd(locale), new LSR[]{getMaximalLsrOrUnd(locale2)}, 1, LocaleDistance.shiftDistance(this.thresholdDistance), this.favorSubtag, this.direction) >= 0;
    }

    public boolean isMatch(ULocale uLocale, ULocale uLocale2) {
        return LocaleDistance.INSTANCE.getBestIndexAndDistance(getMaximalLsrOrUnd(uLocale), new LSR[]{getMaximalLsrOrUnd(uLocale2)}, 1, LocaleDistance.shiftDistance(this.thresholdDistance), this.favorSubtag, this.direction) >= 0;
    }

    @Deprecated
    public double match(ULocale uLocale, ULocale uLocale2, ULocale uLocale3, ULocale uLocale4) {
        return (100.0d - LocaleDistance.getDistanceDouble(LocaleDistance.INSTANCE.getBestIndexAndDistance(getMaximalLsrOrUnd(uLocale), new LSR[]{getMaximalLsrOrUnd(uLocale3)}, 1, LocaleDistance.shiftDistance(this.thresholdDistance), this.favorSubtag, this.direction))) / 100.0d;
    }

    public ULocale canonicalize(ULocale uLocale) {
        return LikelySubtags.INSTANCE.canonicalize(uLocale);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("{LocaleMatcher");
        if (this.supportedLSRsLength > 0) {
            sb.append(" supportedLSRs={");
            sb.append(this.supportedLSRs[0]);
            for (int i = 1; i < this.supportedLSRsLength; i++) {
                sb.append(", ");
                sb.append(this.supportedLSRs[i]);
            }
            sb.append(AbstractJsonLexerKt.END_OBJ);
        }
        sb.append(" default=");
        sb.append(this.defaultULocale);
        if (this.favorSubtag != null) {
            sb.append(" favor=");
            sb.append(this.favorSubtag);
        }
        if (this.direction != null) {
            sb.append(" direction=");
            sb.append(this.direction);
        }
        int i2 = this.thresholdDistance;
        if (i2 >= 0) {
            sb.append(String.format(" threshold=%d", Integer.valueOf(i2)));
        }
        sb.append(String.format(" demotion=%d", Integer.valueOf(this.demotionPerDesiredLocale)));
        sb.append(AbstractJsonLexerKt.END_OBJ);
        return sb.toString();
    }
}
