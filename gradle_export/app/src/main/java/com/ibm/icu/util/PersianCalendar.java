package com.ibm.icu.util;

import androidx.core.text.util.LocalePreferences;
import com.google.android.gms.common.util.GmsVersion;
import com.ibm.icu.lang.UCharacter;
import java.util.BitSet;
import java.util.Date;
import java.util.Locale;
import net.fortuna.ical4j.util.Dates;

/* JADX INFO: loaded from: classes5.dex */
@Deprecated
public class PersianCalendar extends Calendar {
    private static final int PERSIAN_EPOCH = 1948320;
    private static final long serialVersionUID = -6727306982975111643L;
    private static final int[][] MONTH_COUNT = {new int[]{31, 31, 0}, new int[]{31, 31, 31}, new int[]{31, 31, 62}, new int[]{31, 31, 93}, new int[]{31, 31, 124}, new int[]{31, 31, 155}, new int[]{30, 30, 186}, new int[]{30, 30, UCharacter.UnicodeBlock.MIAO_ID}, new int[]{30, 30, UCharacter.UnicodeBlock.PSALTER_PAHLAVI_ID}, new int[]{30, 30, UCharacter.UnicodeBlock.MASARAM_GONDI_ID}, new int[]{30, 30, 306}, new int[]{29, 30, UCharacter.UnicodeBlock.SYMBOLS_FOR_LEGACY_COMPUTING_SUPPLEMENT_ID}};
    private static NonLeapYears LEAP_CORRECTION = new NonLeapYears();
    private static final int[][] LIMITS = {new int[]{0, 0, 0, 0}, new int[]{-5000000, -5000000, GmsVersion.VERSION_LONGHORN, GmsVersion.VERSION_LONGHORN}, new int[]{0, 0, 11, 11}, new int[]{1, 1, 52, 53}, new int[0], new int[]{1, 1, 29, 31}, new int[]{1, 1, 365, Dates.MAX_DAYS_PER_YEAR}, new int[0], new int[]{-1, -1, 5, 5}, new int[0], new int[0], new int[0], new int[0], new int[0], new int[0], new int[0], new int[0], new int[]{-5000000, -5000000, GmsVersion.VERSION_LONGHORN, GmsVersion.VERSION_LONGHORN}, new int[0], new int[]{-5000000, -5000000, GmsVersion.VERSION_LONGHORN, GmsVersion.VERSION_LONGHORN}, new int[0], new int[0], new int[0], new int[]{0, 0, 11, 11}};

    private static final class NonLeapYears {
        private static final int[] NON_LEAP_YEARS = {1502, 1601, 1634, 1667, 1700, 1733, 1766, 1799, 1832, 1865, 1898, 1931, 1964, 1997, 2030, 2059, 2063, 2096, 2129, 2158, 2162, 2191, 2195, 2224, 2228, 2257, 2261, 2290, 2294, 2323, 2327, 2356, 2360, 2389, 2393, 2422, 2426, 2455, 2459, 2488, 2492, 2521, 2525, 2554, 2558, 2587, 2591, 2620, 2624, 2653, 2657, 2686, 2690, 2719, 2723, 2748, 2752, 2756, 2781, 2785, 2789, 2818, 2822, 2847, 2851, 2855, 2880, 2884, 2888, 2913, 2917, 2921, 2946, 2950, 2954, 2979, 2983, 2987};
        private int maxYear;
        private int minYear;
        private BitSet offsetYears;

        public NonLeapYears() {
            int[] iArr = NON_LEAP_YEARS;
            this.minYear = iArr[0];
            this.maxYear = iArr[iArr.length - 1];
            this.offsetYears = new BitSet((this.maxYear - this.minYear) + 1);
            for (int i : iArr) {
                this.offsetYears.set(i - this.minYear);
            }
        }

        public boolean contains(int i) {
            int i2 = this.minYear;
            return i2 <= i && i <= this.maxYear && this.offsetYears.get(i - i2);
        }
    }

    @Deprecated
    public PersianCalendar() {
        this(TimeZone.getDefault(), ULocale.getDefault(ULocale.Category.FORMAT));
    }

    @Deprecated
    public PersianCalendar(TimeZone timeZone) {
        this(timeZone, ULocale.getDefault(ULocale.Category.FORMAT));
    }

    @Deprecated
    public PersianCalendar(Locale locale) {
        this(TimeZone.forLocaleOrDefault(locale), locale);
    }

