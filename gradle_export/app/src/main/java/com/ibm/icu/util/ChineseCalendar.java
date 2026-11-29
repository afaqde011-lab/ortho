package com.ibm.icu.util;

import androidx.core.text.util.LocalePreferences;
import com.google.android.gms.common.util.GmsVersion;
import com.ibm.icu.impl.CalendarAstronomer;
import com.ibm.icu.impl.CalendarCache;
import com.ibm.icu.text.DateFormat;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.util.Date;
import java.util.Locale;

/* JADX INFO: loaded from: classes5.dex */
public class ChineseCalendar extends Calendar {
    private static final int CHINESE_EPOCH_YEAR = -2636;
    private static final int SYNODIC_GAP = 25;
    private static final long serialVersionUID = 7312110751940929420L;
    private int epochYear;
    private transient boolean hasLeapMonthBetweenWinterSolstices;
    private transient CalendarCache newYearCache;
    private transient CalendarCache winterSolsticeCache;
    private TimeZone zoneAstro;
    private static final int[][] LIMITS = {new int[]{1, 1, 83333, 83333}, new int[]{1, 1, 60, 60}, new int[]{0, 0, 11, 11}, new int[]{1, 1, 50, 55}, new int[0], new int[]{1, 1, 29, 30}, new int[]{1, 1, 353, 385}, new int[0], new int[]{-1, -1, 5, 5}, new int[0], new int[0], new int[0], new int[0], new int[0], new int[0], new int[0], new int[0], new int[]{-5000000, -5000000, GmsVersion.VERSION_LONGHORN, GmsVersion.VERSION_LONGHORN}, new int[0], new int[]{-5000000, -5000000, GmsVersion.VERSION_LONGHORN, GmsVersion.VERSION_LONGHORN}, new int[0], new int[0], new int[]{0, 0, 1, 1}, new int[]{0, 0, 11, 12}};
    static final int[][][] CHINESE_DATE_PRECEDENCE = {new int[][]{new int[]{5}, new int[]{3, 7}, new int[]{4, 7}, new int[]{8, 7}, new int[]{3, 18}, new int[]{4, 18}, new int[]{8, 18}, new int[]{6}, new int[]{37, 22}}, new int[][]{new int[]{3}, new int[]{4}, new int[]{8}, new int[]{40, 7}, new int[]{40, 18}}};
    private static final TimeZone CHINA_ZONE = new SimpleTimeZone(28800000, "CHINA_ZONE").freeze();
    private static String[] gTemporalLeapMonthCodes = {"M01L", "M02L", "M03L", "M04L", "M05L", "M06L", "M07L", "M08L", "M09L", "M10L", "M11L", "M12L"};

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    public boolean haveDefaultCentury() {
        return false;
    }

    public ChineseCalendar() {
        this(TimeZone.getDefault(), ULocale.getDefault(ULocale.Category.FORMAT), CHINESE_EPOCH_YEAR, CHINA_ZONE);
    }

    public ChineseCalendar(Date date) {
        this(TimeZone.getDefault(), ULocale.getDefault(ULocale.Category.FORMAT), CHINESE_EPOCH_YEAR, CHINA_ZONE);
        setTime(date);
    }

    public ChineseCalendar(int i, int i2, int i3, int i4) {
        this(i, i2, i3, i4, 0, 0, 0);
    }

    public ChineseCalendar(int i, int i2, int i3, int i4, int i5, int i6, int i7) {
        this(TimeZone.getDefault(), ULocale.getDefault(ULocale.Category.FORMAT), CHINESE_EPOCH_YEAR, CHINA_ZONE);
        set(14, 0);
        set(1, i);
        set(2, i2);
        set(22, i3);
        set(5, i4);
        set(11, i5);
        set(12, i6);
        set(13, i7);
    }

    public ChineseCalendar(int i, int i2, int i3, int i4, int i5) {
        this(i, i2, i3, i4, i5, 0, 0, 0);
    }

    public ChineseCalendar(int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        this(TimeZone.getDefault(), ULocale.getDefault(ULocale.Category.FORMAT), CHINESE_EPOCH_YEAR, CHINA_ZONE);
        set(14, 0);
        set(0, i);
        set(1, i2);
        set(2, i3);
        set(22, i4);
        set(5, i5);
        set(11, i6);
        set(12, i7);
        set(13, i8);
    }

    public ChineseCalendar(Locale locale) {
        this(TimeZone.forLocaleOrDefault(locale), ULocale.forLocale(locale), CHINESE_EPOCH_YEAR, CHINA_ZONE);
    }

