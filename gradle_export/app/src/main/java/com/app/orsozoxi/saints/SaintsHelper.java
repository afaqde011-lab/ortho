package com.app.orsozoxi.saints;

import android.app.Activity;
import android.os.Build;
import android.text.TextUtils;
import com.app.orsozoxi.KholgayBeans.kholagyIndexItem;
import com.app.orsozoxi.KholgayBeans.kholagyItem;
import com.app.orsozoxi.Others.SavePrefs;
import com.app.orsozoxi.app;
import com.ibm.icu.impl.locale.LanguageTag;
import com.ibm.icu.util.CopticCalendar;
import java.util.ArrayList;
import java.util.Iterator;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.poifs.filesystem.POIFSFileSystem;
import org.apache.poi.ss.usermodel.Row;

/* JADX INFO: loaded from: classes3.dex */
public class SaintsHelper {
    public static int ARBA_NAQOS = 2;
    public static int EPSALYAT = 6;
    public static int HTENYAT = 3;
    public static int MDYAH = 5;
    public static int MRAD_APRAKSIS = 4;
    public static int MRAD_ENGIL = 7;
    public static int ZOXOLOGY = 1;
    public static int ZOXOLOGY_SUB_APSALMODY_SANAWY = 10;
    public static int ZOXOLOGY_SUB_ASHYA = 12;
    public static int ZOXOLOGY_SUB_BAKER = 11;

    public static void saveFavoriteSaints(Activity activity, ArrayList<SaintsCurrentSelections> arrayList) {
        ArrayList<NewSaints> arrayList2 = new ArrayList<>();
        for (int i = 0; i < arrayList.size(); i++) {
            if (arrayList.get(i).isZoxologyAdded() || arrayList.get(i).isArbaNaqosAdded()) {
                NewSaints newSaints = new NewSaints();
                newSaints.setSaintId(arrayList.get(i).getSaintId());
                newSaints.setSaintName(arrayList.get(i).getSaintName());
                newSaints.setZoxologyAdded(arrayList.get(i).isZoxologyAdded());
                newSaints.setArbaNaqosAdded(arrayList.get(i).isArbaNaqosAdded());
                arrayList2.add(newSaints);
            }
        }
        SavePrefs savePrefs = new SavePrefs(activity, (Class<?>) NewSaintPrefs.class);
        NewSaintPrefs newSaintPrefs = new NewSaintPrefs();
        newSaintPrefs.setSaintsList(arrayList2);
        savePrefs.save(newSaintPrefs);
    }

    private static ArrayList<NewSaints> loadFavoriteSaints(Activity activity) {
        NewSaintPrefs newSaintPrefs = (NewSaintPrefs) new SavePrefs(activity, (Class<?>) NewSaintPrefs.class).load();
        if (newSaintPrefs != null && newSaintPrefs.getSaintsList() != null) {
            return newSaintPrefs.getSaintsList();
        }
        return new ArrayList<>();
    }

