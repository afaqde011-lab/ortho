package com.ibm.icu.util;

import java.util.Date;
import java.util.Locale;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public final class CopticCalendar extends CECalendar {
    public static final int AMSHIR = 5;
    public static final int BABA = 1;
    public static final int BARAMHAT = 6;
    public static final int BARAMOUDA = 7;
    public static final int BASHANS = 8;
    private static final int BCE = 0;
    private static final int CE = 1;
    public static final int EPEP = 10;
    public static final int HATOR = 2;
    private static final int JD_EPOCH_OFFSET = 1824665;
    public static final int KIAHK = 3;
    public static final int MESRA = 11;
    public static final int NASIE = 12;
    public static final int PAONA = 9;
    public static final int TOBA = 4;
    public static final int TOUT = 0;
    private static final long serialVersionUID = 5903818751846742911L;

    public CopticCalendar() {
    }

    public CopticCalendar(int i, int i2, int i3) {
        super(i, i2, i3);
    }

    public CopticCalendar(int i, int i2, int i3, int i4, int i5, int i6) {
        super(i, i2, i3, i4, i5, i6);
    }

    public CopticCalendar(TimeZone timeZone) {
        super(timeZone);
    }

    public CopticCalendar(TimeZone timeZone, ULocale uLocale) {
        super(timeZone, uLocale);
    }

    public CopticCalendar(TimeZone timeZone, Locale locale) {
        super(timeZone, locale);
    }

    public CopticCalendar(ULocale uLocale) {
        super(uLocale);
    }

    public CopticCalendar(Date date) {
        super(date);
    }

    public CopticCalendar(Locale locale) {
        super(locale);
    }

    public static int copticToJD(long j, int i, int i2) {
        return ceToJD(j, i, i2, JD_EPOCH_OFFSET);
    }

    @Override // com.ibm.icu.util.CECalendar
    @Deprecated
    protected int getJDEpochOffset() {
        return JD_EPOCH_OFFSET;
    }

    @Override // com.ibm.icu.util.CECalendar, com.ibm.icu.util.Calendar
    public /* bridge */ /* synthetic */ String getTemporalMonthCode() {
        return super.getTemporalMonthCode();
    }

    @Override // com.ibm.icu.util.Calendar
    public String getType() {
        return "coptic";
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected void handleComputeFields(int i) {
        int i2;
        int i3;
        int[] iArr = new int[3];
        jdToCE(i, getJDEpochOffset(), iArr);
        int i4 = iArr[0];
        if (i4 <= 0) {
            i2 = 1 - i4;
            i3 = 0;
        } else {
            i2 = i4;
            i3 = 1;
        }
        internalSet(19, i4);
        internalSet(0, i3);
        internalSet(1, i2);
        internalSet(2, iArr[1]);
        internalSet(23, iArr[1]);
        internalSet(5, iArr[2]);
        internalSet(6, (iArr[1] * 30) + iArr[2]);
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected int handleGetExtendedYear() {
        if (newerField(19, 1) == 19) {
            return internalGet(19, 1);
        }
        return internalGet(0, 1) == 0 ? 1 - internalGet(1, 1) : internalGet(1, 1);
    }

    @Override // com.ibm.icu.util.Calendar
    @Deprecated
    protected boolean isEra0CountingBackward() {
        return true;
    }

    @Override // com.ibm.icu.util.CECalendar, com.ibm.icu.util.Calendar
    public /* bridge */ /* synthetic */ void setTemporalMonthCode(String str) {
        super.setTemporalMonthCode(str);
    }
}