    public ChineseCalendar(TimeZone timeZone) {
        this(timeZone, ULocale.getDefault(ULocale.Category.FORMAT), CHINESE_EPOCH_YEAR, CHINA_ZONE);
    }

    public ChineseCalendar(TimeZone timeZone, Locale locale) {
        this(timeZone, ULocale.forLocale(locale), CHINESE_EPOCH_YEAR, CHINA_ZONE);
    }

    public ChineseCalendar(ULocale uLocale) {
        this(TimeZone.forULocaleOrDefault(uLocale), uLocale, CHINESE_EPOCH_YEAR, CHINA_ZONE);
    }

    public ChineseCalendar(TimeZone timeZone, ULocale uLocale) {
        this(timeZone, uLocale, CHINESE_EPOCH_YEAR, CHINA_ZONE);
    }

    @Deprecated
    protected ChineseCalendar(TimeZone timeZone, ULocale uLocale, int i, TimeZone timeZone2) {
        super(timeZone, uLocale);
        this.winterSolsticeCache = new CalendarCache();
        this.newYearCache = new CalendarCache();
        this.epochYear = i;
        this.zoneAstro = timeZone2;
        setTimeInMillis(System.currentTimeMillis());
    }

    @Override // com.ibm.icu.util.Calendar
    protected int handleGetLimit(int i, int i2) {
        return LIMITS[i][i2];
    }

    @Override // com.ibm.icu.util.Calendar
    protected int handleGetExtendedYear() {
        if (newestStamp(0, 1, 0) <= getStamp(19)) {
            return internalGet(19, 1);
        }
        return (((internalGet(0, 1) - 1) * 60) + internalGet(1, 1)) - (this.epochYear + 2636);
    }

    @Override // com.ibm.icu.util.Calendar
    protected int handleGetMonthLength(int i, int i2) {
        return handleGetMonthLengthWithLeap(i, i2, internalGet(22));
    }

    private int handleGetMonthLengthWithLeap(int i, int i2, int i3) {
        int iHandleComputeMonthStartWithLeap = handleComputeMonthStartWithLeap(i, i2, i3);
        return newMoonNear(iHandleComputeMonthStartWithLeap - 2440562, true) - (iHandleComputeMonthStartWithLeap - 2440587);
    }

    @Override // com.ibm.icu.util.Calendar
    protected DateFormat handleGetDateFormat(String str, String str2, ULocale uLocale) {
        return super.handleGetDateFormat(str, str2, uLocale);
    }

    @Override // com.ibm.icu.util.Calendar
    protected int[][][] getFieldResolutionTable() {
        return CHINESE_DATE_PRECEDENCE;
    }

    private void offsetMonth(int i, int i2, int i3) {
        int iNewMoonNear = newMoonNear(i + ((int) ((((double) i3) - 0.5d) * 29.530588853d)), true) + 2440587 + i2;
        if (i2 > 29) {
            set(20, iNewMoonNear - 1);
            complete();
            if (getActualMaximum(5) >= i2) {
                set(20, iNewMoonNear);
                return;
            }
            return;
        }
        set(20, iNewMoonNear);
    }

    @Override // com.ibm.icu.util.Calendar
    public void add(int i, int i2) {
        if (i != 2 && i != 23) {
            super.add(i, i2);
        } else if (i2 != 0) {
            int i3 = get(5);
            offsetMonth(((get(20) - 2440588) - i3) + 1, i3, i2);
        }
    }

    @Override // com.ibm.icu.util.Calendar
    public void roll(int i, int i2) {
        if (i != 2 && i != 23) {
            super.roll(i, i2);
            return;
        }
        if (i2 != 0) {
            int i3 = get(5);
            int i4 = ((get(20) - 2440588) - i3) + 1;
            int i5 = get(2);
            if (this.hasLeapMonthBetweenWinterSolstices && (get(22) == 1 || isLeapMonthBetween(newMoonNear(i4 - ((int) ((((double) i5) - 0.5d) * 29.530588853d)), true), i4))) {
                i5++;
            }
            int i6 = this.hasLeapMonthBetweenWinterSolstices ? 13 : 12;
            int i7 = (i2 + i5) % i6;
            if (i7 < 0) {
                i7 += i6;
            }
            if (i7 != i5) {
                offsetMonth(i4, i3, i7 - i5);
            }
        }
    }

    private final long daysToMillis(int i) {
        long j = ((long) i) * 86400000;
        return j - ((long) this.zoneAstro.getOffset(j));
    }

    private final int millisToDays(long j) {
        return (int) floorDivide(j + ((long) this.zoneAstro.getOffset(j)), 86400000L);
    }

