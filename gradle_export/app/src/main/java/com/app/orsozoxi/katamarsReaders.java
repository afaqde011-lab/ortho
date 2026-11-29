package com.app.orsozoxi;

import android.app.Activity;
import android.content.res.AssetManager;
import android.util.Log;
import com.app.orsozoxi.Beans.Bible;
import com.app.orsozoxi.KholgayBeans.KatamarasDay;
import com.app.orsozoxi.KholgayBeans.KatamarasNewItem;
import com.facebook.appevents.AppEventsConstants;
import com.ibm.icu.text.DateFormat;
import com.ibm.icu.util.CopticCalendar;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintStream;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Dictionary;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import net.lingala.zip4j.util.InternalZipConstants;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.poifs.filesystem.POIFSFileSystem;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes3.dex */
public class katamarsReaders {
    String ab;
    public ArrayList<String> abraksisData;
    private Activity activity;
    public boolean after5;
    public ArrayList<String> ashyaData;
    String b;
    String ba;
    public ArrayList<String> bakrData;
    String bb;
    String bo;
    public ArrayList<String> bolesData;
    String[] books;
    public int copticDay;
    public int copticMonth;
    Dictionary<Integer, String> d;
    public String eidName;
    public ArrayList<String> engelAshya;
    public ArrayList<String> engelBaker;
    public ArrayList<String> engelKodasData;
    public ArrayList<String> engelKodaswithoutMzmor;
    String ka;
    public ArrayList<String> kaselikonData;
    public KatamarasDay katamarasDay;
    List<Bible> legendList;
    ArrayList<String> levels;
    HashMap<String, ArrayList<String>> levelsMap;
    String m;
    String ma;
    String mb;
    String mm;
    public ArrayList<String> mzmorAshya;
    public ArrayList<String> mzmorBaker;
    public ArrayList<String> mzmorKodas;
    public ArrayList<String> mzmorNightData;
    String n;
    public ArrayList<String> nabwoatData;
    private String realDayName;
    public ArrayList<String> sanksarData;
    public String splashEid;
    public boolean isNewKatamarasFromExcel = true;
    public boolean isReadSoomKeber = false;
    private int idAndFontColumn = 0;
    private int mainTitleColumn = 1;
    private int subTitleColumn = 2;
    private int arabicColumn = 3;
    String bookPath = "";
    int bookPathChapters = 0;

