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
public class PsalmodySanawyReaders {
    private Activity activity;
    public boolean after5;
    String[] books;
    Dictionary<Integer, String> d;
    public String eidName;
    List<Bible> legendList;
    ArrayList<String> levels;
    HashMap<String, ArrayList<String>> levelsMap;
    private String realDayName;

    public PsalmodySanawyReaders(Activity activity, boolean z) {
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
    }

    /* JADX WARN: Code duplicated, block: B:137:0x02a0  */
    /* JADX WARN: Code duplicated, block: B:138:0x02a6  */
    /* JADX WARN: Code duplicated, block: B:140:0x02aa  */
    /* JADX WARN: Code duplicated, block: B:141:0x02b0  */
    /* JADX WARN: Code duplicated, block: B:143:0x02b4  */
    /* JADX WARN: Code duplicated, block: B:144:0x02b9  */
    /* JADX WARN: Code duplicated, block: B:146:0x02bd  */
    /* JADX WARN: Code duplicated, block: B:147:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:149:0x02c6  */
    /* JADX WARN: Code duplicated, block: B:150:0x02cb  */
    /* JADX WARN: Code duplicated, block: B:152:0x02cf  */
    /* JADX WARN: Code duplicated, block: B:153:0x02d4  */
    /* JADX WARN: Code duplicated, block: B:155:0x02d8  */
    /* JADX WARN: Code duplicated, block: B:156:0x02dd  */
    /* JADX WARN: Code duplicated, block: B:158:0x02e1  */
    /* JADX WARN: Code duplicated, block: B:159:0x02e7  */
    /* JADX WARN: Code duplicated, block: B:161:0x02eb  */
    /* JADX WARN: Code duplicated, block: B:162:0x02f0  */
    /* JADX WARN: Code duplicated, block: B:164:0x02f4  */
    /* JADX WARN: Code duplicated, block: B:165:0x02fe  */
    /* JADX WARN: Code duplicated, block: B:168:0x030a  */
    /* JADX WARN: Code duplicated, block: B:200:0x0389  */
    /* JADX WARN: Code duplicated, block: B:249:0x0436  */
    /* JADX WARN: Code duplicated, block: B:272:0x0474  */
    /* JADX WARN: Code duplicated, block: B:303:0x04cb  */
    /* JADX WARN: Code duplicated, block: B:304:0x04ce  */
    /* JADX WARN: Code duplicated, block: B:306:0x04ea A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:324:0x051a  */
    /* JADX WARN: Code duplicated, block: B:326:0x0526  */
    /* JADX WARN: Code duplicated, block: B:328:0x0529  */
    /* JADX WARN: Code duplicated, block: B:331:0x0532  */
    /* JADX WARN: Code duplicated, block: B:334:0x0536  */
    /* JADX WARN: Code duplicated, block: B:335:0x0538 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:337:0x053e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:338:0x0540  */
    /* JADX WARN: Code duplicated, block: B:341:0x0549  */
    /* JADX WARN: Code duplicated, block: B:343:0x054d  */
    /* JADX WARN: Code duplicated, block: B:346:0x0556  */
    /* JADX WARN: Code duplicated, block: B:348:0x055a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:351:0x0564  */
    /* JADX WARN: Code duplicated, block: B:353:0x0570  */
    /* JADX WARN: Code duplicated, block: B:355:0x0573  */
    /* JADX WARN: Code duplicated, block: B:357:0x0577  */
    /* JADX WARN: Code duplicated, block: B:358:0x057c  */
    /* JADX WARN: Code duplicated, block: B:360:0x0581  */
    /* JADX WARN: Code duplicated, block: B:361:0x0585  */
    /* JADX WARN: Code duplicated, block: B:364:0x0589  */
    /* JADX WARN: Code duplicated, block: B:366:0x058c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:368:0x0592 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:369:0x0594  */
    /* JADX WARN: Code duplicated, block: B:372:0x059d  */
    /* JADX WARN: Code duplicated, block: B:374:0x05a1  */
    /* JADX WARN: Code duplicated, block: B:377:0x05aa  */
    /* JADX WARN: Code duplicated, block: B:379:0x05ae A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:382:0x05b9  */
    /* JADX WARN: Code duplicated, block: B:384:0x05c5  */
    /* JADX WARN: Code duplicated, block: B:405:0x05fc  */
    /* JADX WARN: Code duplicated, block: B:407:0x0608  */
    /* JADX WARN: Code duplicated, block: B:426:0x063d  */
    /* JADX WARN: Code duplicated, block: B:428:0x0647  */
    /* JADX WARN: Code duplicated, block: B:447:0x067b  */
    /* JADX WARN: Code duplicated, block: B:449:0x0687  */
    /* JADX WARN: Code duplicated, block: B:473:0x06c0  */
    /* JADX WARN: Code duplicated, block: B:481:0x06d8  */
    /* JADX WARN: Code duplicated, block: B:489:0x06f0  */
    /* JADX WARN: Code duplicated, block: B:497:0x070a  */
    /* JADX WARN: Code duplicated, block: B:505:0x0722  */
    /* JADX WARN: Code duplicated, block: B:532:0x0777  */
    /* JADX WARN: Code duplicated, block: B:553:0x07bc  */
    /* JADX WARN: Code duplicated, block: B:555:0x07c0  */
    /* JADX WARN: Code duplicated, block: B:561:0x07d6 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:566:0x07e7 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:571:0x07fd  */
    /* JADX WARN: Code duplicated, block: B:577:0x0813 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:586:0x0837  */
    /* JADX WARN: Code duplicated, block: B:589:0x0840  */
    /* JADX WARN: Code duplicated, block: B:592:0x0848  */
    /* JADX WARN: Code duplicated, block: B:594:0x084e  */
    /* JADX WARN: Code duplicated, block: B:597:0x0857  */
    /* JADX WARN: Code duplicated, block: B:598:0x085c  */
    /* JADX WARN: Code duplicated, block: B:599:0x085e A[DONT_INVERT, PHI: r12
  0x085e: PHI (r12v43 int) = (r12v42 int), (r12v53 int) binds: [B:591:0x0846, B:598:0x085c] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:600:0x0860  */
    /* JADX WARN: Code duplicated, block: B:604:0x0870  */
    /* JADX WARN: Code duplicated, block: B:606:0x0875  */
    /* JADX WARN: Code duplicated, block: B:608:0x0878  */
    /* JADX WARN: Code duplicated, block: B:610:0x087d  */
    /* JADX WARN: Code duplicated, block: B:626:0x089d  */
    /* JADX WARN: Code duplicated, block: B:633:0x08ad  */
    /* JADX WARN: Code duplicated, block: B:656:0x08e3  */
    /* JADX WARN: Code duplicated, block: B:662:0x08f6  */
    /* JADX WARN: Code duplicated, block: B:664:0x08fa  */
    /* JADX WARN: Code duplicated, block: B:685:0x0925  */
    /* JADX WARN: Code duplicated, block: B:692:0x0935  */
    /* JADX WARN: Code duplicated, block: B:715:0x096b  */
    /* JADX WARN: Code duplicated, block: B:717:0x096f  */
    /* JADX WARN: Code duplicated, block: B:719:0x0975  */
    /* JADX WARN: Code duplicated, block: B:721:0x097e  */
    /* JADX WARN: Code duplicated, block: B:750:0x09c2  */
    /* JADX WARN: Code duplicated, block: B:756:0x09d5  */
    /* JADX WARN: Code duplicated, block: B:758:0x09d9  */
    /* JADX WARN: Code duplicated, block: B:760:0x09dc  */
    /* JADX WARN: Code duplicated, block: B:762:0x09ea  */
    /* JADX WARN: Code duplicated, block: B:767:0x09f5  */
    /* JADX WARN: Code duplicated, block: B:769:0x09f9 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:771:0x0a04  */
    /* JADX WARN: Code duplicated, block: B:773:0x0a08 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:775:0x0a13 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:776:0x0a15 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:778:0x0a20  */
    /* JADX WARN: Code duplicated, block: B:780:0x0a24 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:782:0x0a2f  */
    /* JADX WARN: Code duplicated, block: B:784:0x0a33 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:786:0x0a3e  */
    /* JADX WARN: Code duplicated, block: B:788:0x0a42 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:790:0x0a4d  */
    /* JADX WARN: Code duplicated, block: B:792:0x0a51 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:794:0x0a5c  */
    /* JADX WARN: Code duplicated, block: B:796:0x0a60 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:798:0x0a63  */
    /* JADX WARN: Code duplicated, block: B:800:0x0a67  */
    /* JADX WARN: Code duplicated, block: B:803:0x0a74  */
    /* JADX WARN: Code duplicated, block: B:805:0x0a79 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:807:0x0a85  */
    /* JADX WARN: Code duplicated, block: B:809:0x0a89 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:811:0x0a95  */
    /* JADX WARN: Code duplicated, block: B:813:0x0a99  */
    /* JADX WARN: Code duplicated, block: B:816:0x0a9f  */
    /* JADX WARN: Code duplicated, block: B:822:0x0aac A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:824:0x0ab9  */
    /* JADX WARN: Code duplicated, block: B:826:0x0abd A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:828:0x0ac1  */
    /* JADX WARN: Code duplicated, block: B:834:0x0acc A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:836:0x0ad8  */
    /* JADX WARN: Code duplicated, block: B:838:0x0add A[ADDED_TO_REGION] */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:828:0x0ac1
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public java.lang.String calculateEvents(int r18, int r19, int r20, int r21, int r22, int r23, java.lang.String r24) {
        /*
            Method dump skipped, instruction units count: 2855
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.app.orsozoxi.PsalmodySanawyReaders.calculateEvents(int, int, int, int, int, int, java.lang.String):java.lang.String");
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