    private int winterSolstice(int i) {
        long j = i;
        long jMillisToDays = this.winterSolsticeCache.get(j);
        if (jMillisToDays == CalendarCache.EMPTY) {
            jMillisToDays = millisToDays(new CalendarAstronomer(daysToMillis(computeGregorianMonthStart(i, 11) - 2440587)).getSunTime(CalendarAstronomer.WINTER_SOLSTICE, true));
            this.winterSolsticeCache.put(j, jMillisToDays);
        }
        return (int) jMillisToDays;
    }

    private int newMoonNear(int i, boolean z) {
        return millisToDays(new CalendarAstronomer(daysToMillis(i)).getMoonTime(CalendarAstronomer.NEW_MOON, z));
    }

    private int synodicMonthsBetween(int i, int i2) {
        return (int) Math.round(((double) (i2 - i)) / 29.530588853d);
    }

    private int majorSolarTerm(int i) {
        int iFloor = (((int) Math.floor((new CalendarAstronomer(daysToMillis(i)).getSunLongitude() * 6.0d) / 3.141592653589793d)) + 2) % 12;
        return iFloor < 1 ? iFloor + 12 : iFloor;
    }

    private boolean hasNoMajorSolarTerm(int i) {
        return majorSolarTerm(i) == majorSolarTerm(newMoonNear(i + 25, true));
    }

    private boolean isLeapMonthBetween(int i, int i2) {
        if (synodicMonthsBetween(i, i2) < 50) {
            return i2 >= i && (isLeapMonthBetween(i, newMoonNear(i2 + (-25), false)) || hasNoMajorSolarTerm(i2));
        }
        throw new IllegalArgumentException("isLeapMonthBetween(" + i + ", " + i2 + "): Invalid parameters");
    }

    @Override // com.ibm.icu.util.Calendar
    protected void handleComputeFields(int i) {
        computeChineseFields(i - 2440588, getGregorianYear(), getGregorianMonth(), true);
    }

    private void computeChineseFields(int i, int i2, int i3, boolean z) {
        int iWinterSolstice;
        int iWinterSolstice2 = winterSolstice(i2);
        if (i < iWinterSolstice2) {
            iWinterSolstice = iWinterSolstice2;
            iWinterSolstice2 = winterSolstice(i2 - 1);
        } else {
            iWinterSolstice = winterSolstice(i2 + 1);
        }
        int iNewMoonNear = newMoonNear(iWinterSolstice2 + 1, true);
        int iNewMoonNear2 = newMoonNear(iWinterSolstice + 1, false);
        int iNewMoonNear3 = newMoonNear(i + 1, false);
        this.hasLeapMonthBetweenWinterSolstices = synodicMonthsBetween(iNewMoonNear, iNewMoonNear2) == 12;
        int iSynodicMonthsBetween = synodicMonthsBetween(iNewMoonNear, iNewMoonNear3);
        int iNewYear = newYear(i2);
        if (i < iNewYear) {
            iNewYear = newYear(i2 - 1);
        }
        if (this.hasLeapMonthBetweenWinterSolstices && isLeapMonthBetween(iNewMoonNear, iNewMoonNear3)) {
            iSynodicMonthsBetween--;
        }
        if (iSynodicMonthsBetween < 1) {
            iSynodicMonthsBetween += 12;
        }
        int iSynodicMonthsBetween2 = synodicMonthsBetween(iNewYear, iNewMoonNear3);
        if (iSynodicMonthsBetween2 < 0) {
            iSynodicMonthsBetween2 += 12;
        }
        int i4 = (this.hasLeapMonthBetweenWinterSolstices && hasNoMajorSolarTerm(iNewMoonNear3) && !isLeapMonthBetween(iNewMoonNear, newMoonNear(iNewMoonNear3 + (-25), false))) ? 1 : 0;
        internalSet(2, iSynodicMonthsBetween - 1);
        internalSet(23, iSynodicMonthsBetween2);
        internalSet(22, i4);
        if (z) {
            int i5 = i2 - this.epochYear;
            int i6 = i2 + 2636;
            if (iSynodicMonthsBetween < 11 || i3 >= 6) {
                i5++;
                i6 = i2 + 2637;
            }
            internalSet(19, i5);
            int[] iArr = new int[1];
            internalSet(0, floorDivide(i6 - 1, 60, iArr) + 1);
            internalSet(1, iArr[0] + 1);
            internalSet(5, (i - iNewMoonNear3) + 1);
            int iNewYear2 = newYear(i2);
            if (i < iNewYear2) {
                iNewYear2 = newYear(i2 - 1);
            }
            internalSet(6, (i - iNewYear2) + 1);
        }
    }