    public katamarsReaders(Activity activity, boolean z) throws Throwable {
        this.ma = "مزمور عشية";
        this.ba = "إنجيل عشية";
        this.mb = "مزمور باكر";
        this.bb = "إنجيل باكر";
        this.bo = "البولس";
        this.ka = "الكاثوليكون";
        this.ab = "الإبركسيس";
        this.m = "مزمور الإنجيل";
        this.mm = "مزمور المساء";
        this.b = "الإنجيل";
        this.n = "النبؤات";
        this.eidName = "";
        this.splashEid = "";
        this.after5 = false;
        this.realDayName = "";
        this.copticDay = 1;
        this.copticMonth = 1;
        this.ma = activity.getString(R.string.t_mzmor_ashya);
        this.ba = activity.getString(R.string.t_engel_ashya);
        this.mb = activity.getString(R.string.t_mzmor_baker);
        this.bb = activity.getString(R.string.t_engel_baker);
        this.bo = activity.getString(R.string.t_boules);
        this.ka = activity.getString(R.string.t_kathlekon);
        this.ab = activity.getString(R.string.t_apraksis);
        this.m = activity.getString(R.string.t_mzmor_engel);
        this.mm = activity.getString(R.string.t_mzmor_night);
        this.b = activity.getString(R.string.t_the_bible);
        this.n = activity.getString(R.string.t_predictions);
        this.legendList = new ArrayList();
        this.activity = activity;
        this.ashyaData = new ArrayList<>();
        this.bakrData = new ArrayList<>();
        this.nabwoatData = new ArrayList<>();
        this.bolesData = new ArrayList<>();
        this.kaselikonData = new ArrayList<>();
        this.abraksisData = new ArrayList<>();
        this.sanksarData = new ArrayList<>();
        this.engelKodasData = new ArrayList<>();
        this.mzmorNightData = new ArrayList<>();
        this.engelBaker = new ArrayList<>();
        this.mzmorBaker = new ArrayList<>();
        this.engelAshya = new ArrayList<>();
        this.mzmorAshya = new ArrayList<>();
        this.engelKodaswithoutMzmor = new ArrayList<>();
        this.mzmorKodas = new ArrayList<>();
        this.levelsMap = new HashMap<>();
        this.levels = new ArrayList<>();
        try {
            InputStream inputStreamOpen = activity.getAssets().open("biblenames.xml");
            byte[] bArr = new byte[inputStreamOpen.available()];
            inputStreamOpen.read(bArr);
            String[] strArrSplit = new String(bArr).split("\n");
            this.books = new String[73];
            this.d = new Hashtable();
            for (int i = 0; i < strArrSplit.length; i++) {
                if (i < 73) {
                    this.d.put(Integer.valueOf(i), strArrSplit[i]);
                    this.books[i] = strArrSplit[i];
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, calendar.get(11));
        CopticCalendar copticCalendar = new CopticCalendar();
        this.copticDay = copticCalendar.get(5);
        this.copticMonth = copticCalendar.get(2);
        calculateEvents(copticCalendar.get(5), copticCalendar.get(2), copticCalendar.get(1), calendar.get(5), calendar.get(2), calendar.get(1), dayOfWeek(calendar.get(7)));
        this.realDayName = dayOfWeek(calendar.get(7));
        if (!z || calendar.get(11) < 17) {
            return;
        }
        this.after5 = true;
        this.eidName = "";
        this.splashEid = "";
        this.legendList = new ArrayList();
        this.ashyaData = new ArrayList<>();
        this.bakrData = new ArrayList<>();
        this.nabwoatData = new ArrayList<>();
        this.bolesData = new ArrayList<>();
        this.kaselikonData = new ArrayList<>();
        this.abraksisData = new ArrayList<>();
        this.sanksarData = new ArrayList<>();
        this.engelKodasData = new ArrayList<>();
        this.mzmorNightData = new ArrayList<>();
        this.engelBaker = new ArrayList<>();
        this.mzmorBaker = new ArrayList<>();
        this.engelAshya = new ArrayList<>();
        this.mzmorAshya = new ArrayList<>();
        this.engelKodaswithoutMzmor = new ArrayList<>();
        this.mzmorKodas = new ArrayList<>();
        this.levelsMap = new HashMap<>();
        this.levels = new ArrayList<>();
        Calendar calendar2 = Calendar.getInstance();
        calendar2.set(11, calendar.get(11));
        CopticCalendar copticCalendar2 = new CopticCalendar();
        calendar2.set(6, calendar2.get(6) + 1);
        copticCalendar2.set(6, copticCalendar2.get(6) + 1);
        this.copticDay = copticCalendar2.get(5);
        this.copticMonth = copticCalendar2.get(2);
        calculateEvents(copticCalendar2.get(5), copticCalendar2.get(2), copticCalendar2.get(1), calendar2.get(5), calendar2.get(2), calendar2.get(1), dayOfWeek(calendar2.get(7)));
    }

    private void getDynamicData() {
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = false;
        boolean z5 = false;
        boolean z6 = false;
        boolean z7 = false;
        boolean z8 = false;
        boolean z9 = false;
        for (int i = 0; i < this.legendList.size(); i++) {
            if (this.legendList.get(i).getNick().contains(this.n)) {
                z2 = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z6 = false;
                z7 = false;
                z9 = false;
                z = true;
            } else if (this.legendList.get(i).getNick().contains(this.m)) {
                z = false;
                z2 = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z6 = false;
                z7 = false;
                z9 = false;
                z8 = true;
            } else if (this.legendList.get(i).getNick().contains(this.b)) {
                z = false;
                z2 = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z6 = false;
                z8 = false;
                z9 = false;
                z7 = true;
            } else if (this.legendList.get(i).getNick().contains(this.ma)) {
                z = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z6 = false;
                z7 = false;
                z9 = false;
                z2 = true;
            } else if (this.legendList.get(i).getNick().contains(this.mb)) {
                z = false;
                z2 = false;
                z4 = false;
                z5 = false;
                z6 = false;
                z7 = false;
                z9 = false;
                z3 = true;
            } else if (this.legendList.get(i).getNick().contains(this.bo)) {
                z = false;
                z2 = false;
                z3 = false;
                z5 = false;
                z6 = false;
                z7 = false;
                z9 = false;
                z4 = true;
            } else if (this.legendList.get(i).getNick().contains(this.ka)) {
                z = false;
                z2 = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z7 = false;
                z9 = false;
                z6 = true;
            } else if (this.legendList.get(i).getNick().contains(this.ab)) {
                z = false;
                z2 = false;
                z3 = false;
                z4 = false;
                z6 = false;
                z7 = false;
                z9 = false;
                z5 = true;
            } else if (this.legendList.get(i).getNick().contains(this.mm)) {
                z = false;
                z2 = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z6 = false;
                z7 = false;
                z9 = true;
            }
            if (z) {
                this.nabwoatData.add(this.legendList.get(i).getNick());
            } else if (z2) {
                this.ashyaData.add(this.legendList.get(i).getNick());
            } else if (z3) {
                this.bakrData.add(this.legendList.get(i).getNick());
            } else if (z4) {
                this.bolesData.add(this.legendList.get(i).getNick());
            } else if (z5) {
                this.abraksisData.add(this.legendList.get(i).getNick());
            } else if (z6) {
                this.kaselikonData.add(this.legendList.get(i).getNick());
            } else if (z7) {
                this.engelKodaswithoutMzmor.add(this.legendList.get(i).getNick());
            } else if (z8) {
                this.mzmorKodas.add(this.legendList.get(i).getNick());
            } else if (z9) {
                this.mzmorNightData.add(this.legendList.get(i).getNick());
            }
        }
    }

    private void getDataStatic() {
        int i;
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = false;
        boolean z5 = false;
        boolean z6 = false;
        for (int i2 = 0; i2 < this.legendList.size(); i2++) {
            if (this.legendList.get(i2).getNick().contains("القداس")) {
                z = false;
                z2 = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z6 = false;
            } else if (this.legendList.get(i2).getNick().contains("المزمور") && (i = i2 - 1) > 0 && !this.legendList.get(i).getNick().contains("عشية") && !this.legendList.get(i).getNick().contains("باكر")) {
                this.engelKodasData.add(this.legendList.get(i2).getNick());
                z = false;
                z2 = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z6 = true;
            } else if (this.legendList.get(i2).getNick().contains("عشية")) {
                z2 = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z6 = false;
                z = true;
            } else if (this.legendList.get(i2).getNick().contains("باكر")) {
                z = false;
                z3 = false;
                z4 = false;
                z5 = false;
                z6 = false;
                z2 = true;
            } else if (this.legendList.get(i2).getNick().contains("البولس")) {
                z = false;
                z2 = false;
                z4 = false;
                z5 = false;
                z6 = false;
                z3 = true;
            } else if (this.legendList.get(i2).getNick().contains("الكاثوليكون")) {
                z = false;
                z2 = false;
                z3 = false;
                z4 = false;
                z6 = false;
                z5 = true;
            } else if (this.legendList.get(i2).getNick().contains("الإبركسيس")) {
                z = false;
                z2 = false;
                z3 = false;
                z5 = false;
                z6 = false;
                z4 = true;
            }
            if (z) {
                this.ashyaData.add(this.legendList.get(i2).getNick());
            } else if (z2) {
                this.bakrData.add(this.legendList.get(i2).getNick());
            } else if (z3) {
                this.bolesData.add(this.legendList.get(i2).getNick());
            } else if (z4) {
                this.abraksisData.add(this.legendList.get(i2).getNick());
            } else if (z5) {
                this.kaselikonData.add(this.legendList.get(i2).getNick());
            } else if (z6) {
                this.engelKodasData.add(this.legendList.get(i2).getNick());
            }
        }
        boolean z7 = false;
        for (int i3 = 0; i3 < this.engelKodasData.size(); i3++) {
            if (this.engelKodasData.get(i3).contains("الإنجيل")) {
                z7 = true;
            }
            if (z7) {
                this.engelKodaswithoutMzmor.add(this.engelKodasData.get(i3));
            } else {
                this.mzmorKodas.add(this.engelKodasData.get(i3));
            }
        }
        boolean z8 = false;
        for (int i4 = 0; i4 < this.bakrData.size(); i4++) {
            if (this.bakrData.get(i4).contains("الإنجيل")) {
                z8 = true;
            }
            if (z8) {
                this.engelBaker.add(this.bakrData.get(i4));
            } else {
                this.mzmorBaker.add(this.bakrData.get(i4));
            }
        }
        boolean z9 = false;
        for (int i5 = 0; i5 < this.ashyaData.size(); i5++) {
            if (this.ashyaData.get(i5).contains("الإنجيل")) {
                z9 = true;
            }
            if (z9) {
                this.engelAshya.add(this.ashyaData.get(i5));
            } else {
                this.mzmorAshya.add(this.ashyaData.get(i5));
            }
        }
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
        if (i == 6) {
            return "Fri";
        }
        return "Sat";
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

    /* JADX WARN: Code duplicated, block: B:1012:0x0d10  */
    /* JADX WARN: Code duplicated, block: B:1019:0x0d20  */
    /* JADX WARN: Code duplicated, block: B:1049:0x0d6d  */
    /* JADX WARN: Code duplicated, block: B:1086:0x0dc8  */
    /* JADX WARN: Code duplicated, block: B:1096:0x0deb  */
    /* JADX WARN: Code duplicated, block: B:1098:0x0def A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1100:0x0df6  */
    /* JADX WARN: Code duplicated, block: B:1102:0x0dfa A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1104:0x0e01 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:1105:0x0e03 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1107:0x0e0a  */
    /* JADX WARN: Code duplicated, block: B:1109:0x0e0e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1111:0x0e19  */
    /* JADX WARN: Code duplicated, block: B:1113:0x0e1d A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1115:0x0e24  */
    /* JADX WARN: Code duplicated, block: B:1117:0x0e28 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1119:0x0e33  */
    /* JADX WARN: Code duplicated, block: B:1121:0x0e37 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1123:0x0e3e  */
    /* JADX WARN: Code duplicated, block: B:1125:0x0e42 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1127:0x0e45  */
    /* JADX WARN: Code duplicated, block: B:1129:0x0e49  */
    /* JADX WARN: Code duplicated, block: B:1132:0x0e51  */
    /* JADX WARN: Code duplicated, block: B:1134:0x0e56 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1136:0x0e5d  */
    /* JADX WARN: Code duplicated, block: B:1138:0x0e61 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1143:0x0e75  */
    /* JADX WARN: Code duplicated, block: B:1145:0x0e79  */
    /* JADX WARN: Code duplicated, block: B:1148:0x0e7e  */
    /* JADX WARN: Code duplicated, block: B:1154:0x0e8a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1156:0x0e92  */
    /* JADX WARN: Code duplicated, block: B:1158:0x0e96 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1160:0x0e99  */
    /* JADX WARN: Code duplicated, block: B:1166:0x0ea3 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:1168:0x0eab  */
    /* JADX WARN: Code duplicated, block: B:1170:0x0eb0 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:438:0x0687  */
    /* JADX WARN: Code duplicated, block: B:506:0x0766  */
    /* JADX WARN: Code duplicated, block: B:508:0x0787 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:526:0x07bb  */
    /* JADX WARN: Code duplicated, block: B:528:0x07cc  */
    /* JADX WARN: Code duplicated, block: B:530:0x07cf  */
    /* JADX WARN: Code duplicated, block: B:533:0x07d8  */
    /* JADX WARN: Code duplicated, block: B:536:0x07dc  */
    /* JADX WARN: Code duplicated, block: B:538:0x07df A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:540:0x07e5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:541:0x07e7  */
    /* JADX WARN: Code duplicated, block: B:544:0x07f0  */
    /* JADX WARN: Code duplicated, block: B:546:0x07f4  */
    /* JADX WARN: Code duplicated, block: B:549:0x07fd  */
    /* JADX WARN: Code duplicated, block: B:551:0x0801 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:555:0x080c  */
    /* JADX WARN: Code duplicated, block: B:557:0x081d  */
    /* JADX WARN: Code duplicated, block: B:559:0x0832 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:560:0x0834  */
    /* JADX WARN: Code duplicated, block: B:562:0x0838  */
    /* JADX WARN: Code duplicated, block: B:563:0x083d  */
    /* JADX WARN: Code duplicated, block: B:565:0x0842  */
    /* JADX WARN: Code duplicated, block: B:566:0x0846  */
    /* JADX WARN: Code duplicated, block: B:568:0x0849  */
    /* JADX WARN: Code duplicated, block: B:571:0x084e  */
    /* JADX WARN: Code duplicated, block: B:573:0x0851 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:575:0x0857 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:576:0x0859  */
    /* JADX WARN: Code duplicated, block: B:578:0x085d  */
    /* JADX WARN: Code duplicated, block: B:579:0x0862  */
    /* JADX WARN: Code duplicated, block: B:581:0x0866  */
    /* JADX WARN: Code duplicated, block: B:584:0x086f  */
    /* JADX WARN: Code duplicated, block: B:586:0x0873 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:589:0x087b  */
    /* JADX WARN: Code duplicated, block: B:591:0x088c  */
    /* JADX WARN: Code duplicated, block: B:612:0x08c3  */
    /* JADX WARN: Code duplicated, block: B:614:0x08d4  */
    /* JADX WARN: Code duplicated, block: B:633:0x0909  */
    /* JADX WARN: Code duplicated, block: B:635:0x091a  */
    /* JADX WARN: Code duplicated, block: B:654:0x094c  */
    /* JADX WARN: Code duplicated, block: B:656:0x095b  */
    /* JADX WARN: Code duplicated, block: B:660:0x0961  */
    /* JADX WARN: Code duplicated, block: B:663:0x0969  */
    /* JADX WARN: Code duplicated, block: B:665:0x096d  */
    /* JADX WARN: Code duplicated, block: B:667:0x0971  */
    /* JADX WARN: Code duplicated, block: B:668:0x0976  */
    /* JADX WARN: Code duplicated, block: B:670:0x097a  */
    /* JADX WARN: Code duplicated, block: B:673:0x0983  */
    /* JADX WARN: Code duplicated, block: B:675:0x0987 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:679:0x0992  */
    /* JADX WARN: Code duplicated, block: B:693:0x09b0  */
    /* JADX WARN: Code duplicated, block: B:694:0x09b6  */
    /* JADX WARN: Code duplicated, block: B:696:0x09bc  */
    /* JADX WARN: Code duplicated, block: B:697:0x09c2  */
    /* JADX WARN: Code duplicated, block: B:783:0x0ac6  */
    /* JADX WARN: Code duplicated, block: B:844:0x0b82  */
    /* JADX WARN: Code duplicated, block: B:846:0x0b85  */
    /* JADX WARN: Code duplicated, block: B:851:0x0b90  */
    /* JADX WARN: Code duplicated, block: B:852:0x0b92  */
    /* JADX WARN: Code duplicated, block: B:854:0x0b96  */
    /* JADX WARN: Code duplicated, block: B:855:0x0b98  */
    /* JADX WARN: Code duplicated, block: B:857:0x0b9c  */
    /* JADX WARN: Code duplicated, block: B:858:0x0b9e  */
    /* JADX WARN: Code duplicated, block: B:860:0x0ba2  */
    /* JADX WARN: Code duplicated, block: B:861:0x0ba4  */
    /* JADX WARN: Code duplicated, block: B:863:0x0ba7  */
    /* JADX WARN: Code duplicated, block: B:870:0x0bb7  */
    /* JADX WARN: Code duplicated, block: B:904:0x0c07  */
    /* JADX WARN: Code duplicated, block: B:905:0x0c0c  */
    /* JADX WARN: Code duplicated, block: B:908:0x0c1a  */
    /* JADX WARN: Code duplicated, block: B:911:0x0c23  */
    /* JADX WARN: Code duplicated, block: B:918:0x0c31  */
    /* JADX WARN: Code duplicated, block: B:920:0x0c37  */
    /* JADX WARN: Code duplicated, block: B:923:0x0c40  */
    /* JADX WARN: Code duplicated, block: B:924:0x0c45  */
    /* JADX WARN: Code duplicated, block: B:925:0x0c47 A[DONT_INVERT, PHI: r11
  0x0c47: PHI (r11v26 int) = (r11v25 int), (r11v27 int) binds: [B:917:0x0c2f, B:924:0x0c45] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:926:0x0c49  */
    /* JADX WARN: Code duplicated, block: B:930:0x0c55  */
    /* JADX WARN: Code duplicated, block: B:932:0x0c5a  */
    /* JADX WARN: Code duplicated, block: B:934:0x0c5d  */
    /* JADX WARN: Code duplicated, block: B:936:0x0c62  */
    /* JADX WARN: Code duplicated, block: B:953:0x0c83  */
    /* JADX WARN: Code duplicated, block: B:960:0x0c93  */
    /* JADX WARN: Code duplicated, block: B:990:0x0ce1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:991:0x0ce3  */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:1156:0x0e92
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public java.lang.String calculateEvents(int r19, int r20, int r21, int r22, int r23, int r24, java.lang.String r25) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 3991
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.app.orsozoxi.katamarsReaders.calculateEvents(int, int, int, int, int, int, java.lang.String):java.lang.String");
    }

    private void readKatA7adOthers(int i, int i2, int i3) {
        if (i == 13 && i2 == 11) {
            loadingAyam(13, 11);
            return;
        }
        if (i == 1 && i2 == 0) {
            loadingAyam(1, 0);
        } else if (i3 == 5) {
            loadingA7ad(5, i2);
        } else {
            loadingA7ad(i3, i2);
        }
    }

    private int isCalendarsEqual(Calendar calendar, Calendar calendar2) {
        int iIntValue = Integer.valueOf(((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 86400000) + "").intValue();
        if (iIntValue == 0) {
            return 0;
        }
        return iIntValue > 0 ? 1 : -1;
    }

    private void loadingAyam(int i, int i2) {
        this.isNewKatamarasFromExcel = true;
        this.isReadSoomKeber = true;
        String str = "katamars/KatamarsAyamExcel/" + (i2 + 1) + "/" + i + ".xls";
        Log.d("fileName", "fileName= " + str);
        loadKatamarasFromExcel(str);
    }

    private void loadingA7ad(int i, int i2) {
        this.isNewKatamarasFromExcel = true;
        this.isReadSoomKeber = true;
        String str = "katamars/KatamarsA7adExcel/" + (i2 + 1) + "/" + i + ".xls";
        Log.d("fileName", "fileName= " + str);
        loadKatamarasFromExcel(str);
    }

    public void loadingyunan(int i, int i2) {
        this.isNewKatamarasFromExcel = true;
        this.isReadSoomKeber = true;
        loadKatamarasFromExcel("katamars/younan/" + i + ".xls");
    }

    public void loadKatamarasFromExcel(String str) {
        String str2;
        String str3;
        KatamarasNewItem katamarasNewItem;
        KatamarasNewItem katamarasNewItem2;
        KatamarasNewItem katamarasNewItem3;
        KatamarasNewItem katamarasNewItem4;
        KatamarasNewItem katamarasNewItem5;
        KatamarasNewItem katamarasNewItem6;
        KatamarasNewItem katamarasNewItem7;
        KatamarasNewItem katamarasNewItem8;
        KatamarasNewItem katamarasNewItem9;
        String str4 = "newKat";
        String str5 = "";
        try {
            this.isReadSoomKeber = true;
            this.katamarasDay = new KatamarasDay();
            HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(this.activity.getAssets().open(str))).getSheetAt(0);
            ArrayList<String> arrayList = new ArrayList<>();
            KatamarasNewItem katamarasNewItem10 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem11 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem12 = new KatamarasNewItem();
            ArrayList<KatamarasNewItem> arrayList2 = new ArrayList<>();
            KatamarasNewItem katamarasNewItem13 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem14 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem15 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem16 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem17 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem18 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem19 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem20 = new KatamarasNewItem();
            ArrayList<String> arrayList3 = arrayList;
            KatamarasNewItem katamarasNewItem21 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem22 = katamarasNewItem13;
            KatamarasNewItem katamarasNewItem23 = new KatamarasNewItem();
            new KatamarasNewItem();
            new KatamarasNewItem();
            new KatamarasNewItem();
            new KatamarasNewItem();
            new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem24 = katamarasNewItem23;
            KatamarasNewItem katamarasNewItem25 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem26 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem27 = new KatamarasNewItem();
            Iterator<Row> itRowIterator = sheetAt.rowIterator();
            boolean z = false;
            boolean z2 = false;
            boolean z3 = false;
            boolean z4 = false;
            boolean z5 = false;
            boolean z6 = false;
            boolean z7 = false;
            boolean z8 = false;
            boolean z9 = false;
            boolean z10 = false;
            boolean z11 = false;
            boolean z12 = false;
            boolean z13 = false;
            boolean z14 = false;
            boolean z15 = false;
            boolean z16 = false;
            boolean z17 = false;
            boolean z18 = false;
            boolean z19 = false;
            boolean z20 = false;
            boolean z21 = false;
            boolean z22 = false;
            boolean z23 = false;
            boolean z24 = false;
            while (itRowIterator.hasNext()) {
                Iterator<Cell> itCellIterator = ((HSSFRow) itRowIterator.next()).cellIterator();
                KatamarasNewItem katamarasNewItem28 = katamarasNewItem27;
                ArrayList<String> arrayList4 = arrayList3;
                KatamarasNewItem katamarasNewItem29 = katamarasNewItem21;
                KatamarasNewItem katamarasNewItem30 = katamarasNewItem22;
                while (itCellIterator.hasNext()) {
                    HSSFCell hSSFCell = (HSSFCell) itCellIterator.next();
                    KatamarasNewItem katamarasNewItem31 = katamarasNewItem20;
                    KatamarasNewItem katamarasNewItem32 = katamarasNewItem19;
                    KatamarasNewItem katamarasNewItem33 = katamarasNewItem18;
                    String strReplaceAll = app.decodeText(this.activity, "orsozoxi".getBytes(), hSSFCell.toString()).replaceAll("\n", str5);
                    Log.d(str4, strReplaceAll);
                    Log.d(str4, "++++++++++");
                    if (hSSFCell.getColumnIndex() == this.idAndFontColumn && hSSFCell.getRowIndex() == 0 && strReplaceAll.toString().length() > 1) {
                        this.katamarasDay.setNumber(strReplaceAll.toString());
                    } else if (hSSFCell.getColumnIndex() == this.idAndFontColumn && hSSFCell.getRowIndex() == 1) {
                        String string = strReplaceAll.toString();
                        if (string.equals(null) || string.equals(str5)) {
                            this.katamarasDay.setFontID(str5);
                        } else {
                            this.katamarasDay.setFontID(string);
                        }
                    } else {
                        if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مقدمة انجيل عشية")) {
                            arrayList4 = new ArrayList<>();
                            katamarasNewItem10.setMainTitle(strReplaceAll);
                            str2 = str4;
                            z = true;
                        } else if (z && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                            katamarasNewItem10.setIntro(strReplaceAll);
                            arrayList4 = new ArrayList<>();
                            this.katamarasDay.setAshyaBibleInto(katamarasNewItem10);
                            str2 = str4;
                            z = false;
                        } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مزمور عشية")) {
                            arrayList4 = new ArrayList<>();
                            katamarasNewItem11.setMainTitle(strReplaceAll);
                            str2 = str4;
                            z2 = true;
                        } else {
                            if (z2 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                katamarasNewItem11.setIntro(strReplaceAll);
                            } else if (z2 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                arrayList4.add(strReplaceAll);
                                katamarasNewItem11.setContentParts(arrayList4);
                                this.katamarasDay.setAshyaMzmor(katamarasNewItem11);
                                str2 = str4;
                                z2 = false;
                            } else {
                                str2 = str4;
                                if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل عشية") && !strReplaceAll.contains("ختام")) {
                                    arrayList4 = new ArrayList<>();
                                    katamarasNewItem12.setMainTitle(strReplaceAll);
                                    z3 = true;
                                } else if (z3 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                    katamarasNewItem12.setIntro(strReplaceAll);
                                } else if (z3 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                    arrayList4.add(strReplaceAll);
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل عشية")) {
                                    z3 = false;
                                    z4 = true;
                                } else if (z4 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                    katamarasNewItem12.setEnd(strReplaceAll);
                                    katamarasNewItem12.setContentParts(arrayList4);
                                    this.katamarasDay.setAshyaBible(katamarasNewItem12);
                                    z4 = false;
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("النبوات") && !strReplaceAll.contains("ختام")) {
                                    arrayList4 = new ArrayList<>();
                                    katamarasNewItem30 = new KatamarasNewItem();
                                    katamarasNewItem30.setMainTitle(strReplaceAll);
                                    z5 = true;
                                } else if (z5 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                    katamarasNewItem30.setIntro(strReplaceAll);
                                } else if (z5 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                    arrayList4.add(strReplaceAll);
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام النبوات")) {
                                    z5 = false;
                                    z6 = true;
                                } else if (z6 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                    katamarasNewItem30.setEnd(strReplaceAll);
                                    katamarasNewItem30.setContentParts(arrayList4);
                                    arrayList2.add(katamarasNewItem30);
                                    z6 = false;
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مقدمة انجيل باكر")) {
                                    arrayList4 = new ArrayList<>();
                                    katamarasNewItem14.setMainTitle(strReplaceAll);
                                    z7 = true;
                                } else if (z7 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                    katamarasNewItem14.setIntro(strReplaceAll);
                                    arrayList4 = new ArrayList<>();
                                    this.katamarasDay.setBakerBibleInto(katamarasNewItem14);
                                    z7 = false;
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مزمور باكر")) {
                                    arrayList4 = new ArrayList<>();
                                    katamarasNewItem15.setMainTitle(strReplaceAll);
                                    z8 = true;
                                } else if (z8 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                    katamarasNewItem15.setIntro(strReplaceAll);
                                } else if (z8 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                    arrayList4.add(strReplaceAll);
                                    katamarasNewItem15.setContentParts(arrayList4);
                                    this.katamarasDay.setBakerMzmor(katamarasNewItem15);
                                    z8 = false;
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل باكر") && !strReplaceAll.contains("ختام")) {
                                    arrayList4 = new ArrayList<>();
                                    katamarasNewItem16.setMainTitle(strReplaceAll);
                                    z9 = true;
                                } else if (z9 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                    katamarasNewItem16.setIntro(strReplaceAll);
                                } else if (z9 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                    arrayList4.add(strReplaceAll);
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل باكر")) {
                                    z9 = false;
                                    z10 = true;
                                } else if (z10 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                    katamarasNewItem16.setEnd(strReplaceAll);
                                    katamarasNewItem16.setContentParts(arrayList4);
                                    this.katamarasDay.setBakerBible(katamarasNewItem16);
                                    z10 = false;
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("البولس") && !strReplaceAll.contains("ختام")) {
                                    arrayList4 = new ArrayList<>();
                                    katamarasNewItem17.setMainTitle(strReplaceAll);
                                    z11 = true;
                                } else if (z11 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                    katamarasNewItem17.setIntro(strReplaceAll);
                                } else if (z11 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                    arrayList4.add(strReplaceAll);
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام البولس")) {
                                    z11 = false;
                                    z12 = true;
                                } else if (z12 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                    katamarasNewItem17.setEnd(strReplaceAll);
                                    katamarasNewItem17.setContentParts(arrayList4);
                                    this.katamarasDay.setBoles(katamarasNewItem17);
                                    z12 = false;
                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("الكاثوليكون") && !strReplaceAll.contains("ختام")) {
                                    arrayList4 = new ArrayList<>();
                                    katamarasNewItem33.setMainTitle(strReplaceAll);
                                    katamarasNewItem2 = katamarasNewItem33;
                                    katamarasNewItem26 = katamarasNewItem26;
                                    katamarasNewItem9 = katamarasNewItem25;
                                    katamarasNewItem8 = katamarasNewItem24;
                                    katamarasNewItem6 = katamarasNewItem29;
                                    katamarasNewItem5 = katamarasNewItem31;
                                    katamarasNewItem3 = katamarasNewItem32;
                                    str3 = str5;
                                    katamarasNewItem28 = katamarasNewItem28;
                                    z13 = true;
                                } else {
                                    if (z13) {
                                        str3 = str5;
                                        if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                            katamarasNewItem33.setIntro(strReplaceAll);
                                        }
                                        katamarasNewItem2 = katamarasNewItem33;
                                        katamarasNewItem26 = katamarasNewItem26;
                                        katamarasNewItem9 = katamarasNewItem25;
                                        katamarasNewItem8 = katamarasNewItem24;
                                        katamarasNewItem6 = katamarasNewItem29;
                                        katamarasNewItem5 = katamarasNewItem31;
                                        katamarasNewItem3 = katamarasNewItem32;
                                        katamarasNewItem28 = katamarasNewItem28;
                                    } else {
                                        str3 = str5;
                                    }
                                    if (z13 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                        arrayList4.add(strReplaceAll);
                                        katamarasNewItem2 = katamarasNewItem33;
                                        katamarasNewItem26 = katamarasNewItem26;
                                        katamarasNewItem9 = katamarasNewItem25;
                                        katamarasNewItem8 = katamarasNewItem24;
                                        katamarasNewItem6 = katamarasNewItem29;
                                        katamarasNewItem5 = katamarasNewItem31;
                                        katamarasNewItem3 = katamarasNewItem32;
                                        katamarasNewItem28 = katamarasNewItem28;
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام الكاثوليكون")) {
                                        katamarasNewItem2 = katamarasNewItem33;
                                        katamarasNewItem26 = katamarasNewItem26;
                                        katamarasNewItem9 = katamarasNewItem25;
                                        katamarasNewItem8 = katamarasNewItem24;
                                        katamarasNewItem6 = katamarasNewItem29;
                                        katamarasNewItem5 = katamarasNewItem31;
                                        katamarasNewItem3 = katamarasNewItem32;
                                        katamarasNewItem28 = katamarasNewItem28;
                                        z13 = false;
                                        z14 = true;
                                    } else if (z14 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                        katamarasNewItem33.setEnd(strReplaceAll);
                                        katamarasNewItem33.setContentParts(arrayList4);
                                        this.katamarasDay.setKathelekon(katamarasNewItem33);
                                        katamarasNewItem2 = katamarasNewItem33;
                                        katamarasNewItem26 = katamarasNewItem26;
                                        katamarasNewItem9 = katamarasNewItem25;
                                        katamarasNewItem8 = katamarasNewItem24;
                                        katamarasNewItem6 = katamarasNewItem29;
                                        katamarasNewItem5 = katamarasNewItem31;
                                        katamarasNewItem3 = katamarasNewItem32;
                                        katamarasNewItem28 = katamarasNewItem28;
                                        z14 = false;
                                    } else {
                                        if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("الابركسيس") && !strReplaceAll.contains("ختام")) {
                                            arrayList4 = new ArrayList<>();
                                            katamarasNewItem = katamarasNewItem32;
                                            katamarasNewItem.setMainTitle(strReplaceAll);
                                            katamarasNewItem2 = katamarasNewItem33;
                                            z15 = true;
                                        } else {
                                            katamarasNewItem = katamarasNewItem32;
                                            if (z15) {
                                                katamarasNewItem2 = katamarasNewItem33;
                                                if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                    katamarasNewItem.setIntro(strReplaceAll);
                                                }
                                            } else {
                                                katamarasNewItem2 = katamarasNewItem33;
                                            }
                                            if (z15 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                arrayList4.add(strReplaceAll);
                                            } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام الابركسيس")) {
                                                z15 = false;
                                                z16 = true;
                                            } else if (z16 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                                katamarasNewItem.setEnd(strReplaceAll);
                                                katamarasNewItem.setContentParts(arrayList4);
                                                this.katamarasDay.setEbraksis(katamarasNewItem);
                                                z16 = false;
                                            } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مقدمة انجيل القداس")) {
                                                arrayList4 = new ArrayList<>();
                                                katamarasNewItem31.setMainTitle(strReplaceAll);
                                                KatamarasNewItem katamarasNewItem34 = katamarasNewItem29;
                                                katamarasNewItem5 = katamarasNewItem31;
                                                katamarasNewItem26 = katamarasNewItem26;
                                                katamarasNewItem9 = katamarasNewItem25;
                                                katamarasNewItem8 = katamarasNewItem24;
                                                katamarasNewItem6 = katamarasNewItem34;
                                                katamarasNewItem3 = katamarasNewItem;
                                                katamarasNewItem28 = katamarasNewItem28;
                                                z17 = true;
                                            } else {
                                                if (z17) {
                                                    katamarasNewItem3 = katamarasNewItem;
                                                    if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                        katamarasNewItem31.setIntro(strReplaceAll);
                                                        arrayList4 = new ArrayList<>();
                                                        this.katamarasDay.setKodasBibleInto(katamarasNewItem31);
                                                        KatamarasNewItem katamarasNewItem35 = katamarasNewItem29;
                                                        katamarasNewItem5 = katamarasNewItem31;
                                                        katamarasNewItem26 = katamarasNewItem26;
                                                        katamarasNewItem9 = katamarasNewItem25;
                                                        katamarasNewItem8 = katamarasNewItem24;
                                                        katamarasNewItem6 = katamarasNewItem35;
                                                        katamarasNewItem28 = katamarasNewItem28;
                                                        z17 = false;
                                                    }
                                                } else {
                                                    katamarasNewItem3 = katamarasNewItem;
                                                }
                                                if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مزمور القداس")) {
                                                    arrayList4 = new ArrayList<>();
                                                    katamarasNewItem4 = katamarasNewItem29;
                                                    katamarasNewItem4.setMainTitle(strReplaceAll);
                                                    katamarasNewItem5 = katamarasNewItem31;
                                                    z18 = true;
                                                } else {
                                                    katamarasNewItem4 = katamarasNewItem29;
                                                    if (z18) {
                                                        katamarasNewItem5 = katamarasNewItem31;
                                                        if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                            katamarasNewItem4.setIntro(strReplaceAll);
                                                        }
                                                    } else {
                                                        katamarasNewItem5 = katamarasNewItem31;
                                                    }
                                                    if (z18 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                        arrayList4.add(strReplaceAll);
                                                        katamarasNewItem4.setContentParts(arrayList4);
                                                        this.katamarasDay.setKodasMzmor(katamarasNewItem4);
                                                        z18 = false;
                                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل القداس") && !strReplaceAll.contains("ختام")) {
                                                        arrayList4 = new ArrayList<>();
                                                        KatamarasNewItem katamarasNewItem36 = katamarasNewItem24;
                                                        katamarasNewItem36.setMainTitle(strReplaceAll);
                                                        KatamarasNewItem katamarasNewItem37 = katamarasNewItem25;
                                                        katamarasNewItem8 = katamarasNewItem36;
                                                        katamarasNewItem26 = katamarasNewItem26;
                                                        katamarasNewItem9 = katamarasNewItem37;
                                                        katamarasNewItem6 = katamarasNewItem4;
                                                        katamarasNewItem28 = katamarasNewItem28;
                                                        z19 = true;
                                                    } else {
                                                        KatamarasNewItem katamarasNewItem38 = katamarasNewItem24;
                                                        if (z19) {
                                                            katamarasNewItem6 = katamarasNewItem4;
                                                            if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                katamarasNewItem38.setIntro(strReplaceAll);
                                                            }
                                                            KatamarasNewItem katamarasNewItem39 = katamarasNewItem25;
                                                            katamarasNewItem8 = katamarasNewItem38;
                                                            katamarasNewItem26 = katamarasNewItem26;
                                                            katamarasNewItem9 = katamarasNewItem39;
                                                            katamarasNewItem28 = katamarasNewItem28;
                                                        } else {
                                                            katamarasNewItem6 = katamarasNewItem4;
                                                        }
                                                        if (z19 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                            arrayList4.add(strReplaceAll);
                                                            KatamarasNewItem katamarasNewItem310 = katamarasNewItem25;
                                                            katamarasNewItem8 = katamarasNewItem38;
                                                            katamarasNewItem26 = katamarasNewItem26;
                                                            katamarasNewItem9 = katamarasNewItem310;
                                                            katamarasNewItem28 = katamarasNewItem28;
                                                        } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل القداس")) {
                                                            KatamarasNewItem katamarasNewItem40 = katamarasNewItem25;
                                                            katamarasNewItem8 = katamarasNewItem38;
                                                            katamarasNewItem26 = katamarasNewItem26;
                                                            katamarasNewItem9 = katamarasNewItem40;
                                                            katamarasNewItem28 = katamarasNewItem28;
                                                            z19 = false;
                                                            z20 = true;
                                                        } else if (z20 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                                            katamarasNewItem38.setEnd(strReplaceAll);
                                                            katamarasNewItem38.setContentParts(arrayList4);
                                                            this.katamarasDay.setKodasBible(katamarasNewItem38);
                                                            KatamarasNewItem katamarasNewItem41 = katamarasNewItem25;
                                                            katamarasNewItem8 = katamarasNewItem38;
                                                            katamarasNewItem26 = katamarasNewItem26;
                                                            katamarasNewItem9 = katamarasNewItem41;
                                                            katamarasNewItem28 = katamarasNewItem28;
                                                            z20 = false;
                                                        } else {
                                                            if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مقدمة انجيل المساء")) {
                                                                arrayList4 = new ArrayList<>();
                                                                katamarasNewItem7 = katamarasNewItem25;
                                                                katamarasNewItem7.setMainTitle(strReplaceAll);
                                                                katamarasNewItem8 = katamarasNewItem38;
                                                                z21 = true;
                                                            } else {
                                                                katamarasNewItem7 = katamarasNewItem25;
                                                                if (z21) {
                                                                    katamarasNewItem8 = katamarasNewItem38;
                                                                    if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                        katamarasNewItem7.setIntro(strReplaceAll);
                                                                        arrayList4 = new ArrayList<>();
                                                                        this.katamarasDay.setEveningBibleInto(katamarasNewItem7);
                                                                        z21 = false;
                                                                    }
                                                                } else {
                                                                    katamarasNewItem8 = katamarasNewItem38;
                                                                }
                                                                if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مزمور المساء")) {
                                                                    arrayList4 = new ArrayList<>();
                                                                    katamarasNewItem26 = katamarasNewItem26;
                                                                    katamarasNewItem26.setMainTitle(strReplaceAll);
                                                                    katamarasNewItem9 = katamarasNewItem7;
                                                                    katamarasNewItem28 = katamarasNewItem28;
                                                                    z22 = true;
                                                                } else {
                                                                    katamarasNewItem26 = katamarasNewItem26;
                                                                    if (z22) {
                                                                        katamarasNewItem9 = katamarasNewItem7;
                                                                        if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                            katamarasNewItem26.setIntro(strReplaceAll);
                                                                            katamarasNewItem28 = katamarasNewItem28;
                                                                        }
                                                                    } else {
                                                                        katamarasNewItem9 = katamarasNewItem7;
                                                                    }
                                                                    if (z22 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                                        arrayList4.add(strReplaceAll);
                                                                        katamarasNewItem26.setContentParts(arrayList4);
                                                                        this.katamarasDay.setEveningMzmor(katamarasNewItem26);
                                                                        katamarasNewItem28 = katamarasNewItem28;
                                                                        z22 = false;
                                                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل المساء") && !strReplaceAll.contains("ختام")) {
                                                                        arrayList4 = new ArrayList<>();
                                                                        katamarasNewItem28 = katamarasNewItem28;
                                                                        katamarasNewItem28.setMainTitle(strReplaceAll);
                                                                        z23 = true;
                                                                    } else {
                                                                        katamarasNewItem28 = katamarasNewItem28;
                                                                        if (z23 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                            katamarasNewItem28.setIntro(strReplaceAll);
                                                                        } else if (z23 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                                            arrayList4.add(strReplaceAll);
                                                                        } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل المساء")) {
                                                                            z23 = false;
                                                                            z24 = true;
                                                                        } else if (z24 && hSSFCell.getColumnIndex() == this.subTitleColumn) {
                                                                            if (strReplaceAll.length() > 1) {
                                                                                katamarasNewItem28.setEnd(strReplaceAll);
                                                                                katamarasNewItem28.setContentParts(arrayList4);
                                                                                this.katamarasDay.setEveningBible(katamarasNewItem28);
                                                                                z24 = false;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            katamarasNewItem9 = katamarasNewItem7;
                                                        }
                                                    }
                                                }
                                                katamarasNewItem9 = katamarasNewItem25;
                                                katamarasNewItem8 = katamarasNewItem24;
                                                katamarasNewItem6 = katamarasNewItem4;
                                            }
                                        }
                                        katamarasNewItem9 = katamarasNewItem25;
                                        katamarasNewItem8 = katamarasNewItem24;
                                        katamarasNewItem6 = katamarasNewItem29;
                                        katamarasNewItem5 = katamarasNewItem31;
                                        katamarasNewItem3 = katamarasNewItem;
                                    }
                                }
                            }
                            KatamarasNewItem katamarasNewItem42 = katamarasNewItem9;
                            katamarasNewItem26 = katamarasNewItem26;
                            katamarasNewItem20 = katamarasNewItem5;
                            katamarasNewItem29 = katamarasNewItem6;
                            katamarasNewItem24 = katamarasNewItem8;
                            katamarasNewItem25 = katamarasNewItem42;
                            katamarasNewItem28 = katamarasNewItem28;
                            katamarasNewItem19 = katamarasNewItem3;
                            str5 = str3;
                            katamarasNewItem18 = katamarasNewItem2;
                            str4 = str2;
                        }
                        katamarasNewItem9 = katamarasNewItem25;
                        katamarasNewItem8 = katamarasNewItem24;
                        katamarasNewItem6 = katamarasNewItem29;
                        katamarasNewItem5 = katamarasNewItem31;
                        katamarasNewItem3 = katamarasNewItem32;
                        katamarasNewItem2 = katamarasNewItem33;
                        str3 = str5;
                        KatamarasNewItem katamarasNewItem43 = katamarasNewItem9;
                        katamarasNewItem26 = katamarasNewItem26;
                        katamarasNewItem20 = katamarasNewItem5;
                        katamarasNewItem29 = katamarasNewItem6;
                        katamarasNewItem24 = katamarasNewItem8;
                        katamarasNewItem25 = katamarasNewItem43;
                        katamarasNewItem28 = katamarasNewItem28;
                        katamarasNewItem19 = katamarasNewItem3;
                        str5 = str3;
                        katamarasNewItem18 = katamarasNewItem2;
                        str4 = str2;
                    }
                    str2 = str4;
                    katamarasNewItem9 = katamarasNewItem25;
                    katamarasNewItem8 = katamarasNewItem24;
                    katamarasNewItem6 = katamarasNewItem29;
                    katamarasNewItem5 = katamarasNewItem31;
                    katamarasNewItem3 = katamarasNewItem32;
                    katamarasNewItem2 = katamarasNewItem33;
                    str3 = str5;
                    KatamarasNewItem katamarasNewItem44 = katamarasNewItem9;
                    katamarasNewItem26 = katamarasNewItem26;
                    katamarasNewItem20 = katamarasNewItem5;
                    katamarasNewItem29 = katamarasNewItem6;
                    katamarasNewItem24 = katamarasNewItem8;
                    katamarasNewItem25 = katamarasNewItem44;
                    katamarasNewItem28 = katamarasNewItem28;
                    katamarasNewItem19 = katamarasNewItem3;
                    str5 = str3;
                    katamarasNewItem18 = katamarasNewItem2;
                    str4 = str2;
                }
                KatamarasNewItem katamarasNewItem45 = katamarasNewItem29;
                KatamarasNewItem katamarasNewItem46 = katamarasNewItem20;
                KatamarasNewItem katamarasNewItem47 = katamarasNewItem26;
                katamarasNewItem22 = katamarasNewItem30;
                katamarasNewItem21 = katamarasNewItem45;
                katamarasNewItem24 = katamarasNewItem24;
                katamarasNewItem25 = katamarasNewItem25;
                katamarasNewItem26 = katamarasNewItem47;
                katamarasNewItem20 = katamarasNewItem46;
                arrayList3 = arrayList4;
                katamarasNewItem27 = katamarasNewItem28;
            }
            this.katamarasDay.setNbwat(arrayList2);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX WARN: Code duplicated, block: B:159:0x0528  */
    /* JADX WARN: Code duplicated, block: B:161:0x0536 A[Catch: Exception -> 0x0c96, IOException -> 0x0c9b, TryCatch #2 {IOException -> 0x0c9b, Exception -> 0x0c96, blocks: (B:24:0x004d, B:26:0x006b, B:28:0x006e, B:31:0x0082, B:34:0x0094, B:36:0x009c, B:38:0x00a4, B:39:0x00a9, B:40:0x00be, B:43:0x00dc, B:45:0x00e4, B:47:0x00ec, B:49:0x00f4, B:52:0x00ff, B:57:0x011b, B:59:0x0127, B:61:0x012f, B:63:0x0137, B:65:0x013f, B:67:0x0147, B:69:0x014f, B:71:0x0157, B:73:0x015f, B:75:0x0167, B:77:0x016f, B:78:0x01b6, B:80:0x01d8, B:82:0x01dc, B:84:0x01f4, B:86:0x01f9, B:88:0x01fd, B:92:0x021a, B:94:0x0228, B:99:0x0248, B:101:0x0273, B:103:0x0279, B:110:0x02ac, B:111:0x02ca, B:113:0x02d0, B:115:0x0306, B:118:0x032c, B:120:0x0332, B:122:0x033f, B:124:0x0375, B:126:0x037d, B:128:0x03a7, B:134:0x03e6, B:136:0x03f0, B:138:0x03f9, B:140:0x0417, B:142:0x041b, B:144:0x041f, B:146:0x0427, B:148:0x042d, B:150:0x0433, B:270:0x0b11, B:271:0x0b1f, B:273:0x0b25, B:277:0x0b39, B:280:0x0b41, B:282:0x0b89, B:285:0x0ba3, B:288:0x0bb9, B:290:0x0bbf, B:293:0x0bc7, B:294:0x0bd7, B:296:0x0bdc, B:151:0x0489, B:153:0x049b, B:155:0x04a1, B:156:0x04e3, B:161:0x0536, B:163:0x0540, B:165:0x056a, B:166:0x059e, B:168:0x05aa, B:170:0x05e5, B:171:0x061f, B:129:0x03b8, B:130:0x03c3, B:175:0x0685, B:177:0x0699, B:179:0x069f, B:181:0x06a8, B:183:0x06b0, B:185:0x06c0, B:189:0x06fd, B:191:0x0708, B:193:0x071a, B:195:0x0740, B:197:0x0744, B:199:0x074a, B:201:0x0752, B:203:0x0758, B:205:0x075e, B:206:0x07a7, B:208:0x07b3, B:210:0x07b9, B:211:0x07f3, B:215:0x0838, B:217:0x0840, B:219:0x086a, B:220:0x0898, B:221:0x08ca, B:187:0x06d8, B:188:0x06eb, B:224:0x08e7, B:226:0x08f6, B:228:0x08fe, B:230:0x090e, B:233:0x0932, B:235:0x093d, B:237:0x0945, B:239:0x0957, B:241:0x097d, B:243:0x0981, B:245:0x0987, B:247:0x0993, B:249:0x0999, B:251:0x099f, B:252:0x09df, B:254:0x09eb, B:256:0x09f1, B:257:0x0a25, B:261:0x0a68, B:263:0x0a70, B:265:0x0a9a, B:266:0x0ac2, B:267:0x0af0, B:231:0x091f, B:303:0x0c5b, B:305:0x0c6a, B:104:0x0291, B:106:0x0297, B:108:0x029d), top: B:318:0x004d }] */
    /* JADX WARN: Code duplicated, block: B:163:0x0540 A[Catch: Exception -> 0x0c96, IOException -> 0x0c9b, TryCatch #2 {IOException -> 0x0c9b, Exception -> 0x0c96, blocks: (B:24:0x004d, B:26:0x006b, B:28:0x006e, B:31:0x0082, B:34:0x0094, B:36:0x009c, B:38:0x00a4, B:39:0x00a9, B:40:0x00be, B:43:0x00dc, B:45:0x00e4, B:47:0x00ec, B:49:0x00f4, B:52:0x00ff, B:57:0x011b, B:59:0x0127, B:61:0x012f, B:63:0x0137, B:65:0x013f, B:67:0x0147, B:69:0x014f, B:71:0x0157, B:73:0x015f, B:75:0x0167, B:77:0x016f, B:78:0x01b6, B:80:0x01d8, B:82:0x01dc, B:84:0x01f4, B:86:0x01f9, B:88:0x01fd, B:92:0x021a, B:94:0x0228, B:99:0x0248, B:101:0x0273, B:103:0x0279, B:110:0x02ac, B:111:0x02ca, B:113:0x02d0, B:115:0x0306, B:118:0x032c, B:120:0x0332, B:122:0x033f, B:124:0x0375, B:126:0x037d, B:128:0x03a7, B:134:0x03e6, B:136:0x03f0, B:138:0x03f9, B:140:0x0417, B:142:0x041b, B:144:0x041f, B:146:0x0427, B:148:0x042d, B:150:0x0433, B:270:0x0b11, B:271:0x0b1f, B:273:0x0b25, B:277:0x0b39, B:280:0x0b41, B:282:0x0b89, B:285:0x0ba3, B:288:0x0bb9, B:290:0x0bbf, B:293:0x0bc7, B:294:0x0bd7, B:296:0x0bdc, B:151:0x0489, B:153:0x049b, B:155:0x04a1, B:156:0x04e3, B:161:0x0536, B:163:0x0540, B:165:0x056a, B:166:0x059e, B:168:0x05aa, B:170:0x05e5, B:171:0x061f, B:129:0x03b8, B:130:0x03c3, B:175:0x0685, B:177:0x0699, B:179:0x069f, B:181:0x06a8, B:183:0x06b0, B:185:0x06c0, B:189:0x06fd, B:191:0x0708, B:193:0x071a, B:195:0x0740, B:197:0x0744, B:199:0x074a, B:201:0x0752, B:203:0x0758, B:205:0x075e, B:206:0x07a7, B:208:0x07b3, B:210:0x07b9, B:211:0x07f3, B:215:0x0838, B:217:0x0840, B:219:0x086a, B:220:0x0898, B:221:0x08ca, B:187:0x06d8, B:188:0x06eb, B:224:0x08e7, B:226:0x08f6, B:228:0x08fe, B:230:0x090e, B:233:0x0932, B:235:0x093d, B:237:0x0945, B:239:0x0957, B:241:0x097d, B:243:0x0981, B:245:0x0987, B:247:0x0993, B:249:0x0999, B:251:0x099f, B:252:0x09df, B:254:0x09eb, B:256:0x09f1, B:257:0x0a25, B:261:0x0a68, B:263:0x0a70, B:265:0x0a9a, B:266:0x0ac2, B:267:0x0af0, B:231:0x091f, B:303:0x0c5b, B:305:0x0c6a, B:104:0x0291, B:106:0x0297, B:108:0x029d), top: B:318:0x004d }] */
    /* JADX WARN: Code duplicated, block: B:165:0x056a A[Catch: Exception -> 0x0c96, IOException -> 0x0c9b, TryCatch #2 {IOException -> 0x0c9b, Exception -> 0x0c96, blocks: (B:24:0x004d, B:26:0x006b, B:28:0x006e, B:31:0x0082, B:34:0x0094, B:36:0x009c, B:38:0x00a4, B:39:0x00a9, B:40:0x00be, B:43:0x00dc, B:45:0x00e4, B:47:0x00ec, B:49:0x00f4, B:52:0x00ff, B:57:0x011b, B:59:0x0127, B:61:0x012f, B:63:0x0137, B:65:0x013f, B:67:0x0147, B:69:0x014f, B:71:0x0157, B:73:0x015f, B:75:0x0167, B:77:0x016f, B:78:0x01b6, B:80:0x01d8, B:82:0x01dc, B:84:0x01f4, B:86:0x01f9, B:88:0x01fd, B:92:0x021a, B:94:0x0228, B:99:0x0248, B:101:0x0273, B:103:0x0279, B:110:0x02ac, B:111:0x02ca, B:113:0x02d0, B:115:0x0306, B:118:0x032c, B:120:0x0332, B:122:0x033f, B:124:0x0375, B:126:0x037d, B:128:0x03a7, B:134:0x03e6, B:136:0x03f0, B:138:0x03f9, B:140:0x0417, B:142:0x041b, B:144:0x041f, B:146:0x0427, B:148:0x042d, B:150:0x0433, B:270:0x0b11, B:271:0x0b1f, B:273:0x0b25, B:277:0x0b39, B:280:0x0b41, B:282:0x0b89, B:285:0x0ba3, B:288:0x0bb9, B:290:0x0bbf, B:293:0x0bc7, B:294:0x0bd7, B:296:0x0bdc, B:151:0x0489, B:153:0x049b, B:155:0x04a1, B:156:0x04e3, B:161:0x0536, B:163:0x0540, B:165:0x056a, B:166:0x059e, B:168:0x05aa, B:170:0x05e5, B:171:0x061f, B:129:0x03b8, B:130:0x03c3, B:175:0x0685, B:177:0x0699, B:179:0x069f, B:181:0x06a8, B:183:0x06b0, B:185:0x06c0, B:189:0x06fd, B:191:0x0708, B:193:0x071a, B:195:0x0740, B:197:0x0744, B:199:0x074a, B:201:0x0752, B:203:0x0758, B:205:0x075e, B:206:0x07a7, B:208:0x07b3, B:210:0x07b9, B:211:0x07f3, B:215:0x0838, B:217:0x0840, B:219:0x086a, B:220:0x0898, B:221:0x08ca, B:187:0x06d8, B:188:0x06eb, B:224:0x08e7, B:226:0x08f6, B:228:0x08fe, B:230:0x090e, B:233:0x0932, B:235:0x093d, B:237:0x0945, B:239:0x0957, B:241:0x097d, B:243:0x0981, B:245:0x0987, B:247:0x0993, B:249:0x0999, B:251:0x099f, B:252:0x09df, B:254:0x09eb, B:256:0x09f1, B:257:0x0a25, B:261:0x0a68, B:263:0x0a70, B:265:0x0a9a, B:266:0x0ac2, B:267:0x0af0, B:231:0x091f, B:303:0x0c5b, B:305:0x0c6a, B:104:0x0291, B:106:0x0297, B:108:0x029d), top: B:318:0x004d }] */
    /* JADX WARN: Code duplicated, block: B:166:0x059e A[Catch: Exception -> 0x0c96, IOException -> 0x0c9b, TryCatch #2 {IOException -> 0x0c9b, Exception -> 0x0c96, blocks: (B:24:0x004d, B:26:0x006b, B:28:0x006e, B:31:0x0082, B:34:0x0094, B:36:0x009c, B:38:0x00a4, B:39:0x00a9, B:40:0x00be, B:43:0x00dc, B:45:0x00e4, B:47:0x00ec, B:49:0x00f4, B:52:0x00ff, B:57:0x011b, B:59:0x0127, B:61:0x012f, B:63:0x0137, B:65:0x013f, B:67:0x0147, B:69:0x014f, B:71:0x0157, B:73:0x015f, B:75:0x0167, B:77:0x016f, B:78:0x01b6, B:80:0x01d8, B:82:0x01dc, B:84:0x01f4, B:86:0x01f9, B:88:0x01fd, B:92:0x021a, B:94:0x0228, B:99:0x0248, B:101:0x0273, B:103:0x0279, B:110:0x02ac, B:111:0x02ca, B:113:0x02d0, B:115:0x0306, B:118:0x032c, B:120:0x0332, B:122:0x033f, B:124:0x0375, B:126:0x037d, B:128:0x03a7, B:134:0x03e6, B:136:0x03f0, B:138:0x03f9, B:140:0x0417, B:142:0x041b, B:144:0x041f, B:146:0x0427, B:148:0x042d, B:150:0x0433, B:270:0x0b11, B:271:0x0b1f, B:273:0x0b25, B:277:0x0b39, B:280:0x0b41, B:282:0x0b89, B:285:0x0ba3, B:288:0x0bb9, B:290:0x0bbf, B:293:0x0bc7, B:294:0x0bd7, B:296:0x0bdc, B:151:0x0489, B:153:0x049b, B:155:0x04a1, B:156:0x04e3, B:161:0x0536, B:163:0x0540, B:165:0x056a, B:166:0x059e, B:168:0x05aa, B:170:0x05e5, B:171:0x061f, B:129:0x03b8, B:130:0x03c3, B:175:0x0685, B:177:0x0699, B:179:0x069f, B:181:0x06a8, B:183:0x06b0, B:185:0x06c0, B:189:0x06fd, B:191:0x0708, B:193:0x071a, B:195:0x0740, B:197:0x0744, B:199:0x074a, B:201:0x0752, B:203:0x0758, B:205:0x075e, B:206:0x07a7, B:208:0x07b3, B:210:0x07b9, B:211:0x07f3, B:215:0x0838, B:217:0x0840, B:219:0x086a, B:220:0x0898, B:221:0x08ca, B:187:0x06d8, B:188:0x06eb, B:224:0x08e7, B:226:0x08f6, B:228:0x08fe, B:230:0x090e, B:233:0x0932, B:235:0x093d, B:237:0x0945, B:239:0x0957, B:241:0x097d, B:243:0x0981, B:245:0x0987, B:247:0x0993, B:249:0x0999, B:251:0x099f, B:252:0x09df, B:254:0x09eb, B:256:0x09f1, B:257:0x0a25, B:261:0x0a68, B:263:0x0a70, B:265:0x0a9a, B:266:0x0ac2, B:267:0x0af0, B:231:0x091f, B:303:0x0c5b, B:305:0x0c6a, B:104:0x0291, B:106:0x0297, B:108:0x029d), top: B:318:0x004d }] */
    /* JADX WARN: Code duplicated, block: B:168:0x05aa A[Catch: Exception -> 0x0c96, IOException -> 0x0c9b, TryCatch #2 {IOException -> 0x0c9b, Exception -> 0x0c96, blocks: (B:24:0x004d, B:26:0x006b, B:28:0x006e, B:31:0x0082, B:34:0x0094, B:36:0x009c, B:38:0x00a4, B:39:0x00a9, B:40:0x00be, B:43:0x00dc, B:45:0x00e4, B:47:0x00ec, B:49:0x00f4, B:52:0x00ff, B:57:0x011b, B:59:0x0127, B:61:0x012f, B:63:0x0137, B:65:0x013f, B:67:0x0147, B:69:0x014f, B:71:0x0157, B:73:0x015f, B:75:0x0167, B:77:0x016f, B:78:0x01b6, B:80:0x01d8, B:82:0x01dc, B:84:0x01f4, B:86:0x01f9, B:88:0x01fd, B:92:0x021a, B:94:0x0228, B:99:0x0248, B:101:0x0273, B:103:0x0279, B:110:0x02ac, B:111:0x02ca, B:113:0x02d0, B:115:0x0306, B:118:0x032c, B:120:0x0332, B:122:0x033f, B:124:0x0375, B:126:0x037d, B:128:0x03a7, B:134:0x03e6, B:136:0x03f0, B:138:0x03f9, B:140:0x0417, B:142:0x041b, B:144:0x041f, B:146:0x0427, B:148:0x042d, B:150:0x0433, B:270:0x0b11, B:271:0x0b1f, B:273:0x0b25, B:277:0x0b39, B:280:0x0b41, B:282:0x0b89, B:285:0x0ba3, B:288:0x0bb9, B:290:0x0bbf, B:293:0x0bc7, B:294:0x0bd7, B:296:0x0bdc, B:151:0x0489, B:153:0x049b, B:155:0x04a1, B:156:0x04e3, B:161:0x0536, B:163:0x0540, B:165:0x056a, B:166:0x059e, B:168:0x05aa, B:170:0x05e5, B:171:0x061f, B:129:0x03b8, B:130:0x03c3, B:175:0x0685, B:177:0x0699, B:179:0x069f, B:181:0x06a8, B:183:0x06b0, B:185:0x06c0, B:189:0x06fd, B:191:0x0708, B:193:0x071a, B:195:0x0740, B:197:0x0744, B:199:0x074a, B:201:0x0752, B:203:0x0758, B:205:0x075e, B:206:0x07a7, B:208:0x07b3, B:210:0x07b9, B:211:0x07f3, B:215:0x0838, B:217:0x0840, B:219:0x086a, B:220:0x0898, B:221:0x08ca, B:187:0x06d8, B:188:0x06eb, B:224:0x08e7, B:226:0x08f6, B:228:0x08fe, B:230:0x090e, B:233:0x0932, B:235:0x093d, B:237:0x0945, B:239:0x0957, B:241:0x097d, B:243:0x0981, B:245:0x0987, B:247:0x0993, B:249:0x0999, B:251:0x099f, B:252:0x09df, B:254:0x09eb, B:256:0x09f1, B:257:0x0a25, B:261:0x0a68, B:263:0x0a70, B:265:0x0a9a, B:266:0x0ac2, B:267:0x0af0, B:231:0x091f, B:303:0x0c5b, B:305:0x0c6a, B:104:0x0291, B:106:0x0297, B:108:0x029d), top: B:318:0x004d }] */
    /* JADX WARN: Code duplicated, block: B:169:0x05e1  */
    /* JADX WARN: Code duplicated, block: B:170:0x05e5 A[Catch: Exception -> 0x0c96, IOException -> 0x0c9b, TryCatch #2 {IOException -> 0x0c9b, Exception -> 0x0c96, blocks: (B:24:0x004d, B:26:0x006b, B:28:0x006e, B:31:0x0082, B:34:0x0094, B:36:0x009c, B:38:0x00a4, B:39:0x00a9, B:40:0x00be, B:43:0x00dc, B:45:0x00e4, B:47:0x00ec, B:49:0x00f4, B:52:0x00ff, B:57:0x011b, B:59:0x0127, B:61:0x012f, B:63:0x0137, B:65:0x013f, B:67:0x0147, B:69:0x014f, B:71:0x0157, B:73:0x015f, B:75:0x0167, B:77:0x016f, B:78:0x01b6, B:80:0x01d8, B:82:0x01dc, B:84:0x01f4, B:86:0x01f9, B:88:0x01fd, B:92:0x021a, B:94:0x0228, B:99:0x0248, B:101:0x0273, B:103:0x0279, B:110:0x02ac, B:111:0x02ca, B:113:0x02d0, B:115:0x0306, B:118:0x032c, B:120:0x0332, B:122:0x033f, B:124:0x0375, B:126:0x037d, B:128:0x03a7, B:134:0x03e6, B:136:0x03f0, B:138:0x03f9, B:140:0x0417, B:142:0x041b, B:144:0x041f, B:146:0x0427, B:148:0x042d, B:150:0x0433, B:270:0x0b11, B:271:0x0b1f, B:273:0x0b25, B:277:0x0b39, B:280:0x0b41, B:282:0x0b89, B:285:0x0ba3, B:288:0x0bb9, B:290:0x0bbf, B:293:0x0bc7, B:294:0x0bd7, B:296:0x0bdc, B:151:0x0489, B:153:0x049b, B:155:0x04a1, B:156:0x04e3, B:161:0x0536, B:163:0x0540, B:165:0x056a, B:166:0x059e, B:168:0x05aa, B:170:0x05e5, B:171:0x061f, B:129:0x03b8, B:130:0x03c3, B:175:0x0685, B:177:0x0699, B:179:0x069f, B:181:0x06a8, B:183:0x06b0, B:185:0x06c0, B:189:0x06fd, B:191:0x0708, B:193:0x071a, B:195:0x0740, B:197:0x0744, B:199:0x074a, B:201:0x0752, B:203:0x0758, B:205:0x075e, B:206:0x07a7, B:208:0x07b3, B:210:0x07b9, B:211:0x07f3, B:215:0x0838, B:217:0x0840, B:219:0x086a, B:220:0x0898, B:221:0x08ca, B:187:0x06d8, B:188:0x06eb, B:224:0x08e7, B:226:0x08f6, B:228:0x08fe, B:230:0x090e, B:233:0x0932, B:235:0x093d, B:237:0x0945, B:239:0x0957, B:241:0x097d, B:243:0x0981, B:245:0x0987, B:247:0x0993, B:249:0x0999, B:251:0x099f, B:252:0x09df, B:254:0x09eb, B:256:0x09f1, B:257:0x0a25, B:261:0x0a68, B:263:0x0a70, B:265:0x0a9a, B:266:0x0ac2, B:267:0x0af0, B:231:0x091f, B:303:0x0c5b, B:305:0x0c6a, B:104:0x0291, B:106:0x0297, B:108:0x029d), top: B:318:0x004d }] */
    /* JADX WARN: Code duplicated, block: B:171:0x061f A[Catch: Exception -> 0x0c96, IOException -> 0x0c9b, TryCatch #2 {IOException -> 0x0c9b, Exception -> 0x0c96, blocks: (B:24:0x004d, B:26:0x006b, B:28:0x006e, B:31:0x0082, B:34:0x0094, B:36:0x009c, B:38:0x00a4, B:39:0x00a9, B:40:0x00be, B:43:0x00dc, B:45:0x00e4, B:47:0x00ec, B:49:0x00f4, B:52:0x00ff, B:57:0x011b, B:59:0x0127, B:61:0x012f, B:63:0x0137, B:65:0x013f, B:67:0x0147, B:69:0x014f, B:71:0x0157, B:73:0x015f, B:75:0x0167, B:77:0x016f, B:78:0x01b6, B:80:0x01d8, B:82:0x01dc, B:84:0x01f4, B:86:0x01f9, B:88:0x01fd, B:92:0x021a, B:94:0x0228, B:99:0x0248, B:101:0x0273, B:103:0x0279, B:110:0x02ac, B:111:0x02ca, B:113:0x02d0, B:115:0x0306, B:118:0x032c, B:120:0x0332, B:122:0x033f, B:124:0x0375, B:126:0x037d, B:128:0x03a7, B:134:0x03e6, B:136:0x03f0, B:138:0x03f9, B:140:0x0417, B:142:0x041b, B:144:0x041f, B:146:0x0427, B:148:0x042d, B:150:0x0433, B:270:0x0b11, B:271:0x0b1f, B:273:0x0b25, B:277:0x0b39, B:280:0x0b41, B:282:0x0b89, B:285:0x0ba3, B:288:0x0bb9, B:290:0x0bbf, B:293:0x0bc7, B:294:0x0bd7, B:296:0x0bdc, B:151:0x0489, B:153:0x049b, B:155:0x04a1, B:156:0x04e3, B:161:0x0536, B:163:0x0540, B:165:0x056a, B:166:0x059e, B:168:0x05aa, B:170:0x05e5, B:171:0x061f, B:129:0x03b8, B:130:0x03c3, B:175:0x0685, B:177:0x0699, B:179:0x069f, B:181:0x06a8, B:183:0x06b0, B:185:0x06c0, B:189:0x06fd, B:191:0x0708, B:193:0x071a, B:195:0x0740, B:197:0x0744, B:199:0x074a, B:201:0x0752, B:203:0x0758, B:205:0x075e, B:206:0x07a7, B:208:0x07b3, B:210:0x07b9, B:211:0x07f3, B:215:0x0838, B:217:0x0840, B:219:0x086a, B:220:0x0898, B:221:0x08ca, B:187:0x06d8, B:188:0x06eb, B:224:0x08e7, B:226:0x08f6, B:228:0x08fe, B:230:0x090e, B:233:0x0932, B:235:0x093d, B:237:0x0945, B:239:0x0957, B:241:0x097d, B:243:0x0981, B:245:0x0987, B:247:0x0993, B:249:0x0999, B:251:0x099f, B:252:0x09df, B:254:0x09eb, B:256:0x09f1, B:257:0x0a25, B:261:0x0a68, B:263:0x0a70, B:265:0x0a9a, B:266:0x0ac2, B:267:0x0af0, B:231:0x091f, B:303:0x0c5b, B:305:0x0c6a, B:104:0x0291, B:106:0x0297, B:108:0x029d), top: B:318:0x004d }] */
    /* JADX WARN: Instruction removed from duplicated block: B:163:0x0540, please report this as an issue */
    public void loadingSoom(int i, int i2) throws Throwable {
        char c;
        String str;
        String str2;
        String str3;
        int i3;
        boolean z;
        int i4;
        int iIntValue;
        int iIntValue2;
        String[] strArr;
        int i5;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        int i6;
        String str11;
        String str12;
        String str13;
        String str14;
        int i7;
        String str15;
        String str16;
        String str17;
        String str18;
        String str19;
        String str20;
        String str21;
        String str22;
        String str23;
        String str24;
        int i8;
        String str25;
        String str26;
        String str27;
        String str28;
        String str29;
        String str30;
        String[] strArrSplit;
        String str31;
        String str32;
        String str33;
        String str34;
        String str35;
        String str36 = "dis:";
        String str37 = "orso2";
        char c2 = 1;
        this.isNewKatamarasFromExcel = true;
        int i9 = 0;
        if (i <= 50 || i >= 60 || i == 51 || i == 55 || i == 57) {
            this.isNewKatamarasFromExcel = true;
        } else {
            this.isNewKatamarasFromExcel = false;
        }
        if (this.isNewKatamarasFromExcel) {
            if (i == 60) {
                str35 = "katamars/soomKeber/beshara.xls";
            } else if (i == 61) {
                str35 = "katamars/soomKeber/saleb.xls";
            } else {
                str35 = "katamars/soomKeber/" + i + ".xls";
            }
            loadKatamarasFromExcel(str35);
            return;
        }
        try {
            String[] strArrSplit2 = new String(app.decodeFile2(this.activity, "orsozoxi", "katamars/soomkyber.orso")).split("\n");
            String str38 = "";
            String str39 = str38;
            String str40 = str39;
            String str41 = str40;
            String str42 = str41;
            int i10 = 0;
            int iIntValue3 = 0;
            while (i10 < strArrSplit2.length) {
                if (strArrSplit2[i10].equals("")) {
                    c = c2;
                    i3 = i10;
                    str2 = str38;
                    str = str39;
                    str3 = str42;
                } else {
                    c = c2;
                    str = str39;
                    if (strArrSplit2[i10].charAt(i9) != '+' && !strArrSplit2[i10].contains(Marker.ANY_NON_NULL_MARKER)) {
                        if (strArrSplit2[i10].contains(" ")) {
                            strArrSplit2[i10].replace(" ", "");
                        }
                        iIntValue3 = Integer.valueOf(strArrSplit2[i10]).intValue();
                        c = c;
                        str36 = str36;
                        str37 = str37;
                        strArrSplit2 = strArrSplit2;
                        str39 = str;
                    } else {
                        String str43 = " ";
                        String str44 = "type:";
                        str2 = str38;
                        String str45 = "+++";
                        str3 = str42;
                        String str46 = "\\+";
                        i3 = i10;
                        if (strArrSplit2[i10].charAt(0) == '+' || strArrSplit2[i3].equals(Marker.ANY_NON_NULL_MARKER) || strArrSplit2[i3].equals("+++") || strArrSplit2[i3].contains("+++") || strArrSplit2[i3].length() < 2) {
                            if (i3 > 0) {
                                int i11 = i3 - 1;
                                boolean zContains = strArrSplit2[i11].contains("==");
                                str37 = str37;
                                if (zContains == c) {
                                    z = zContains;
                                    this.legendList.add(new Bible("", strArrSplit2[i11].replace("==", "")));
                                } else {
                                    z = zContains;
                                }
                            } else {
                                str37 = str37;
                                z = false;
                            }
                            if (i != iIntValue3 || z) {
                                str36 = str36;
                                strArrSplit2 = strArrSplit2;
                            } else {
                                int iIntValue4 = Integer.valueOf(str2).intValue() - 1;
                                int iIntValue5 = Integer.valueOf(str).intValue() - 1;
                                String str47 = iIntValue4 + Marker.ANY_NON_NULL_MARKER + iIntValue5;
                                if (!str40.equals("") && !str41.equals("")) {
                                    iIntValue2 = Integer.valueOf(str40).intValue() - 1;
                                    iIntValue = Integer.valueOf(str41).intValue() - 1;
                                } else if (str40.equals("") || !str41.equals("")) {
                                    iIntValue = 0;
                                    iIntValue2 = 0;
                                } else {
                                    iIntValue2 = Integer.valueOf(str40).intValue() - 1;
                                    iIntValue = 0;
                                }
                                new ArrayList();
                                loadinmapp(choosebook(iIntValue4), iIntValue4, iIntValue5);
                                Iterator<Map.Entry<String, ArrayList<String>>> it2 = this.levelsMap.entrySet().iterator();
                                String str48 = "";
                                int i12 = iIntValue2;
                                int i13 = 1;
                                int i14 = 0;
                                while (it2.hasNext()) {
                                    Map.Entry<String, ArrayList<String>> next = it2.next();
                                    int i15 = iIntValue4;
                                    String key = next.getKey();
                                    Iterator<Map.Entry<String, ArrayList<String>>> it3 = it2;
                                    int i16 = i13;
                                    System.out.println(str36 + str47 + str36 + key);
                                    if (key.equals(AppEventsConstants.EVENT_PARAM_VALUE_NO)) {
                                        ArrayList<String> value = next.getValue();
                                        int iIntValue6 = Integer.valueOf(str).intValue();
                                        int i17 = i3 + 1;
                                        int i18 = i14;
                                        if (!str40.equals("") && !str41.equals("")) {
                                            i6 = iIntValue;
                                            int i19 = i3;
                                            if (i19 < strArrSplit2.length - 1) {
                                                PrintStream printStream = System.out;
                                                i3 = i19;
                                                StringBuilder sb = new StringBuilder();
                                                sb.append("data");
                                                String str49 = str40;
                                                sb.append(strArrSplit2.length);
                                                sb.append("data2:");
                                                sb.append(i17);
                                                sb.append("xml:");
                                                sb.append(strArrSplit2[i17]);
                                                printStream.println(sb.toString());
                                                String[] strArrSplit3 = strArrSplit2[i17].split(str46);
                                                int i20 = i3 - 3;
                                                if (i20 >= 0) {
                                                    if (strArrSplit2[i20].contains(str45)) {
                                                        i8 = i20;
                                                        str25 = str3;
                                                        strArrSplit2 = strArrSplit2;
                                                        str26 = str2;
                                                        this.legendList.add(new Bible("", typeofslah(str25)));
                                                    } else {
                                                        PrintStream printStream2 = System.out;
                                                        StringBuilder sb2 = new StringBuilder();
                                                        sb2.append("data");
                                                        i8 = i20;
                                                        sb2.append(strArrSplit2[i8]);
                                                        printStream2.println(sb2.toString());
                                                        String[] strArrSplit4 = strArrSplit2[i8].split(str46);
                                                        str25 = str3;
                                                        if (!strArrSplit4[0].equals(str25)) {
                                                            this.legendList.add(new Bible("", typeofslah(str25)));
                                                        } else {
                                                            strArrSplit2 = strArrSplit2;
                                                            str26 = str2;
                                                            strArrSplit4[1].equals(str26);
                                                        }
                                                    }
                                                    if (strArrSplit3[0].equals(str25) || !strArrSplit3[1].equals(str26)) {
                                                        str27 = str26;
                                                        str5 = str44;
                                                        str13 = str43;
                                                        str28 = str49;
                                                        str29 = str45;
                                                        str30 = str25;
                                                        if (i8 < 0) {
                                                            str8 = str30;
                                                            str12 = str46;
                                                            str4 = str29;
                                                            str2 = str27;
                                                            this.legendList.add(new Bible("", typeofslah(str8)));
                                                            List<Bible> list = this.legendList;
                                                            StringBuilder sb3 = new StringBuilder();
                                                            String[] strArr2 = this.books;
                                                            Integer.valueOf(i15).getClass();
                                                            sb3.append(strArr2[i15]);
                                                            sb3.append(str13);
                                                            sb3.append(iIntValue6);
                                                            sb3.append(" : ");
                                                            sb3.append(str41);
                                                            sb3.append(" - ");
                                                            sb3.append(str28);
                                                            list.add(new Bible("", sb3.toString()));
                                                        } else {
                                                            str4 = str29;
                                                            if (!strArrSplit2[i8].contains(str4)) {
                                                                System.out.println("data" + strArrSplit2[i8]);
                                                                str12 = str46;
                                                                strArrSplit = strArrSplit2[i8].split(str12);
                                                                str8 = str30;
                                                                if (!strArrSplit[0].equals(str8)) {
                                                                    List<Bible> list2 = this.legendList;
                                                                    StringBuilder sb4 = new StringBuilder();
                                                                    String[] strArr3 = this.books;
                                                                    Integer.valueOf(i15).getClass();
                                                                    sb4.append(strArr3[i15]);
                                                                    sb4.append(str13);
                                                                    sb4.append(iIntValue6);
                                                                    sb4.append(" : ");
                                                                    sb4.append(str41);
                                                                    sb4.append(" - ");
                                                                    sb4.append(str28);
                                                                    list2.add(new Bible("", sb4.toString()));
                                                                } else if (strArrSplit[1].equals(str27)) {
                                                                    str2 = str27;
                                                                } else {
                                                                    List<Bible> list3 = this.legendList;
                                                                    StringBuilder sb5 = new StringBuilder();
                                                                    str2 = str27;
                                                                    String[] strArr4 = this.books;
                                                                    Integer.valueOf(i15).getClass();
                                                                    sb5.append(strArr4[i15]);
                                                                    sb5.append(str13);
                                                                    sb5.append(iIntValue6);
                                                                    sb5.append(" : ");
                                                                    sb5.append(str41);
                                                                    sb5.append(" - ");
                                                                    sb5.append(str28);
                                                                    list3.add(new Bible("", sb5.toString()));
                                                                }
                                                            } else {
                                                                str8 = str30;
                                                                str12 = str46;
                                                                str2 = str27;
                                                                List<Bible> list4 = this.legendList;
                                                                StringBuilder sb6 = new StringBuilder();
                                                                String[] strArr5 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb6.append(strArr5[i15]);
                                                                sb6.append(str13);
                                                                sb6.append(iIntValue6);
                                                                sb6.append(" : ");
                                                                sb6.append(str41);
                                                                sb6.append(" - ");
                                                                sb6.append(str28);
                                                                list4.add(new Bible("", sb6.toString()));
                                                            }
                                                        }
                                                        str11 = str28;
                                                    } else {
                                                        String str50 = strArrSplit3[1];
                                                        String str51 = strArrSplit3[2];
                                                        System.out.println(str44 + str25);
                                                        if (strArrSplit3.length != 4) {
                                                            str31 = "";
                                                        } else {
                                                            str31 = strArrSplit3[3];
                                                        }
                                                        if (strArrSplit3.length != 5) {
                                                            str32 = "";
                                                        } else {
                                                            str31 = strArrSplit3[3];
                                                            str32 = strArrSplit3[4];
                                                        }
                                                        if (!str31.equals("") && !str32.equals("")) {
                                                            List<Bible> list5 = this.legendList;
                                                            str5 = str44;
                                                            StringBuilder sb7 = new StringBuilder();
                                                            str27 = str26;
                                                            String[] strArr6 = this.books;
                                                            Integer.valueOf(i15).getClass();
                                                            sb7.append(strArr6[i15]);
                                                            str13 = str43;
                                                            sb7.append(str13);
                                                            sb7.append(iIntValue6);
                                                            sb7.append(" : ");
                                                            sb7.append(str41);
                                                            sb7.append(" - ");
                                                            sb7.append(str49);
                                                            str33 = str25;
                                                            sb7.append(" , ");
                                                            sb7.append(str51);
                                                            sb7.append(" : ");
                                                            sb7.append(str32);
                                                            sb7.append(" - ");
                                                            sb7.append(str31);
                                                            list5.add(new Bible("", sb7.toString()));
                                                            str28 = str49;
                                                        } else {
                                                            str27 = str26;
                                                            str5 = str44;
                                                            str13 = str43;
                                                            str28 = str49;
                                                            str33 = str25;
                                                            if (!str31.equals("") && str32.equals("")) {
                                                                List<Bible> list6 = this.legendList;
                                                                StringBuilder sb8 = new StringBuilder();
                                                                String[] strArr7 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb8.append(strArr7[i15]);
                                                                sb8.append(str13);
                                                                sb8.append(iIntValue6);
                                                                sb8.append(" : ");
                                                                sb8.append(str41);
                                                                sb8.append(" - ");
                                                                sb8.append(str28);
                                                                sb8.append(" , ");
                                                                sb8.append(str51);
                                                                sb8.append(" : ");
                                                                sb8.append(str31);
                                                                list6.add(new Bible("", sb8.toString()));
                                                            } else {
                                                                List<Bible> list7 = this.legendList;
                                                                StringBuilder sb9 = new StringBuilder();
                                                                String[] strArr8 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb9.append(strArr8[i15]);
                                                                sb9.append(str13);
                                                                sb9.append(iIntValue6);
                                                                sb9.append(" : ");
                                                                sb9.append(str41);
                                                                sb9.append(" - ");
                                                                sb9.append(str28);
                                                                sb9.append(" , ");
                                                                sb9.append(str51);
                                                                list7.add(new Bible("", sb9.toString()));
                                                            }
                                                        }
                                                        str8 = str33;
                                                        str12 = str46;
                                                        str4 = str45;
                                                    }
                                                    str2 = str27;
                                                    str11 = str28;
                                                } else {
                                                    i8 = i20;
                                                    str25 = str3;
                                                }
                                                str26 = str2;
                                                if (strArrSplit3[0].equals(str25)) {
                                                    str27 = str26;
                                                    str5 = str44;
                                                    str13 = str43;
                                                    str28 = str49;
                                                    str29 = str45;
                                                    str30 = str25;
                                                    if (i8 < 0) {
                                                        str8 = str30;
                                                        str12 = str46;
                                                        str4 = str29;
                                                        str2 = str27;
                                                        this.legendList.add(new Bible("", typeofslah(str8)));
                                                        List<Bible> list8 = this.legendList;
                                                        StringBuilder sb10 = new StringBuilder();
                                                        String[] strArr9 = this.books;
                                                        Integer.valueOf(i15).getClass();
                                                        sb10.append(strArr9[i15]);
                                                        sb10.append(str13);
                                                        sb10.append(iIntValue6);
                                                        sb10.append(" : ");
                                                        sb10.append(str41);
                                                        sb10.append(" - ");
                                                        sb10.append(str28);
                                                        list8.add(new Bible("", sb10.toString()));
                                                    } else {
                                                        str4 = str29;
                                                        if (!strArrSplit2[i8].contains(str4)) {
                                                            System.out.println("data" + strArrSplit2[i8]);
                                                            str12 = str46;
                                                            strArrSplit = strArrSplit2[i8].split(str12);
                                                            str8 = str30;
                                                            if (!strArrSplit[0].equals(str8)) {
                                                                List<Bible> list9 = this.legendList;
                                                                StringBuilder sb11 = new StringBuilder();
                                                                String[] strArr10 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb11.append(strArr10[i15]);
                                                                sb11.append(str13);
                                                                sb11.append(iIntValue6);
                                                                sb11.append(" : ");
                                                                sb11.append(str41);
                                                                sb11.append(" - ");
                                                                sb11.append(str28);
                                                                list9.add(new Bible("", sb11.toString()));
                                                                str2 = str27;
                                                            } else if (strArrSplit[1].equals(str27)) {
                                                                List<Bible> list10 = this.legendList;
                                                                StringBuilder sb12 = new StringBuilder();
                                                                str2 = str27;
                                                                String[] strArr11 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb12.append(strArr11[i15]);
                                                                sb12.append(str13);
                                                                sb12.append(iIntValue6);
                                                                sb12.append(" : ");
                                                                sb12.append(str41);
                                                                sb12.append(" - ");
                                                                sb12.append(str28);
                                                                list10.add(new Bible("", sb12.toString()));
                                                            } else {
                                                                str2 = str27;
                                                            }
                                                        } else {
                                                            str8 = str30;
                                                            str12 = str46;
                                                            str2 = str27;
                                                            List<Bible> list11 = this.legendList;
                                                            StringBuilder sb13 = new StringBuilder();
                                                            String[] strArr12 = this.books;
                                                            Integer.valueOf(i15).getClass();
                                                            sb13.append(strArr12[i15]);
                                                            sb13.append(str13);
                                                            sb13.append(iIntValue6);
                                                            sb13.append(" : ");
                                                            sb13.append(str41);
                                                            sb13.append(" - ");
                                                            sb13.append(str28);
                                                            list11.add(new Bible("", sb13.toString()));
                                                        }
                                                    }
                                                } else {
                                                    str27 = str26;
                                                    str5 = str44;
                                                    str13 = str43;
                                                    str28 = str49;
                                                    str29 = str45;
                                                    str30 = str25;
                                                    if (i8 < 0) {
                                                        str8 = str30;
                                                        str12 = str46;
                                                        str4 = str29;
                                                        str2 = str27;
                                                        this.legendList.add(new Bible("", typeofslah(str8)));
                                                        List<Bible> list12 = this.legendList;
                                                        StringBuilder sb14 = new StringBuilder();
                                                        String[] strArr13 = this.books;
                                                        Integer.valueOf(i15).getClass();
                                                        sb14.append(strArr13[i15]);
                                                        sb14.append(str13);
                                                        sb14.append(iIntValue6);
                                                        sb14.append(" : ");
                                                        sb14.append(str41);
                                                        sb14.append(" - ");
                                                        sb14.append(str28);
                                                        list12.add(new Bible("", sb14.toString()));
                                                    } else {
                                                        str4 = str29;
                                                        if (!strArrSplit2[i8].contains(str4)) {
                                                            System.out.println("data" + strArrSplit2[i8]);
                                                            str12 = str46;
                                                            strArrSplit = strArrSplit2[i8].split(str12);
                                                            str8 = str30;
                                                            if (!strArrSplit[0].equals(str8)) {
                                                                List<Bible> list13 = this.legendList;
                                                                StringBuilder sb15 = new StringBuilder();
                                                                String[] strArr14 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb15.append(strArr14[i15]);
                                                                sb15.append(str13);
                                                                sb15.append(iIntValue6);
                                                                sb15.append(" : ");
                                                                sb15.append(str41);
                                                                sb15.append(" - ");
                                                                sb15.append(str28);
                                                                list13.add(new Bible("", sb15.toString()));
                                                                str2 = str27;
                                                            } else if (strArrSplit[1].equals(str27)) {
                                                                List<Bible> list14 = this.legendList;
                                                                StringBuilder sb16 = new StringBuilder();
                                                                str2 = str27;
                                                                String[] strArr15 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb16.append(strArr15[i15]);
                                                                sb16.append(str13);
                                                                sb16.append(iIntValue6);
                                                                sb16.append(" : ");
                                                                sb16.append(str41);
                                                                sb16.append(" - ");
                                                                sb16.append(str28);
                                                                list14.add(new Bible("", sb16.toString()));
                                                            } else {
                                                                str2 = str27;
                                                            }
                                                        } else {
                                                            str8 = str30;
                                                            str12 = str46;
                                                            str2 = str27;
                                                            List<Bible> list15 = this.legendList;
                                                            StringBuilder sb17 = new StringBuilder();
                                                            String[] strArr16 = this.books;
                                                            Integer.valueOf(i15).getClass();
                                                            sb17.append(strArr16[i15]);
                                                            sb17.append(str13);
                                                            sb17.append(iIntValue6);
                                                            sb17.append(" : ");
                                                            sb17.append(str41);
                                                            sb17.append(" - ");
                                                            sb17.append(str28);
                                                            list15.add(new Bible("", sb17.toString()));
                                                        }
                                                    }
                                                }
                                                str11 = str28;
                                            } else {
                                                i3 = i19;
                                                str4 = str45;
                                                str8 = str3;
                                                strArrSplit2 = strArrSplit2;
                                                str13 = str43;
                                                str5 = str44;
                                                str11 = str40;
                                                str12 = str46;
                                            }
                                            strArr = strArrSplit2;
                                            i7 = 0;
                                            str14 = str41;
                                        } else {
                                            i6 = iIntValue;
                                            str4 = str45;
                                            str5 = str44;
                                            str11 = str40;
                                            str8 = str3;
                                            String[] strArr17 = strArrSplit2;
                                            str12 = str46;
                                            str13 = str43;
                                            if (!str11.equals("") && str41.equals("")) {
                                                strArr17[i17].split(str12);
                                                int i21 = i3 - 3;
                                                if (i21 < 0 || strArr17[i21].contains(str4) || !strArr17[i21].split(str12)[0].equals(str8)) {
                                                    this.legendList.add(new Bible("", typeofslah(str8)));
                                                }
                                                int i22 = i3;
                                                if (i22 < strArr17.length - 2) {
                                                    String[] strArrSplit5 = strArr17[i17].split(str12);
                                                    str14 = str41;
                                                    if (strArrSplit5[0].equals(str8)) {
                                                        String str52 = strArrSplit5[1];
                                                        String str53 = strArrSplit5[2];
                                                        PrintStream printStream3 = System.out;
                                                        i3 = i22;
                                                        StringBuilder sb18 = new StringBuilder();
                                                        strArr = strArr17;
                                                        sb18.append(str5);
                                                        sb18.append(str8);
                                                        printStream3.println(sb18.toString());
                                                        if (strArrSplit5.length != 4) {
                                                            str20 = "";
                                                        } else {
                                                            str20 = strArrSplit5[3];
                                                        }
                                                        if (strArrSplit5.length != 5) {
                                                            str21 = "";
                                                        } else {
                                                            str20 = strArrSplit5[3];
                                                            str21 = strArrSplit5[4];
                                                        }
                                                        if (!str20.equals("") && !str21.equals("")) {
                                                            List<Bible> list16 = this.legendList;
                                                            str5 = str5;
                                                            str23 = str8;
                                                            StringBuilder sb19 = new StringBuilder();
                                                            str22 = str12;
                                                            String[] strArr18 = this.books;
                                                            Integer.valueOf(i15).getClass();
                                                            sb19.append(strArr18[i15]);
                                                            sb19.append(str13);
                                                            sb19.append(iIntValue6);
                                                            sb19.append(" : ");
                                                            sb19.append(str11);
                                                            sb19.append(" , ");
                                                            sb19.append(str53);
                                                            sb19.append(" : ");
                                                            sb19.append(str21);
                                                            sb19.append(" -");
                                                            sb19.append(str20);
                                                            list16.add(new Bible("", sb19.toString()));
                                                        } else {
                                                            str22 = str12;
                                                            str5 = str5;
                                                            str23 = str8;
                                                            if (!str20.equals("") && str21.equals("")) {
                                                                List<Bible> list17 = this.legendList;
                                                                StringBuilder sb20 = new StringBuilder();
                                                                String[] strArr19 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb20.append(strArr19[i15]);
                                                                sb20.append(str13);
                                                                sb20.append(iIntValue6);
                                                                sb20.append(" : ");
                                                                sb20.append(str11);
                                                                sb20.append(" , ");
                                                                sb20.append(str53);
                                                                sb20.append(" : ");
                                                                sb20.append(str20);
                                                                list17.add(new Bible("", sb20.toString()));
                                                            } else {
                                                                List<Bible> list18 = this.legendList;
                                                                StringBuilder sb21 = new StringBuilder();
                                                                String[] strArr20 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb21.append(strArr20[i15]);
                                                                sb21.append(str13);
                                                                sb21.append(iIntValue6);
                                                                sb21.append(" : ");
                                                                sb21.append(str11);
                                                                sb21.append(", ");
                                                                sb21.append(str53);
                                                                list18.add(new Bible("", sb21.toString()));
                                                            }
                                                        }
                                                        str8 = str23;
                                                        str12 = str22;
                                                    } else {
                                                        strArr = strArr17;
                                                        i3 = i22;
                                                        if (i21 < 0) {
                                                            str8 = str8;
                                                            str12 = str12;
                                                            this.legendList.add(new Bible("", typeofslah(str8)));
                                                        } else if (!strArr[i21].contains(str4)) {
                                                            System.out.println("data" + strArr[i21]);
                                                            str12 = str12;
                                                            str8 = str8;
                                                            if (!strArr[i21].split(str12)[0].equals(str8)) {
                                                                List<Bible> list19 = this.legendList;
                                                                StringBuilder sb22 = new StringBuilder();
                                                                String[] strArr21 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb22.append(strArr21[i15]);
                                                                sb22.append(str13);
                                                                sb22.append(iIntValue6);
                                                                sb22.append(" : ");
                                                                sb22.append(str11);
                                                                list19.add(new Bible("", sb22.toString()));
                                                            }
                                                        } else {
                                                            str8 = str8;
                                                            str12 = str12;
                                                            List<Bible> list20 = this.legendList;
                                                            StringBuilder sb23 = new StringBuilder();
                                                            String[] strArr22 = this.books;
                                                            Integer.valueOf(i15).getClass();
                                                            sb23.append(strArr22[i15]);
                                                            sb23.append(str13);
                                                            sb23.append(iIntValue6);
                                                            sb23.append(" : ");
                                                            sb23.append(str11);
                                                            list20.add(new Bible("", sb23.toString()));
                                                        }
                                                    }
                                                } else {
                                                    strArr = strArr17;
                                                    str14 = str41;
                                                    i3 = i22;
                                                }
                                            } else {
                                                str14 = str41;
                                                strArr17[i17].split(str12);
                                                int i23 = i3 - 3;
                                                if (i23 >= 0 && (strArr17[i23].contains(str4) || !strArr17[i23].split(str12)[0].equals(str8))) {
                                                    this.legendList.add(new Bible("", typeofslah(str8)));
                                                }
                                                int i24 = i3;
                                                if (i24 >= strArr17.length - 2 || strArr17[i24].contains(str4)) {
                                                    strArr = strArr17;
                                                    i3 = i24;
                                                } else {
                                                    String[] strArrSplit6 = strArr17[i17].split(str12);
                                                    strArr = strArr17;
                                                    if (strArrSplit6[0].equals(str8)) {
                                                        String str54 = strArrSplit6[1];
                                                        String str55 = strArrSplit6[2];
                                                        PrintStream printStream4 = System.out;
                                                        i3 = i24;
                                                        StringBuilder sb24 = new StringBuilder();
                                                        str11 = str11;
                                                        sb24.append(str5);
                                                        sb24.append(str8);
                                                        printStream4.println(sb24.toString());
                                                        if (strArrSplit6.length != 4) {
                                                            str15 = "";
                                                        } else {
                                                            str15 = strArrSplit6[3];
                                                        }
                                                        String str56 = str15;
                                                        if (strArrSplit6.length != 5) {
                                                            str16 = "";
                                                            str17 = str56;
                                                        } else {
                                                            str17 = strArrSplit6[3];
                                                            str16 = strArrSplit6[4];
                                                        }
                                                        if (!str17.equals("") && !str16.equals("")) {
                                                            List<Bible> list21 = this.legendList;
                                                            str5 = str5;
                                                            str19 = str8;
                                                            StringBuilder sb25 = new StringBuilder();
                                                            str18 = str12;
                                                            String[] strArr23 = this.books;
                                                            Integer.valueOf(i15).getClass();
                                                            sb25.append(strArr23[i15]);
                                                            sb25.append(str13);
                                                            sb25.append(iIntValue6);
                                                            sb25.append(" , ");
                                                            sb25.append(str55);
                                                            sb25.append(" : ");
                                                            sb25.append(str16);
                                                            sb25.append(" - ");
                                                            sb25.append(str17);
                                                            list21.add(new Bible("", sb25.toString()));
                                                        } else {
                                                            str18 = str12;
                                                            str19 = str8;
                                                            str5 = str5;
                                                            if (!str17.equals("") && str16.equals("")) {
                                                                List<Bible> list22 = this.legendList;
                                                                StringBuilder sb26 = new StringBuilder();
                                                                String[] strArr24 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb26.append(strArr24[i15]);
                                                                sb26.append(str13);
                                                                sb26.append(iIntValue6);
                                                                sb26.append(" , ");
                                                                sb26.append(str55);
                                                                sb26.append(" : ");
                                                                sb26.append(str17);
                                                                list22.add(new Bible("", sb26.toString()));
                                                            } else {
                                                                List<Bible> list23 = this.legendList;
                                                                StringBuilder sb27 = new StringBuilder();
                                                                String[] strArr25 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb27.append(strArr25[i15]);
                                                                sb27.append(str13);
                                                                sb27.append(iIntValue6);
                                                                sb27.append(" , ");
                                                                sb27.append(str55);
                                                                list23.add(new Bible("", sb27.toString()));
                                                            }
                                                        }
                                                        str8 = str19;
                                                        str12 = str18;
                                                        i7 = 0;
                                                    } else {
                                                        str11 = str11;
                                                        i3 = i24;
                                                        if (i23 < 0) {
                                                            str8 = str8;
                                                            str12 = str12;
                                                            i7 = 0;
                                                            this.legendList.add(new Bible("", typeofslah(str8)));
                                                        } else if (!strArr[i23].contains(str4)) {
                                                            System.out.println("data" + strArr[i23]);
                                                            str12 = str12;
                                                            i7 = 0;
                                                            str8 = str8;
                                                            if (!strArr[i23].split(str12)[0].equals(str8)) {
                                                                List<Bible> list24 = this.legendList;
                                                                StringBuilder sb28 = new StringBuilder();
                                                                String[] strArr26 = this.books;
                                                                Integer.valueOf(i15).getClass();
                                                                sb28.append(strArr26[i15]);
                                                                sb28.append(str13);
                                                                sb28.append(iIntValue6);
                                                                list24.add(new Bible("", sb28.toString()));
                                                            }
                                                        } else {
                                                            str8 = str8;
                                                            str12 = str12;
                                                            i7 = 0;
                                                            List<Bible> list25 = this.legendList;
                                                            StringBuilder sb29 = new StringBuilder();
                                                            String[] strArr27 = this.books;
                                                            Integer.valueOf(i15).getClass();
                                                            sb29.append(strArr27[i15]);
                                                            sb29.append(str13);
                                                            sb29.append(iIntValue6);
                                                            list25.add(new Bible("", sb29.toString()));
                                                        }
                                                    }
                                                }
                                            }
                                            i7 = 0;
                                        }
                                        Iterator<String> it4 = value.iterator();
                                        int i25 = i7;
                                        int i26 = i12;
                                        String str57 = str48;
                                        i13 = i16;
                                        i14 = i18;
                                        while (it4.hasNext()) {
                                            String next2 = it4.next();
                                            String str58 = str11;
                                            Iterator<String> it5 = it4;
                                            if (str58.equals("")) {
                                                str24 = str14;
                                            } else {
                                                str24 = str14;
                                                if (!str24.equals("")) {
                                                    if (i25 >= i26) {
                                                        System.out.println("frommmm:-" + i26);
                                                        System.out.println("frommmm:-" + i26);
                                                        String str59 = str57 + next2 + "<br>";
                                                        i6 = i6;
                                                        if (i26 <= i6) {
                                                            i26++;
                                                            this.legendList.add(new Bible(String.valueOf(i26), next2));
                                                        }
                                                        str57 = str59;
                                                    } else {
                                                        i6 = i6;
                                                    }
                                                    i25++;
                                                }
                                                i6 = i6;
                                                str11 = str58;
                                                str14 = str24;
                                                it4 = it5;
                                                str13 = str13;
                                                str12 = str12;
                                            }
                                            if (str58.equals("") || !str24.equals("")) {
                                                str57 = str57 + next2 + "<br>";
                                                this.legendList.add(new Bible(String.valueOf(i13), next2));
                                                i13++;
                                            } else {
                                                if (i26 == i14) {
                                                    this.legendList.add(new Bible(String.valueOf(i26 + 1), next2));
                                                }
                                                i14++;
                                            }
                                            i25 = i25;
                                            i6 = i6;
                                            str11 = str58;
                                            str14 = str24;
                                            it4 = it5;
                                            str13 = str13;
                                            str12 = str12;
                                        }
                                        str6 = str12;
                                        str7 = str13;
                                        str9 = str14;
                                        i5 = i6;
                                        str10 = str11;
                                        i12 = i26;
                                        str48 = str57;
                                    } else {
                                        strArr = strArrSplit2;
                                        i5 = iIntValue;
                                        str4 = str45;
                                        str5 = str44;
                                        str6 = str46;
                                        str7 = str43;
                                        str8 = str3;
                                        str9 = str41;
                                        str10 = str40;
                                        i13 = i16;
                                    }
                                    str3 = str8;
                                    str40 = str10;
                                    str41 = str9;
                                    it2 = it3;
                                    str36 = str36;
                                    str43 = str7;
                                    str47 = str47;
                                    strArrSplit2 = strArr;
                                    str44 = str5;
                                    str46 = str6;
                                    str45 = str4;
                                    iIntValue = i5;
                                    iIntValue4 = i15;
                                }
                                str36 = str36;
                                strArrSplit2 = strArrSplit2;
                            }
                            String str60 = str45;
                            String str61 = str41;
                            String str62 = str3;
                            i4 = 0;
                            String str63 = str40;
                            if (strArrSplit2[i3].equals(str60) || strArrSplit2[i3].contains(str60)) {
                                str39 = "";
                                str40 = str39;
                                str41 = str40;
                                str2 = str41;
                                iIntValue3 = 0;
                            } else {
                                str40 = str63;
                                str41 = str61;
                                str39 = str;
                                iIntValue3 = iIntValue3;
                            }
                            str42 = str62;
                            str38 = str2;
                            i10 = i3;
                            c = 1;
                        } else {
                            if (!strArrSplit2[i3].contains("==")) {
                                String[] strArrSplit7 = strArrSplit2[i3].split("\\+");
                                str42 = strArrSplit7[0];
                                if (i == iIntValue3 && (str42.equals("Mm") || str42.equals("MM") || str42.equals("mm") || str42.equals(DateFormat.MINUTE) || str42.equals(DateFormat.NUM_MONTH) || str42.contains("Mb") || str42.contains("mb") || str42.contains("Ma") || str42.contains("ma"))) {
                                    Log.d(str37, "inside" + str42);
                                    Log.d(str37, "soomday" + i + " day=" + iIntValue3);
                                    loadmazmor(strArrSplit2[i3], 0);
                                    i10 = i3 + 1;
                                    c = c;
                                    str36 = str36;
                                    str37 = str37;
                                    strArrSplit2 = strArrSplit2;
                                    str39 = str;
                                    str38 = str2;
                                } else {
                                    str42 = strArrSplit7[0];
                                    System.out.println("day:" + strArrSplit2[i3]);
                                    str38 = strArrSplit7[c];
                                    if (strArrSplit7.length <= 2) {
                                        str34 = "";
                                    } else {
                                        str34 = strArrSplit7[2];
                                    }
                                    System.out.println("type:" + str42);
                                    if (strArrSplit7.length != 4) {
                                        str40 = "";
                                    } else {
                                        str40 = strArrSplit7[3];
                                    }
                                    if (strArrSplit7.length != 5) {
                                        str41 = "";
                                    } else {
                                        str40 = strArrSplit7[3];
                                        str41 = strArrSplit7[4];
                                    }
                                    str39 = str34;
                                }
                            }
                            i10 = i3;
                        }
                        i10++;
                        i9 = i4;
                        str37 = str37;
                        str36 = str36;
                        c2 = c;
                        strArrSplit2 = strArrSplit2;
                    }
                    i4 = 0;
                    i10++;
                    i9 = i4;
                    str37 = str37;
                    str36 = str36;
                    c2 = c;
                    strArrSplit2 = strArrSplit2;
                }
                c = c;
                str36 = str36;
                str37 = str37;
                strArrSplit2 = strArrSplit2;
                str39 = str;
                str38 = str2;
                str42 = str3;
                i10 = i3;
                i4 = 0;
                i10++;
                i9 = i4;
                str37 = str37;
                str36 = str36;
                c2 = c;
                strArrSplit2 = strArrSplit2;
            }
        } catch (IOException e) {
            e.printStackTrace();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        getDynamicData();
    }

    public void loading7maseen(int i, int i2) {
        this.isNewKatamarasFromExcel = true;
        this.isReadSoomKeber = true;
        loadKatamarasFromExcel("katamars/Katamaras7maseen/" + i + ".xls");
    }

    private void loadmazmor(String str, int i) {
        String str2;
        String str3 = str.split("\\+")[0];
        try {
            if (i == 0) {
                str2 = new String(app.decodeFile2(this.activity, "orsozoxi", "katamars/mzamerSoom.orso"));
            } else {
                str2 = new String(app.decodeFile2(this.activity, "orsozoxi", "katamars/mzamer7maseen.orso"));
            }
            String[] strArrSplit = str2.split("\n");
            str.split("\\+");
            boolean z = false;
            for (int i2 = 0; i2 < strArrSplit.length; i2++) {
                if (strArrSplit[i2].toLowerCase().equals(str.toLowerCase())) {
                    Log.d("orso2", "line" + str);
                    Log.d("orso2", "xml" + strArrSplit[i2]);
                    z = true;
                } else if (!z || !strArrSplit[i2].contains("@") || strArrSplit[i2].contains("@@")) {
                    if (strArrSplit[i2].contains("@@") || strArrSplit[i2].equals("@")) {
                        z = false;
                    } else if (z) {
                        this.legendList.add(new Bible("", strArrSplit[i2]));
                    }
                } else {
                    this.legendList.add(new Bible("", typeofslah(str3)));
                    this.legendList.add(new Bible("", strArrSplit[i2].replace("@", "")));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    public String choosebook(int i) {
        if (i == 0) {
            return "arabbible0";
        }
        if (i == 1) {
            return "arabbible1";
        }
        if (i == 2) {
            return "arabbible2";
        }
        if (i == 3) {
            return "arabbible3";
        }
        if (i == 4) {
            return "arabbible4";
        }
        if (i == 5) {
            return "arabbible5";
        }
        if (i == 6) {
            return "arabbible6";
        }
        if (i == 7) {
            return "arabbible7";
        }
        if (i == 8) {
            return "arabbible8";
        }
        if (i == 9) {
            return "arabbible9";
        }
        if (i == 10) {
            return "arabbible10";
        }
        if (i == 11) {
            return "arabbible11";
        }
        if (i == 12) {
            return "arabbible12";
        }
        if (i == 13) {
            return "arabbible13";
        }
        if (i == 14) {
            return "arabbible14";
        }
        if (i == 15) {
            return "arabbible15";
        }
        if (i == 16) {
            return "arabbible16";
        }
        if (i == 17) {
            return "arabbible17";
        }
        if (i == 18) {
            return "arabbible18";
        }
        if (i == 19) {
            return "arabbible19";
        }
        if (i == 20) {
            return "arabbible20";
        }
        if (i == 21) {
            return "arabbible21";
        }
        if (i == 22) {
            return "arabbible22";
        }
        if (i == 23) {
            return "arabbible23";
        }
        if (i == 24) {
            return "arabbible24";
        }
        if (i == 25) {
            return "arabbible25";
        }
        if (i == 26) {
            return "arabbible26";
        }
        if (i == 27) {
            return "arabbible27";
        }
        if (i == 28) {
            return "arabbible28";
        }
        if (i == 29) {
            return "arabbible29";
        }
        if (i == 30) {
            return "arabbible30";
        }
        if (i == 31) {
            return "arabbible31";
        }
        if (i == 32) {
            return "arabbible32";
        }
        if (i == 33) {
            return "arabbible33";
        }
        if (i == 34) {
            return "arabbible34";
        }
        if (i == 35) {
            return "arabbible35";
        }
        if (i == 36) {
            return "arabbible36";
        }
        if (i == 37) {
            return "arabbible37";
        }
        if (i == 38) {
            return "arabbible38";
        }
        if (i == 39) {
            return "arabbible39";
        }
        if (i == 40) {
            return "arabbible40";
        }
        if (i == 41) {
            return "arabbible41";
        }
        if (i == 42) {
            return "arabbible42";
        }
        if (i == 43) {
            return "arabbible43";
        }
        if (i == 44) {
            return "arabbible44";
        }
        if (i == 45) {
            return "arabbible45";
        }
        if (i == 46) {
            return "arabbible46";
        }
        if (i == 47) {
            return "arabbible47";
        }
        if (i == 48) {
            return "arabbible48";
        }
        if (i == 49) {
            return "arabbible49";
        }
        if (i == 50) {
            return "arabbible50";
        }
        if (i == 51) {
            return "arabbible51";
        }
        if (i == 52) {
            return "arabbible52";
        }
        if (i == 53) {
            return "arabbible53";
        }
        if (i == 54) {
            return "arabbible54";
        }
        if (i == 55) {
            return "arabbible55";
        }
        if (i == 56) {
            return "arabbible56";
        }
        if (i == 57) {
            return "arabbible57";
        }
        if (i == 58) {
            return "arabbible58";
        }
        if (i == 59) {
            return "arabbible59";
        }
        if (i == 60) {
            return "arabbible60";
        }
        if (i == 61) {
            return "arabbible61";
        }
        if (i == 62) {
            return "arabbible62";
        }
        if (i == 63) {
            return "arabbible63";
        }
        if (i == 64) {
            return "arabbible64";
        }
        if (i == 65) {
            return "arabbible65";
        }
        if (i == 66) {
            return "arabbible66";
        }
        if (i == 67) {
            return "arabbible67";
        }
        if (i == 68) {
            return "arabbible68";
        }
        if (i == 69) {
            return "arabbible69";
        }
        if (i == 70) {
            return "arabbible70";
        }
        if (i == 71) {
            return "arabbible71";
        }
        if (i == 72) {
            return "arabbible72";
        }
        return "";
    }

    public void loadinmapp(String str, int i, int i2) throws Throwable {
        System.out.println("beshooooooooo" + str);
        this.levelsMap.clear();
        this.levels.clear();
        this.levelsMap = new HashMap<>();
        this.levels = new ArrayList<>();
        String[] strArrUpdatelistOld = updatelistOld(i, i2);
        for (String str2 : strArrUpdatelistOld) {
            this.levels.add(str2);
        }
        this.levelsMap.put(AppEventsConstants.EVENT_PARAM_VALUE_NO, new ArrayList<>(this.levels));
        this.levels.clear();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v11, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v12, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v13, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v14, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v15, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v16, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v17, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v18, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v19, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v20, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v21, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v22, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v23, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v24, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v25, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v26, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v27, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v28, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v29, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v30, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v31, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v36, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v6, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v7, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v8, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r0v9, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v149, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v50, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v51, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v52, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v53, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v54, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v55, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v56, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v57, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v58, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v59, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v60, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v61, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v62, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v63, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v64, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v65, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v66, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v67, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v68, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v69, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v70, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v71, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v72, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v73, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v74, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v75, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v76, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v77, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v78, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v79, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v80, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v81, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v82, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v83, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v84, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v85, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v86, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v87, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v88, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v89, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v90, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v91, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v92, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v93, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r3v40, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r77v0 */
    /* JADX WARN: Type inference failed for: r77v1 */
    /* JADX WARN: Type inference failed for: r77v2, types: [java.io.InputStream] */
    public String[] updatelistOld(int i, int i2) throws Throwable {
        InputStream inputStreamOpen;
        AssetManager assets = this.activity.getAssets();
        ?? r1 = i2 + 1;
        ?? r77 = 0;
        try {
            String str = "";
            try {
                if (i == 0) {
                    str = "mybible/old/01-Takwen/" + r1 + ".txt";
                } else if (i == 1) {
                    str = "mybible/old/02-Khrog/" + r1 + ".txt";
                } else if (i == 2) {
                    str = "mybible/old/03-Laween/" + r1 + ".txt";
                } else if (i == 3) {
                    str = "mybible/old/04-Addad/" + r1 + ".txt";
                } else if (i == 4) {
                    str = "mybible/old/05-Tasnya/" + r1 + ".txt";
                } else if (i == 5) {
                    str = "mybible/old/06-Yasho3/" + r1 + ".txt";
                } else if (i == 6) {
                    str = "mybible/old/07-Kodah/" + r1 + ".txt";
                } else if (i == 7) {
                    str = "mybible/old/08-Ra3os/" + r1 + ".txt";
                } else if (i == 8) {
                    str = "mybible/old/09-Samuel1/" + r1 + ".txt";
                } else if (i == 9) {
                    str = "mybible/old/10-Samuel2/" + r1 + ".txt";
                } else if (i == 10) {
                    str = "mybible/old/11-Mlokk1/" + r1 + ".txt";
                } else if (i == 11) {
                    str = "mybible/old/12-Mlokk2/" + r1 + ".txt";
                } else if (i == 12) {
                    str = "mybible/old/13-AkhbarAyam1/" + r1 + ".txt";
                } else if (i == 13) {
                    str = "mybible/old/14-AkhbarAyam2/" + r1 + ".txt";
                } else if (i == 14) {
                    str = "mybible/old/15-Ezra/" + r1 + ".txt";
                } else if (i == 15) {
                    str = "mybible/old/16-Na7amya/" + r1 + ".txt";
                } else if (i == 16) {
                    str = "mybible/old/17-Tobya/" + r1 + ".txt";
                } else if (i == 17) {
                    str = "mybible/old/18-Yahodet/" + r1 + ".txt";
                } else if (i == 18) {
                    str = "mybible/old/19-Aster/" + r1 + ".txt";
                } else if (i == 19) {
                    str = "mybible/old/20-Ayob/" + r1 + ".txt";
                } else if (i == 20) {
                    str = "mybible/old/21-Psalms/" + r1 + ".txt";
                } else if (i == 21) {
                    str = "mybible/old/22-Amsal/" + r1 + ".txt";
                } else if (i == 22) {
                    str = "mybible/old/23-Gam3a/" + r1 + ".txt";
                } else if (i == 23) {
                    str = "mybible/old/24-NashedElAnshad/" + r1 + ".txt";
                } else if (i == 24) {
                    str = "mybible/old/25-7ekma/" + r1 + ".txt";
                } else if (i == 25) {
                    str = "mybible/old/26-Yasho3EbnSira5/" + r1 + ".txt";
                } else if (i == 26) {
                    str = "mybible/old/27-Ash3ya/" + r1 + ".txt";
                } else if (i == 27) {
                    str = "mybible/old/28-Armya/" + r1 + ".txt";
                } else if (i == 28) {
                    str = "mybible/old/29-MarasyArmya/" + r1 + ".txt";
                } else if (i == 29) {
                    str = "mybible/old/30-Baroo5/" + r1 + ".txt";
                } else if (i == 30) {
                    str = "mybible/old/31-Ezkial/" + r1 + ".txt";
                } else if (i == 31) {
                    str = "mybible/old/32-Daniel/" + r1 + ".txt";
                } else if (i == 32) {
                    str = "mybible/old/33-Hosa3/" + r1 + ".txt";
                } else if (i == 33) {
                    str = "mybible/old/34-Uoyel/" + r1 + ".txt";
                } else if (i == 34) {
                    str = "mybible/old/35-Amous/" + r1 + ".txt";
                } else if (i == 35) {
                    str = "mybible/old/36-Obadiah/" + r1 + ".txt";
                } else if (i == 36) {
                    str = "mybible/old/37-Younan/" + r1 + ".txt";
                } else if (i == 37) {
                    str = "mybible/old/38-Mikha/" + r1 + ".txt";
                } else if (i == 38) {
                    str = "mybible/old/39-Na7oum/" + r1 + ".txt";
                } else if (i == 39) {
                    str = "mybible/old/40-Habakouk/" + r1 + ".txt";
                } else if (i == 40) {
                    str = "mybible/old/41-Saphnia/" + r1 + ".txt";
                } else if (i == 41) {
                    str = "mybible/old/42-Heggi/" + r1 + ".txt";
                } else if (i == 42) {
                    str = "mybible/old/43-Zakaria/" + r1 + ".txt";
                } else if (i == 43) {
                    str = "mybible/old/44-Malakhy/" + r1 + ".txt";
                } else if (i == 44) {
                    str = "mybible/old/45-Makabyeen1/" + r1 + ".txt";
                } else if (i == 45) {
                    str = "mybible/old/46-Makabyeen2/" + r1 + ".txt";
                }
                if (i == 46) {
                    str = "mybible/new/47-Matta/" + r1 + ".txt";
                } else if (i == 47) {
                    str = "mybible/new/48-Morkos/" + r1 + ".txt";
                } else if (i == 48) {
                    str = "mybible/new/49-Loka/" + r1 + ".txt";
                } else if (i == 49) {
                    str = "mybible/new/50-Yo7ana/" + r1 + ".txt";
                } else if (i == 50) {
                    str = "mybible/new/51-A3mal/" + r1 + ".txt";
                } else if (i == 51) {
                    str = "mybible/new/52-Romia/" + r1 + ".txt";
                } else if (i == 52) {
                    str = "mybible/new/53-Koronsos1/" + r1 + ".txt";
                } else if (i == 53) {
                    str = "mybible/new/54-Koronsos2/" + r1 + ".txt";
                } else if (i == 54) {
                    str = "mybible/new/55-Ghalatia/" + r1 + ".txt";
                } else if (i == 55) {
                    str = "mybible/new/56-Afasos/" + r1 + ".txt";
                } else if (i == 56) {
                    str = "mybible/new/57-Philipy/" + r1 + ".txt";
                } else if (i == 57) {
                    str = "mybible/new/58-Kolosy/" + r1 + ".txt";
                } else if (i == 58) {
                    str = "mybible/new/59-Tsaloneky1/" + r1 + ".txt";
                } else if (i == 59) {
                    str = "mybible/new/60-Tsaloneky2/" + r1 + ".txt";
                } else if (i == 60) {
                    str = "mybible/new/61-Timosawes1/" + r1 + ".txt";
                } else if (i == 61) {
                    str = "mybible/new/62-Timosawes2/" + r1 + ".txt";
                } else if (i == 62) {
                    str = "mybible/new/63-Titues/" + r1 + ".txt";
                } else if (i == 63) {
                    str = "mybible/new/64-Philimon/" + r1 + ".txt";
                } else if (i == 64) {
                    str = "mybible/new/65-Abranyen/" + r1 + ".txt";
                } else if (i == 65) {
                    str = "mybible/new/66-Yaquob/" + r1 + ".txt";
                } else if (i == 66) {
                    str = "mybible/new/67-Botros1/" + r1 + ".txt";
                } else if (i == 67) {
                    str = "mybible/new/68-Botros2/" + r1 + ".txt";
                } else if (i == 68) {
                    str = "mybible/new/69-You7ana1/" + r1 + ".txt";
                } else if (i == 69) {
                    str = "mybible/new/70-You7ana2/" + r1 + ".txt";
                } else if (i == 70) {
                    str = "mybible/new/71-You7ana3/" + r1 + ".txt";
                } else if (i == 71) {
                    str = "mybible/new/72-Yahouza/" + r1 + ".txt";
                } else if (i == 72) {
                    str = "mybible/new/73-RoyaYou7ana/" + r1 + ".txt";
                }
                inputStreamOpen = assets.open(str);
                try {
                    String[] strArrSplit = loadTextFile(inputStreamOpen).split("\n");
                    if (inputStreamOpen != null) {
                        try {
                            inputStreamOpen.close();
                        } catch (IOException unused) {
                        }
                    }
                    return strArrSplit;
                } catch (IOException e) {
                    e = e;
                    e.printStackTrace();
                    if (inputStreamOpen != null) {
                        try {
                            inputStreamOpen.close();
                        } catch (IOException unused2) {
                        }
                    }
                    return null;
                }
            } catch (IOException e2) {
                e = e2;
                inputStreamOpen = null;
            } catch (Throwable th) {
                th = th;
                if (r77 != 0) {
                    try {
                        r77.close();
                    } catch (IOException unused3) {
                    }
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            r77 = r1;
        }
    }

    public String loadTextFile(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[4096];
        while (true) {
            int i = inputStream.read(bArr);
            if (i > 0) {
                byteArrayOutputStream.write(bArr, 0, i);
            } else {
                return new String(byteArrayOutputStream.toByteArray(), InternalZipConstants.CHARSET_UTF8);
            }
        }
    }

    public String typeofslah(String str) {
        if (str.equals("ma") || str.equals("Ma")) {
            return this.ma;
        }
        if (str.equals("ba") || str.equals("Ba")) {
            return this.ba;
        }
        if (str.equals("mb") || str.equals("Mb")) {
            return this.mb;
        }
        if (str.equals("bb") || str.equals("Bb")) {
            return this.bb;
        }
        if (str.equals("bo") || str.equals("Bo")) {
            return this.bo;
        }
        if (str.equals("ka") || str.equals("Ka")) {
            return this.ka;
        }
        if (str.equals("ba") || str.equals("Ba")) {
            return this.ba;
        }
        if (str.equals("ab") || str.equals("Ab")) {
            return this.ab;
        }
        if (str.equals(DateFormat.MINUTE) || str.equals(DateFormat.NUM_MONTH)) {
            return this.m;
        }
        if (str.equals("Mm") || str.equals("mm")) {
            return this.mm;
        }
        if (str.equals("b") || str.equals("B")) {
            return this.b;
        }
        if (str.equals("n") || str.equals("N")) {
            return this.n;
        }
        return "";
    }

    private void namekiahEidName(int i, String str) {
        if (str.equals("Sat")) {
            this.eidName = "kiak_sat_" + i;
        } else if (str.equals("Sun")) {
            this.eidName = "kiak_sun_" + i;
        } else {
            this.eidName = "kiak_ayam_" + i;
        }
    }

    void resetFortTestinfBakerOnly() {
        this.ma = this.activity.getString(R.string.t_mzmor_ashya);
        this.ba = this.activity.getString(R.string.t_engel_ashya);
        this.mb = this.activity.getString(R.string.t_mzmor_baker);
        this.bb = this.activity.getString(R.string.t_engel_baker);
        this.bo = this.activity.getString(R.string.t_boules);
        this.ka = this.activity.getString(R.string.t_kathlekon);
        this.ab = this.activity.getString(R.string.t_apraksis);
        this.m = this.activity.getString(R.string.t_mzmor_engel);
        this.mm = this.activity.getString(R.string.t_mzmor_night);
        this.b = this.activity.getString(R.string.t_the_bible);
        this.n = this.activity.getString(R.string.t_predictions);
        this.legendList = new ArrayList();
        this.activity = this.activity;
        this.ashyaData = new ArrayList<>();
        this.bakrData = new ArrayList<>();
        this.nabwoatData = new ArrayList<>();
        this.bolesData = new ArrayList<>();
        this.kaselikonData = new ArrayList<>();
        this.abraksisData = new ArrayList<>();
        this.sanksarData = new ArrayList<>();
        this.engelKodasData = new ArrayList<>();
        this.mzmorNightData = new ArrayList<>();
        this.engelBaker = new ArrayList<>();
        this.mzmorBaker = new ArrayList<>();
        this.engelAshya = new ArrayList<>();
        this.mzmorAshya = new ArrayList<>();
        this.engelKodaswithoutMzmor = new ArrayList<>();
        this.mzmorKodas = new ArrayList<>();
        this.levelsMap = new HashMap<>();
        this.levels = new ArrayList<>();
    }
}