    public static ArrayList<SaintsCurrentSelections> readSaintsSheetAndReturnSaintsSelectionsList(Activity activity, String str) {
        String strDecodeText;
        ArrayList<SaintsCurrentSelections> arrayList = new ArrayList<>();
        ArrayList<NewSaints> arrayListLoadFavoriteSaints = loadFavoriteSaints(activity);
        try {
            HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(activity.getAssets().open(str))).getSheetAt(0);
            new kholagyItem();
            new kholagyIndexItem();
            Iterator<Row> itRowIterator = sheetAt.rowIterator();
            if (itRowIterator.hasNext()) {
                itRowIterator.next();
            }
            if (itRowIterator.hasNext()) {
                itRowIterator.next();
            }
            while (itRowIterator.hasNext()) {
                HSSFRow hSSFRow = (HSSFRow) itRowIterator.next();
                SaintsCurrentSelections saintsCurrentSelections = new SaintsCurrentSelections();
                String idFromFloatCell = getIdFromFloatCell(app.decodeText(activity, "orsozoxi".getBytes(), hSSFRow.getCell(0).toString()));
                String strDecodeText2 = app.decodeText(activity, "orsozoxi".getBytes(), hSSFRow.getCell(1).toString());
                HSSFCell cell = hSSFRow.getCell(24);
                String strDecodeText3 = "";
                if (cell == null) {
                    strDecodeText = "";
                } else {
                    strDecodeText = app.decodeText(activity, "orsozoxi".getBytes(), cell.toString());
                }
                if (cell != null && !TextUtils.isEmpty(strDecodeText)) {
                    HSSFCell cell2 = hSSFRow.getCell(25);
                    if (cell2 != null && !TextUtils.isEmpty(cell2.toString())) {
                        String strDecodeText4 = app.decodeText(activity, "orsozoxi".getBytes(), cell2.toString());
                        if (!strDecodeText4.toLowerCase().contains("all") && !strDecodeText4.toLowerCase().contains("all_50")) {
                            saintsCurrentSelections.setSaintId(idFromFloatCell);
                            saintsCurrentSelections.setSaintName(strDecodeText2);
                            saintsCurrentSelections.setZoxologyAvailable(true);
                            saintsCurrentSelections.setZoxologyAdded(isSaintIdInPreferences(arrayListLoadFavoriteSaints, idFromFloatCell, ZOXOLOGY));
                        } else {
                            saintsCurrentSelections.setDefaultZoxology(true);
                        }
                    } else {
                        saintsCurrentSelections.setSaintId(idFromFloatCell);
                        saintsCurrentSelections.setSaintName(strDecodeText2);
                        saintsCurrentSelections.setZoxologyAvailable(true);
                        saintsCurrentSelections.setZoxologyAdded(isSaintIdInPreferences(arrayListLoadFavoriteSaints, idFromFloatCell, ZOXOLOGY));
                    }
                }
                HSSFCell cell3 = hSSFRow.getCell(2);
                if (cell3 != null) {
                    strDecodeText3 = app.decodeText(activity, "orsozoxi".getBytes(), cell3.toString());
                }
                if (cell3 != null && !TextUtils.isEmpty(strDecodeText3.toString())) {
                    HSSFCell cell4 = hSSFRow.getCell(3);
                    if (cell4 != null && !TextUtils.isEmpty(cell4.toString())) {
                        String strDecodeText5 = app.decodeText(activity, "orsozoxi".getBytes(), cell4.toString());
                        if (!strDecodeText5.toLowerCase().contains("all") && !strDecodeText5.toLowerCase().contains("all_kiak") && !strDecodeText5.toLowerCase().contains("baramoun_milad") && !strDecodeText5.toLowerCase().contains("baramoun_ghatas") && !strDecodeText5.toLowerCase().contains("all_50")) {
                            saintsCurrentSelections.setSaintId(idFromFloatCell);
                            saintsCurrentSelections.setSaintName(strDecodeText2);
                            saintsCurrentSelections.setArbaNaqosAvailable(true);
                            saintsCurrentSelections.setArbaNaqosAdded(isSaintIdInPreferences(arrayListLoadFavoriteSaints, idFromFloatCell, ARBA_NAQOS));
                        } else {
                            saintsCurrentSelections.setDefaultArbaNaqos(true);
                        }
                    } else {
                        saintsCurrentSelections.setSaintId(idFromFloatCell);
                        saintsCurrentSelections.setSaintName(strDecodeText2);
                        saintsCurrentSelections.setArbaNaqosAvailable(true);
                        saintsCurrentSelections.setArbaNaqosAdded(isSaintIdInPreferences(arrayListLoadFavoriteSaints, idFromFloatCell, ARBA_NAQOS));
                    }
                }
                if (saintsCurrentSelections.getSaintName() != null) {
                    arrayList.add(saintsCurrentSelections);
                }
            }
            return arrayList;
        } catch (Exception e) {
            e.printStackTrace();
            return arrayList;
        }
    }

    /* JADX WARN: Code duplicated, block: B:60:0x0151  */
    public static ArrayList<kholagyIndexItem> addSaintsToIndexes(Activity activity, CopticCalendar copticCalendar, ArrayList<kholagyIndexItem> arrayList, int i, String str, String str2, String str3, int i2) {
        int i3;
        Iterator<Row> it2;
        int i4;
        boolean z;
        String strDecodeText;
        boolean z2;
        Activity activity2 = activity;
        if (arrayList.isEmpty()) {
            return arrayList;
        }
        ArrayList<NewSaints> arrayListLoadFavoriteSaints = loadFavoriteSaints(activity2);
        ArrayList<kholagyIndexItem> arrayList2 = new ArrayList<>();
        int i5 = 0;
        int i6 = 0;
        while (i6 < arrayList.size()) {
            if (arrayList.get(i6).getId() != null) {
                boolean z3 = true;
                if ((!TextUtils.isEmpty(arrayList.get(i6).getId())) & arrayList.get(i6).getId().equals(str)) {
                    try {
                        HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(activity2.getAssets().open(str2))).getSheetAt(i5);
                        new kholagyItem();
                        new kholagyIndexItem();
                        Iterator<Row> itRowIterator = sheetAt.rowIterator();
                        if (itRowIterator.hasNext()) {
                            itRowIterator.next();
                        }
                        if (itRowIterator.hasNext()) {
                            itRowIterator.next();
                        }
                        while (itRowIterator.hasNext()) {
                            HSSFRow hSSFRow = (HSSFRow) itRowIterator.next();
                            if (i == ZOXOLOGY) {
                                HSSFCell cell = hSSFRow.getCell(24);
                                String strDecodeText2 = "";
                                if (cell == null) {
                                    strDecodeText = "";
                                } else {
                                    try {
                                        strDecodeText = app.decodeText(activity2, "orsozoxi".getBytes(), cell.toString());
                                    } catch (Exception e) {
                                        e = e;
                                        i3 = 0;
                                        e.printStackTrace();
                                        i6++;
                                        activity2 = activity;
                                        i5 = i3;
                                    }
                                }
                                if (cell == null || TextUtils.isEmpty(strDecodeText)) {
                                    it2 = itRowIterator;
                                    z = true;
                                    i4 = 0;
                                } else {
                                    try {
                                        String idFromFloatCell = getIdFromFloatCell(app.decodeText(activity2, "orsozoxi".getBytes(), hSSFRow.getCell(0).toString()));
                                        it2 = itRowIterator;
                                        String strDecodeText3 = app.decodeText(activity2, "orsozoxi".getBytes(), hSSFRow.getCell(1).toString());
                                        String[] strArrSplit = strDecodeText.replaceAll(" ", "").trim().split(LanguageTag.SEP);
                                        HSSFCell cell2 = hSSFRow.getCell(25);
                                        if (cell2 != null) {
                                            strDecodeText2 = app.decodeText(activity2, "orsozoxi".getBytes(), cell2.toString());
                                        }
                                        if (strDecodeText2.toLowerCase().contains("all") && !strDecodeText2.toLowerCase().contains("all_")) {
                                            if (i2 == ZOXOLOGY_SUB_BAKER) {
                                                try {
                                                    if (idFromFloatCell.equals("1")) {
                                                        z2 = true;
                                                        if (strArrSplit.length == 1) {
                                                            i3 = 0;
                                                            try {
                                                                if (getIdFromFloatCell(strArrSplit[0]).equals("300") && i == ZOXOLOGY) {
                                                                    i4 = 0;
                                                                    strArrSplit[0] = "420";
                                                                } else {
                                                                    i4 = 0;
                                                                }
                                                                z2 = true;
                                                            } catch (Exception e2) {
                                                                e = e2;
                                                                e.printStackTrace();
                                                                i6++;
                                                                activity2 = activity;
                                                                i5 = i3;
                                                            }
                                                        } else {
                                                            i4 = 0;
                                                        }
                                                    } else {
                                                        i4 = 0;
                                                        z2 = true;
                                                    }
                                                } catch (Exception e3) {
                                                    e = e3;
                                                    i3 = 0;
                                                    e.printStackTrace();
                                                    i6++;
                                                    activity2 = activity;
                                                    i5 = i3;
                                                }
                                            } else {
                                                i4 = 0;
                                                z2 = true;
                                            }
                                            addSaintToIndex(arrayList2, strDecodeText3, strArrSplit, z2, i);
                                        } else {
                                            i4 = 0;
                                            if (strDecodeText2.toLowerCase().contains("all_50") && (str3.startsWith("kyama_sun") || str3.startsWith("sham_nessim") || str3.startsWith("sun_toma") || str3.startsWith("kyama_sun_2") || str3.startsWith("sats_50") || str3.startsWith("soud") || str3.startsWith("kyama_mon") || str3.startsWith("kyama_") || str3.startsWith("kyama_sun_"))) {
                                                addSaintToIndex(arrayList2, strDecodeText3, strArrSplit, true, i);
                                            }
                                        }
                                        if (isSaintIdInPreferences(arrayListLoadFavoriteSaints, idFromFloatCell, i)) {
                                            addSaintToIndex(arrayList2, strDecodeText3, strArrSplit, true, i);
                                            z = true;
                                        } else {
                                            z = true;
                                            isSaintEvent(activity2, copticCalendar, true, hSSFRow, arrayList2, strDecodeText3, strArrSplit, i);
                                        }
                                    } catch (Exception e4) {
                                        e = e4;
                                        i3 = 0;
                                    }
                                }
                            } else {
                                it2 = itRowIterator;
                                i4 = i5;
                                z = z3;
                            }
                            activity2 = activity;
                            i = i;
                            z3 = z;
                            i5 = i4;
                            itRowIterator = it2;
                        }
                        i3 = i5;
                    } catch (Exception e5) {
                        e = e5;
                        i3 = i5;
                    }
                }
                i6++;
                activity2 = activity;
                i5 = i3;
            }
            i3 = i5;
            arrayList2.add(arrayList.get(i6));
            i6++;
            activity2 = activity;
            i5 = i3;
        }
        return arrayList2;
    }

    public static ArrayList<kholagyIndexItem> getArbaNaqosList(Activity activity, CopticCalendar copticCalendar, String str, String str2) {
        String strDecodeText;
        Activity activity2 = activity;
        int i = ARBA_NAQOS;
        ArrayList<NewSaints> arrayListLoadFavoriteSaints = loadFavoriteSaints(activity2);
        ArrayList<kholagyIndexItem> arrayList = new ArrayList<>();
        try {
            HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(activity2.getAssets().open(str))).getSheetAt(0);
            new kholagyItem();
            new kholagyIndexItem();
            Iterator<Row> itRowIterator = sheetAt.rowIterator();
            if (itRowIterator.hasNext()) {
                itRowIterator.next();
            }
            if (itRowIterator.hasNext()) {
                itRowIterator.next();
            }
            while (itRowIterator.hasNext()) {
                HSSFRow hSSFRow = (HSSFRow) itRowIterator.next();
                HSSFCell cell = hSSFRow.getCell(2);
                String strDecodeText2 = "";
                if (cell == null) {
                    strDecodeText = "";
                } else {
                    strDecodeText = app.decodeText(activity2, "orsozoxi".getBytes(), cell.toString());
                }
                if (cell != null && !TextUtils.isEmpty(strDecodeText)) {
                    String idFromFloatCell = getIdFromFloatCell(app.decodeText(activity2, "orsozoxi".getBytes(), hSSFRow.getCell(0).toString()));
                    String strDecodeText3 = app.decodeText(activity2, "orsozoxi".getBytes(), hSSFRow.getCell(1).toString());
                    String[] strArrSplit = strDecodeText.replaceAll(" ", "").trim().split(LanguageTag.SEP);
                    HSSFCell cell2 = hSSFRow.getCell(3);
                    if (cell2 != null) {
                        strDecodeText2 = app.decodeText(activity2, "orsozoxi".getBytes(), cell2.toString());
                    }
                    if (strDecodeText2.toLowerCase().contains("all") && !strDecodeText2.toLowerCase().contains("all_")) {
                        addSaintToIndex(arrayList, strDecodeText3, strArrSplit, false, i);
                    } else if (strDecodeText2.toLowerCase().contains("all_kiak") && copticCalendar.get(2) == 3) {
                        if (copticCalendar.get(5) < 29 && !str2.startsWith("barmoon_melad_") && !str2.startsWith("eid_melad_") && !str2.startsWith("eid_melad_after_")) {
                            addSaintToIndex(arrayList, strDecodeText3, strArrSplit, false, i);
                        }
                    } else if (strDecodeText2.toLowerCase().contains("baramoun_milad") && str2.startsWith("barmoon_melad")) {
                        addSaintToIndex(arrayList, strDecodeText3, strArrSplit, false, i);
                    } else if (strDecodeText2.toLowerCase().contains("baramoun_ghatas") && str2.startsWith("barmoon_gotas")) {
                        addSaintToIndex(arrayList, strDecodeText3, strArrSplit, false, i);
                    } else if (strDecodeText2.toLowerCase().contains("all_50") && (str2.startsWith("kyama_sun") || str2.startsWith("sham_nessim") || str2.startsWith("sun_toma") || str2.startsWith("kyama_sun_2") || str2.startsWith("sats_50") || str2.startsWith("soud") || str2.startsWith("kyama_mon"))) {
                        addSaintToIndex(arrayList, strDecodeText3, strArrSplit, false, i);
                    }
                    if (isSaintIdInPreferences(arrayListLoadFavoriteSaints, idFromFloatCell, i)) {
                        addSaintToIndex(arrayList, strDecodeText3, strArrSplit, false, i);
                    } else {
                        isSaintEvent(activity2, copticCalendar, false, hSSFRow, arrayList, strDecodeText3, strArrSplit, i);
                    }
                }
                activity2 = activity;
            }
            return arrayList;
        } catch (Exception e) {
            e.printStackTrace();
            return arrayList;
        }
    }

    private static void isSaintEvent(Activity activity, CopticCalendar copticCalendar, boolean z, HSSFRow hSSFRow, ArrayList<kholagyIndexItem> arrayList, String str, String[] strArr, int i) throws Exception {
        for (int i2 = 26; i2 < 50; i2 += 2) {
            if (hSSFRow.getCell(i2) != null) {
                int i3 = i2 + 1;
                if (hSSFRow.getCell(i3) != null && !TextUtils.isEmpty(hSSFRow.getCell(i2).toString()) && !TextUtils.isEmpty(hSSFRow.getCell(i3).toString()) && isSaintEidDateEqualToday(copticCalendar, app.decodeText(activity, "orsozoxi".getBytes(), hSSFRow.getCell(i2).toString()), app.decodeText(activity, "orsozoxi".getBytes(), hSSFRow.getCell(i3).toString()))) {
                    addSaintToIndex(arrayList, str, strArr, z, i);
                    return;
                }
            }
        }
    }

    private static void addSaintToIndex(ArrayList<kholagyIndexItem> arrayList, String str, String[] strArr, boolean z, int i) {
        for (String str2 : strArr) {
            String idFromFloatCell = getIdFromFloatCell(str2);
            Iterator<kholagyIndexItem> it2 = arrayList.iterator();
            while (true) {
                if (it2.hasNext()) {
                    kholagyIndexItem next = it2.next();
                    if (next.getId().equals(idFromFloatCell)) {
                        String str3 = str + " و" + next.getTitle().replaceAll("ذكصولوجية", "");
                        if (i == ZOXOLOGY) {
                            next.setTitle("ذكصولوجية " + str3);
                            break;
                        }
                        next.setTitle(str3);
                        break;
                    }
                } else {
                    kholagyIndexItem kholagyindexitem = new kholagyIndexItem();
                    kholagyindexitem.setId(idFromFloatCell);
                    if (i == ZOXOLOGY) {
                        kholagyindexitem.setTitle("ذكصولوجية " + str);
                    } else {
                        kholagyindexitem.setTitle(str);
                    }
                    kholagyindexitem.setReadFromZoksologyOfApsalmodySanawy(z);
                    arrayList.add(kholagyindexitem);
                    break;
                }
            }
        }
    }

    private static String getIdFromFloatCell(String str) {
        if (str == null || TextUtils.isEmpty(str)) {
            return "";
        }
        return ((int) Float.valueOf(str).floatValue()) + "";
    }

    private static boolean isSaintEidDateEqualToday(CopticCalendar copticCalendar, String str, String str2) {
        String idFromFloatCell = getIdFromFloatCell(str);
        String idFromFloatCell2 = getIdFromFloatCell(str2);
        if (TextUtils.isDigitsOnly(idFromFloatCell) && TextUtils.isDigitsOnly(idFromFloatCell2)) {
            return Build.VERSION.SDK_INT >= 24 && Integer.valueOf(idFromFloatCell).intValue() == copticCalendar.get(5) && Integer.valueOf(idFromFloatCell2).intValue() - 1 == copticCalendar.get(2);
        }
        return false;
    }

    private static boolean isSaintIdInPreferences(ArrayList<NewSaints> arrayList, String str, int i) {
        if (arrayList == null) {
            return false;
        }
        for (int i2 = 0; i2 < arrayList.size(); i2++) {
            if (arrayList.get(i2).getSaintId().equals(str)) {
                if (i == ZOXOLOGY && arrayList.get(i2).isZoxologyAdded()) {
                    return true;
                }
                if (i == ARBA_NAQOS && arrayList.get(i2).isArbaNaqosAdded()) {
                    return true;
                }
                if (i == HTENYAT && arrayList.get(i2).isHtenyatAdded()) {
                    return true;
                }
                if (i == MRAD_APRAKSIS && arrayList.get(i2).isMradApraksisAdded()) {
                    return true;
                }
                if (i == MDYAH && arrayList.get(i2).isMdyahAdded()) {
                    return true;
                }
                if (i == EPSALYAT && arrayList.get(i2).isEpsalyatAdded()) {
                    return true;
                }
                if (i == MRAD_ENGIL && arrayList.get(i2).isMradEngilAdded()) {
                    return true;
                }
            }
        }
        return false;
    }
}