    private int newYear(int i) {
        long j = i;
        long jNewMoonNear = this.newYearCache.get(j);
        if (jNewMoonNear == CalendarCache.EMPTY) {
            int iWinterSolstice = winterSolstice(i - 1);
            int iWinterSolstice2 = winterSolstice(i);
            int iNewMoonNear = newMoonNear(iWinterSolstice + 1, true);
            int iNewMoonNear2 = newMoonNear(iNewMoonNear + 25, true);
            jNewMoonNear = (synodicMonthsBetween(iNewMoonNear, newMoonNear(iWinterSolstice2 + 1, false)) == 12 && (hasNoMajorSolarTerm(iNewMoonNear) || hasNoMajorSolarTerm(iNewMoonNear2))) ? newMoonNear(iNewMoonNear2 + 25, true) : iNewMoonNear2;
            this.newYearCache.put(j, jNewMoonNear);
        }
        return (int) jNewMoonNear;
    }

    @Override // com.ibm.icu.util.Calendar
    protected int handleComputeMonthStart(int i, int i2, boolean z) {
        return handleComputeMonthStartWithLeap(i, i2, z ? internalGet(22) : 0);
    }

    private int handleComputeMonthStartWithLeap(int i, int i2, int i3) {
        if (i2 < 0 || i2 > 11) {
            int[] iArr = new int[1];
            i += floorDivide(i2, 12, iArr);
            i2 = iArr[0];
        }
        int iNewMoonNear = newMoonNear(newYear((i + this.epochYear) - 1) + (i2 * 29), true);
        int iNewMoonNear2 = iNewMoonNear + 2440588;
        int iInternalGet = internalGet(2);
        int iInternalGet2 = internalGet(23);
        int iInternalGet3 = internalGet(22);
        computeGregorianFields(iNewMoonNear2);
        computeChineseFields(iNewMoonNear, getGregorianYear(), getGregorianMonth(), false);
        if (i2 != internalGet(2) || i3 != internalGet(22)) {
            iNewMoonNear2 = newMoonNear(iNewMoonNear + 25, true) + 2440588;
        }
        internalSet(2, iInternalGet);
        internalSet(23, iInternalGet2);
        internalSet(22, iInternalGet3);
        return iNewMoonNear2 - 1;
    }

    @Override // com.ibm.icu.util.Calendar
    public String getType() {
        return LocalePreferences.CalendarType.CHINESE;
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        this.epochYear = CHINESE_EPOCH_YEAR;
        this.zoneAstro = CHINA_ZONE;
        objectInputStream.defaultReadObject();
        this.winterSolsticeCache = new CalendarCache();
        this.newYearCache = new CalendarCache();
    }

    @Override // com.ibm.icu.util.Calendar
    public boolean inTemporalLeapYear() {
        return getActualMaximum(6) > 360;
    }

    @Override // com.ibm.icu.util.Calendar
    public String getTemporalMonthCode() {
        if (get(22) != 0) {
            return gTemporalLeapMonthCodes[get(2)];
        }
        return super.getTemporalMonthCode();
    }

    @Override // com.ibm.icu.util.Calendar
    public void setTemporalMonthCode(String str) {
        int i = 0;
        if (str.length() != 4 || str.charAt(0) != 'M' || str.charAt(3) != 'L') {
            set(22, 0);
            super.setTemporalMonthCode(str);
            return;
        }
        while (true) {
            String[] strArr = gTemporalLeapMonthCodes;
            if (i < strArr.length) {
                if (str.equals(strArr[i])) {
                    set(2, i);
                    set(22, 1);
                    return;
                }
                i++;
            } else {
                throw new IllegalArgumentException("Incorrect temporal Month code: " + str);
            }
        }
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected int internalGetMonth() {
        if (resolveFields(MONTH_PRECEDENCE) == 2) {
            return internalGet(2);
        }
        Calendar calendar = (Calendar) clone();
        calendar.set(2, 0);
        calendar.set(22, 0);
        calendar.set(5, 1);
        calendar.roll(2, internalGet(23));
        internalSet(22, calendar.get(22));
        int i = calendar.get(2);
        internalSet(2, i);
        return i;
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected int internalGetMonth(int i) {
        if (resolveFields(MONTH_PRECEDENCE) == 2) {
            return internalGet(2, i);
        }
        return internalGetMonth();
    }

    @Override // com.ibm.icu.util.Calendar
    public int getActualMaximum(int i) {
        if (i == 5) {
            Calendar calendar = (Calendar) clone();
            calendar.setLenient(true);
            calendar.prepareGetActual(i, false);
            return handleGetMonthLengthWithLeap(calendar.get(19), calendar.get(2), calendar.get(22));
        }
        return super.getActualMaximum(i);
    }
}
