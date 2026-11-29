package com.app.orsozoxi;

import android.app.Activity;
import androidx.core.text.util.LocalePreferences;
import com.app.orsozoxi.Beans.Bible;
import com.ibm.icu.util.CopticCalendar;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Dictionary;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class BakeAshyarReaders {
    private Activity activity;
    public boolean after5;
    String[] books;
    Dictionary<Integer, String> d;
    public String eidName;
    List<Bible> legendList;
    ArrayList<String> levels;
    HashMap<String, ArrayList<String>> levelsMap;
    private String realDayName;

    public BakeAshyarReaders(Activity activity, boolean z) {
        this.eidName = "";
        this.after5 = false;
        this.realDayName = "";
        this.legendList = new ArrayList();
        this.activity = activity;
        this.levelsMap = new HashMap<>();
        this.levels = new ArrayList<>();
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, calendar.get(11));
        CopticCalendar copticCalendar = new CopticCalendar();
        calculateEvents(copticCalendar.get(5), copticCalendar.get(2), copticCalendar.get(1), calendar.get(5), calendar.get(2), calendar.get(1), dayOfWeek(calendar.get(7)));
        this.realDayName = dayOfWeek(calendar.get(7));
        if (!z || calendar.get(11) < 17) {
            return;
        }
        this.after5 = true;
        this.eidName = "";
        this.legendList = new ArrayList();
        this.levelsMap = new HashMap<>();
        this.levels = new ArrayList<>();
        Calendar calendar2 = Calendar.getInstance();
        calendar2.set(11, calendar.get(11));
        CopticCalendar copticCalendar2 = new CopticCalendar();
        calendar2.set(6, calendar2.get(6) + 1);
        copticCalendar2.set(6, copticCalendar2.get(6) + 1);
        calculateEvents(copticCalendar2.get(5), copticCalendar2.get(2), copticCalendar2.get(1), calendar2.get(5), calendar2.get(2), calendar2.get(1), dayOfWeek(calendar2.get(7)));
    }

    private String dayOfWeek(int i) {
        if (i == 1) {
            return "Sun";
        }
        if (i == 2) {
            return "Mon";
        }
        if (i == 3) {
            return "Tue";
        }
        if (i == 4) {
            return "Wed";
        }
        if (i == 5) {
            return "Thu";
        }
        return i == 6 ? "Fri" : "Sat";
    }

    private String eitAppendDayName(String str, String str2) {
        if (str2.equals("Sat")) {
            return str + LocalePreferences.FirstDayOfWeek.SATURDAY;
        }
        if (str2.equals("Sun")) {
            return str + LocalePreferences.FirstDayOfWeek.SUNDAY;
        }
        if (str2.equals("Mon")) {
            return str + LocalePreferences.FirstDayOfWeek.MONDAY;
        }
        if (str2.equals("Tue")) {
            return str + LocalePreferences.FirstDayOfWeek.TUESDAY;
        }
        if (str2.equals("Wed")) {
            return str + LocalePreferences.FirstDayOfWeek.WEDNESDAY;
        }
        if (str2.equals("Thu")) {
            return str + LocalePreferences.FirstDayOfWeek.THURSDAY;
        }
        if (!str2.equals("Fri")) {
            return str;
        }
        return str + LocalePreferences.FirstDayOfWeek.FRIDAY;
    }

    private int isCalendarsEqual(Calendar calendar, Calendar calendar2) {
        int iIntValue = Integer.valueOf(((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 86400000) + "").intValue();
        if (iIntValue == 0) {
            return 0;
        }
        return iIntValue > 0 ? 1 : -1;
    }

    private void loadingA7ad(int i, int i2) {
    }

    private void loadingAyam(int i, int i2) {
    }

    private void namekiahEidName(int i, String str) {
        if (str.equals("Sat")) {
            this.eidName = "kiak_" + i + "_sat";
            return;
        }
        if (str.equals("Sun")) {
            this.eidName = "kiak_" + i + "_sun";
            return;
        }
        if (str.equals("Mon")) {
            this.eidName = "kiak_" + i + "_mon";
            return;
        }
        if (str.equals("Tue")) {
            this.eidName = "kiak_" + i + "_tue";
            return;
        }
        if (str.equals("Wed")) {
            this.eidName = "kiak_" + i + "_wed";
            return;
        }
        if (str.equals("Thu")) {
            this.eidName = "kiak_" + i + "_thus";
            return;
        }
        if (str.equals("Fri")) {
            this.eidName = "kiak_" + i + "_fri";
        }
    }

    /* JADX WARN: Code duplicated, block: B:537:0x06ef  */
    /* JADX WARN: Code duplicated, block: B:545:0x0707  */
    /* JADX WARN: Code duplicated, block: B:553:0x071f  */
    /* JADX WARN: Code duplicated, block: B:561:0x0737  */
    /* JADX WARN: Code duplicated, block: B:569:0x074f  */
    /* JADX WARN: Code duplicated, block: B:596:0x07a2  */
    /* JADX WARN: Code duplicated, block: B:621:0x07fa  */
    /* JADX WARN: Code duplicated, block: B:623:0x07fe  */
    /* JADX WARN: Code duplicated, block: B:629:0x0814 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:634:0x0825 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:639:0x083b  */
    /* JADX WARN: Code duplicated, block: B:645:0x0853 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:650:0x0864  */
    /* JADX WARN: Code duplicated, block: B:656:0x0875  */
    /* JADX WARN: Code duplicated, block: B:666:0x089b  */
    /* JADX WARN: Code duplicated, block: B:669:0x08a4  */
    /* JADX WARN: Code duplicated, block: B:676:0x08b2  */
    /* JADX WARN: Code duplicated, block: B:678:0x08b8  */
    /* JADX WARN: Code duplicated, block: B:681:0x08c1  */
    /* JADX WARN: Code duplicated, block: B:682:0x08c6  */
    /* JADX WARN: Code duplicated, block: B:683:0x08c8 A[DONT_INVERT, PHI: r3
  0x08c8: PHI (r3v100 int) = (r3v99 int), (r3v105 int) binds: [B:675:0x08b0, B:682:0x08c6] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:684:0x08ca  */
    /* JADX WARN: Code duplicated, block: B:688:0x08da  */
    /* JADX WARN: Code duplicated, block: B:709:0x0907  */
    /* JADX WARN: Code duplicated, block: B:716:0x0917  */
    /* JADX WARN: Code duplicated, block: B:739:0x094d  */
    /* JADX WARN: Code duplicated, block: B:745:0x0960  */
    /* JADX WARN: Code duplicated, block: B:747:0x0964  */
    /* JADX WARN: Code duplicated, block: B:749:0x0967  */
    /* JADX WARN: Code duplicated, block: B:751:0x096a  */
    /* JADX WARN: Code duplicated, block: B:753:0x096f  */
    /* JADX WARN: Code duplicated, block: B:770:0x0990  */
    /* JADX WARN: Code duplicated, block: B:777:0x09a0  */
    /* JADX WARN: Code duplicated, block: B:800:0x09d6  */
    /* JADX WARN: Code duplicated, block: B:802:0x09da  */
    /* JADX WARN: Code duplicated, block: B:804:0x09e0  */
    /* JADX WARN: Code duplicated, block: B:806:0x09e9  */
    /* JADX WARN: Code duplicated, block: B:835:0x0a2d  */
    /* JADX WARN: Code duplicated, block: B:841:0x0a40  */
    /* JADX WARN: Code duplicated, block: B:852:0x0a65  */
    /* JADX WARN: Code duplicated, block: B:854:0x0a69 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:856:0x0a74  */
    /* JADX WARN: Code duplicated, block: B:858:0x0a78 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:860:0x0a83 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:861:0x0a85 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:863:0x0a90  */
    /* JADX WARN: Code duplicated, block: B:865:0x0a94 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:867:0x0a9f  */
    /* JADX WARN: Code duplicated, block: B:869:0x0aa3 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:871:0x0aae  */
    /* JADX WARN: Code duplicated, block: B:873:0x0ab2 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:875:0x0abd  */
    /* JADX WARN: Code duplicated, block: B:877:0x0ac1 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:879:0x0acc  */
    /* JADX WARN: Code duplicated, block: B:881:0x0ad0 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:883:0x0ad3  */
    /* JADX WARN: Code duplicated, block: B:885:0x0ad7  */
    /* JADX WARN: Code duplicated, block: B:888:0x0ae4  */
    /* JADX WARN: Code duplicated, block: B:890:0x0ae9 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:892:0x0af5  */
    /* JADX WARN: Code duplicated, block: B:894:0x0af9 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:896:0x0b05  */
    /* JADX WARN: Code duplicated, block: B:898:0x0b09  */
    /* JADX WARN: Code duplicated, block: B:901:0x0b0e  */
    /* JADX WARN: Code duplicated, block: B:907:0x0b1a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:909:0x0b27  */
    /* JADX WARN: Code duplicated, block: B:911:0x0b2b A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:913:0x0b2e  */
    /* JADX WARN: Code duplicated, block: B:919:0x0b38 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:921:0x0b44  */
    /* JADX WARN: Code duplicated, block: B:923:0x0b49 A[ADDED_TO_REGION] */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:919:0x0b38
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public java.lang.String calculateEvents(int r19, int r20, int r21, int r22, int r23, int r24, java.lang.String r25) {
        /*
            Method dump skipped, instruction units count: 2968
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.app.orsozoxi.BakeAshyarReaders.calculateEvents(int, int, int, int, int, int, java.lang.String):java.lang.String");
    }

    public Calendar getOrthodoxEaster(int i) {
        Calendar calendar = Calendar.getInstance();
        int i2 = (((i % 19) * 19) + 15) % 30;
        int i3 = ((((((i % 4) * 2) + ((i % 7) * 4)) + (i2 * 6)) + 6) % 7) + i2;
        int i4 = i3 + 13;
        if (i4 > 39) {
            calendar.set(i, 4, i3 - 26);
            return calendar;
        }
        if (i4 > 9) {
            calendar.set(i, 3, i3 + 4);
            return calendar;
        }
        calendar.set(i, 2, i3 + 35);
        return calendar;
    }
}