    @Deprecated
    public PersianCalendar(ULocale uLocale) {
        this(TimeZone.forULocaleOrDefault(uLocale), uLocale);
    }

    @Deprecated
    public PersianCalendar(TimeZone timeZone, Locale locale) {
        super(timeZone, locale);
        setTimeInMillis(System.currentTimeMillis());
    }

    @Deprecated
    public PersianCalendar(TimeZone timeZone, ULocale uLocale) {
        super(timeZone, uLocale);
        setTimeInMillis(System.currentTimeMillis());
    }

    @Deprecated
    public PersianCalendar(Date date) {
        super(TimeZone.getDefault(), ULocale.getDefault(ULocale.Category.FORMAT));
        setTime(date);
    }

    @Deprecated
    public PersianCalendar(int i, int i2, int i3) {
        super(TimeZone.getDefault(), ULocale.getDefault(ULocale.Category.FORMAT));
        set(1, i);
        set(2, i2);
        set(5, i3);
    }

    @Deprecated
    public PersianCalendar(int i, int i2, int i3, int i4, int i5, int i6) {
        super(TimeZone.getDefault(), ULocale.getDefault(ULocale.Category.FORMAT));
        set(1, i);
        set(2, i2);
        set(5, i3);
        set(11, i4);
        set(12, i5);
        set(13, i6);
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected int handleGetLimit(int i, int i2) {
        return LIMITS[i][i2];
    }

    private static final boolean isLeapYear(int i) {
        if (LEAP_CORRECTION.contains(i)) {
            return false;
        }
        if (LEAP_CORRECTION.contains(i - 1)) {
            return true;
        }
        int[] iArr = new int[1];
        floorDivide((i * 25) + 11, 33, iArr);
        return iArr[0] < 8;
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected int handleGetMonthLength(int i, int i2) {
        if (i2 < 0 || i2 > 11) {
            int[] iArr = new int[1];
            i += floorDivide(i2, 12, iArr);
            i2 = iArr[0];
        }
        return MONTH_COUNT[i2][isLeapYear(i) ? 1 : 0];
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected int handleGetYearLength(int i) {
        if (isLeapYear(i)) {
            return Dates.MAX_DAYS_PER_YEAR;
        }
        return 365;
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected int handleComputeMonthStart(int i, int i2, boolean z) {
        if (i2 < 0 || i2 > 11) {
            int[] iArr = new int[1];
            i += floorDivide(i2, 12, iArr);
            i2 = iArr[0];
        }
        long jFirstJulianOfYear = firstJulianOfYear(i) + 1948319;
        if (i2 != 0) {
            jFirstJulianOfYear += (long) MONTH_COUNT[i2][2];
        }
        return (int) jFirstJulianOfYear;
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected int handleGetExtendedYear() {
        if (newerField(19, 1) == 19) {
            return internalGet(19, 1);
        }
        return internalGet(1, 1);
    }

    private static long firstJulianOfYear(int i) {
        long j = i;
        long jFloorDivide = ((j - 1) * 365) + floorDivide((j * 8) + 21, 33L);
        return LEAP_CORRECTION.contains(i + (-1)) ? jFloorDivide - 1 : jFloorDivide;
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected void handleComputeFields(int i) {
        int i2;
        long j = i - PERSIAN_EPOCH;
        int iFloorDivide = (int) floorDivide((33 * j) + 3, 12053L);
        int i3 = iFloorDivide + 1;
        int iFirstJulianOfYear = (int) (j - firstJulianOfYear(i3));
        if (iFirstJulianOfYear == 365 && LEAP_CORRECTION.contains(i3)) {
            i3 = iFloorDivide + 2;
            iFirstJulianOfYear = 0;
        }
        if (iFirstJulianOfYear < 216) {
            i2 = iFirstJulianOfYear / 31;
        } else {
            i2 = (iFirstJulianOfYear - 6) / 30;
        }
        int i4 = iFirstJulianOfYear + 1;
        int i5 = i4 - MONTH_COUNT[i2][2];
        internalSet(0, 0);
        internalSet(1, i3);
        internalSet(19, i3);
        internalSet(2, i2);
        internalSet(23, i2);
        internalSet(5, i5);
        internalSet(6, i4);
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    public String getType() {
        return LocalePreferences.CalendarType.PERSIAN;
    }
}
