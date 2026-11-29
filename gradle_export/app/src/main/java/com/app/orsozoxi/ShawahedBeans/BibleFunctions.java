package com.app.orsozoxi.ShawahedBeans;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.AssetManager;
import android.text.SpannableString;
import android.util.Log;
import android.view.View;
import android.widget.TextView;
import androidx.emoji2.text.flatbuffer.FlatBufferBuilder;
import com.app.orsozoxi.MainActivity_Bible;
import com.app.orsozoxi.Views.NoUnderlineClickableSpan;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import net.lingala.zip4j.util.InternalZipConstants;

/* JADX INFO: loaded from: classes3.dex */
public class BibleFunctions {
    /* JADX WARN: Code duplicated, block: B:258:0x0807 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    public static ArrayList<String> getAs7a7AyatAllSequenceDifferentOld(Activity activity, int i, int i2) throws Throwable {
        InputStream inputStream;
        InputStream inputStreamOpen;
        int i3 = i - 1;
        boolean z = i3 <= 45;
        AssetManager assets = activity.getAssets();
        String str = "";
        FlatBufferBuilder.ByteBufferBackedInputStream byteBufferBackedInputStream = 0;
        try {
            try {
                if (z) {
                    if (i3 == 0) {
                        str = "mybible/old/01-Takwen/" + i2 + ".txt";
                    } else if (i3 == 1) {
                        str = "mybible/old/02-Khrog/" + i2 + ".txt";
                    } else if (i3 == 2) {
                        str = "mybible/old/03-Laween/" + i2 + ".txt";
                    } else if (i3 == 3) {
                        str = "mybible/old/04-Addad/" + i2 + ".txt";
                    } else if (i3 == 4) {
                        str = "mybible/old/05-Tasnya/" + i2 + ".txt";
                    } else if (i3 == 5) {
                        str = "mybible/old/06-Yasho3/" + i2 + ".txt";
                    } else if (i3 == 6) {
                        str = "mybible/old/07-Kodah/" + i2 + ".txt";
                    } else if (i3 == 7) {
                        str = "mybible/old/08-Ra3os/" + i2 + ".txt";
                    } else if (i3 == 8) {
                        str = "mybible/old/09-Samuel1/" + i2 + ".txt";
                    } else if (i3 == 9) {
                        str = "mybible/old/10-Samuel2/" + i2 + ".txt";
                    } else if (i3 == 10) {
                        str = "mybible/old/11-Mlokk1/" + i2 + ".txt";
                    } else if (i3 == 11) {
                        str = "mybible/old/12-Mlokk2/" + i2 + ".txt";
                    } else if (i3 == 12) {
                        str = "mybible/old/13-AkhbarAyam1/" + i2 + ".txt";
                    } else if (i3 == 13) {
                        str = "mybible/old/14-AkhbarAyam2/" + i2 + ".txt";
                    } else if (i3 == 14) {
                        str = "mybible/old/15-Ezra/" + i2 + ".txt";
                    } else if (i3 == 15) {
                        str = "mybible/old/16-Na7amya/" + i2 + ".txt";
                    } else if (i3 == 16) {
                        str = "mybible/old/17-Tobya/" + i2 + ".txt";
                    } else if (i3 == 17) {
                        str = "mybible/old/18-Yahodet/" + i2 + ".txt";
                    } else if (i3 == 18) {
                        str = "mybible/old/19-Aster/" + i2 + ".txt";
                    } else if (i3 == 19) {
                        str = "mybible/old/20-Ayob/" + i2 + ".txt";
                    } else if (i3 == 20) {
                        str = "mybible/old/21-Psalms/" + i2 + ".txt";
                    } else if (i3 == 21) {
                        str = "mybible/old/22-Amsal/" + i2 + ".txt";
                    } else if (i3 == 22) {
                        str = "mybible/old/23-Gam3a/" + i2 + ".txt";
                    } else if (i3 == 23) {
                        str = "mybible/old/24-NashedElAnshad/" + i2 + ".txt";
                    } else if (i3 == 24) {
                        str = "mybible/old/25-7ekma/" + i2 + ".txt";
                    } else if (i3 == 25) {
                        str = "mybible/old/26-Yasho3EbnSira5/" + i2 + ".txt";
                    } else if (i3 == 26) {
                        str = "mybible/old/27-Ash3ya/" + i2 + ".txt";
                    } else if (i3 == 27) {
                        str = "mybible/old/28-Armya/" + i2 + ".txt";
                    } else if (i3 == 28) {
                        str = "mybible/old/29-MarasyArmya/" + i2 + ".txt";
                    } else if (i3 == 29) {
                        str = "mybible/old/30-Baroo5/" + i2 + ".txt";
                    } else if (i3 == 30) {
                        str = "mybible/old/31-Ezkial/" + i2 + ".txt";
                    } else if (i3 == 31) {
                        str = "mybible/old/32-Daniel/" + i2 + ".txt";
                    } else if (i3 == 32) {
                        str = "mybible/old/33-Hosa3/" + i2 + ".txt";
                    } else if (i3 == 33) {
                        str = "mybible/old/34-Uoyel/" + i2 + ".txt";
                    } else if (i3 == 34) {
                        str = "mybible/old/35-Amous/" + i2 + ".txt";
                    } else if (i3 == 35) {
                        str = "mybible/old/36-Obadiah/" + i2 + ".txt";
                    } else if (i3 == 36) {
                        str = "mybible/old/37-Younan/" + i2 + ".txt";
                    } else if (i3 == 37) {
                        str = "mybible/old/38-Mikha/" + i2 + ".txt";
                    } else if (i3 == 38) {
                        str = "mybible/old/39-Na7oum/" + i2 + ".txt";
                    } else if (i3 == 39) {
                        str = "mybible/old/40-Habakouk/" + i2 + ".txt";
                    } else if (i3 == 40) {
                        str = "mybible/old/41-Saphnia/" + i2 + ".txt";
                    } else if (i3 == 41) {
                        str = "mybible/old/42-Heggi/" + i2 + ".txt";
                    } else if (i3 == 42) {
                        str = "mybible/old/43-Zakaria/" + i2 + ".txt";
                    } else if (i3 == 43) {
                        str = "mybible/old/44-Malakhy/" + i2 + ".txt";
                    } else if (i3 == 44) {
                        str = "mybible/old/45-Makabyeen1/" + i2 + ".txt";
                    } else if (i3 == 45) {
                        str = "mybible/old/46-Makabyeen2/" + i2 + ".txt";
                    }
                    inputStreamOpen = assets.open(str);
                } else {
                    Log.d("bookind=", "boo=" + i3);
                    if (i3 == 46) {
                        str = "mybible/new/47-Matta/" + i2 + ".txt";
                    } else if (i3 == 47) {
                        str = "mybible/new/48-Morkos/" + i2 + ".txt";
                    } else if (i3 == 48) {
                        str = "mybible/new/49-Loka/" + i2 + ".txt";
                    } else if (i3 == 49) {
                        str = "mybible/new/50-Yo7ana/" + i2 + ".txt";
                    } else if (i3 == 50) {
                        str = "mybible/new/51-A3mal/" + i2 + ".txt";
                    } else if (i3 == 51) {
                        str = "mybible/new/52-Romia/" + i2 + ".txt";
                    } else if (i3 == 52) {
                        str = "mybible/new/53-Koronsos1/" + i2 + ".txt";
                    } else if (i3 == 53) {
                        str = "mybible/new/54-Koronsos2/" + i2 + ".txt";
                    } else if (i3 == 54) {
                        str = "mybible/new/55-Ghalatia/" + i2 + ".txt";
                    } else if (i3 == 55) {
                        str = "mybible/new/56-Afasos/" + i2 + ".txt";
                    } else if (i3 == 56) {
                        str = "mybible/new/57-Philipy/" + i2 + ".txt";
                    } else if (i3 == 57) {
                        str = "mybible/new/58-Kolosy/" + i2 + ".txt";
                    } else if (i3 == 58) {
                        str = "mybible/new/59-Tsaloneky1/" + i2 + ".txt";
                    } else if (i3 == 59) {
                        str = "mybible/new/60-Tsaloneky2/" + i2 + ".txt";
                    } else if (i3 == 60) {
                        str = "mybible/new/61-Timosawes1/" + i2 + ".txt";
                    } else if (i3 == 61) {
                        str = "mybible/new/62-Timosawes2/" + i2 + ".txt";
                    } else if (i3 == 62) {
                        str = "mybible/new/63-Titues/" + i2 + ".txt";
                    } else if (i3 == 63) {
                        str = "mybible/new/64-Philimon/" + i2 + ".txt";
                    } else if (i3 == 64) {
                        str = "mybible/new/65-Abranyen/" + i2 + ".txt";
                    } else if (i3 == 65) {
                        str = "mybible/new/66-Yaquob/" + i2 + ".txt";
                    } else if (i3 == 66) {
                        str = "mybible/new/67-Botros1/" + i2 + ".txt";
                    } else if (i3 == 67) {
                        str = "mybible/new/68-Botros2/" + i2 + ".txt";
                    } else if (i3 == 68) {
                        str = "mybible/new/69-You7ana1/" + i2 + ".txt";
                    } else if (i3 == 69) {
                        str = "mybible/new/70-You7ana2/" + i2 + ".txt";
                    } else if (i3 == 70) {
                        str = "mybible/new/71-You7ana3/" + i2 + ".txt";
                    } else if (i3 == 71) {
                        str = "mybible/new/72-Yahouza/" + i2 + ".txt";
                    } else if (i3 == 72) {
                        str = "mybible/new/73-RoyaYou7ana/" + i2 + ".txt";
                    }
                    inputStreamOpen = assets.open(str);
                }
                inputStream = inputStreamOpen;
                try {
                    String strLoadTextFile = loadTextFile(inputStream);
                    ArrayList<String> arrayList = new ArrayList<>();
                    String[] strArrSplit = strLoadTextFile.split("\n");
                    for (int i4 = 0; i4 < strArrSplit.length; i4++) {
                        Log.d("orso", "ayah=" + strArrSplit[i4]);
                        arrayList.add(strArrSplit[i4].trim());
                    }
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (IOException unused) {
                        }
                    }
                    return arrayList;
                } catch (IOException e) {
                    e = e;
                    e.printStackTrace();
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (IOException unused2) {
                        }
                    }
                    return null;
                }
            } catch (Throwable th) {
                th = th;
                byteBufferBackedInputStream = "mybible/old/01-Takwen/";
                if (byteBufferBackedInputStream != 0) {
                    try {
                        byteBufferBackedInputStream.close();
                    } catch (IOException unused3) {
                    }
                }
                throw th;
            }
        } catch (IOException e2) {
            e = e2;
            inputStream = null;
        } catch (Throwable th2) {
            th = th2;
            if (byteBufferBackedInputStream != 0) {
                byteBufferBackedInputStream.close();
            }
            throw th;
        }
    }

    public static void setAyahWithShawahedText(final Activity activity, ArrayList<Shahed> arrayList, View view, String str, final TextView textView) {
        String str2 = str + " ";
        String str3 = "";
        for (int i = 0; i < arrayList.size(); i++) {
            str3 = str3 + "(" + arrayList.get(i).getFillShahed() + ") ";
        }
        String str4 = str2 + str3;
        TextView textView2 = (TextView) view;
        textView2.setText(str4);
        SpannableString spannableString = new SpannableString(str4);
        int length = str2.length();
        for (final Shahed shahed : arrayList) {
            Log.d("orso", "span=" + spannableString.toString());
            spannableString.setSpan(new NoUnderlineClickableSpan() { // from class: com.app.orsozoxi.ShawahedBeans.BibleFunctions.1
                @Override // com.app.orsozoxi.Views.NoUnderlineClickableSpan, android.text.style.ClickableSpan
                public void onClick(View view2) throws Throwable {
                    ArrayList<String> as7a7AyatAllSequenceDifferentOld = BibleFunctions.getAs7a7AyatAllSequenceDifferentOld(activity, shahed.getSafrId(), shahed.getAs7a7Id());
                    if (as7a7AyatAllSequenceDifferentOld == null || as7a7AyatAllSequenceDifferentOld.size() <= 0) {
                        return;
                    }
                    String str5 = "هذا الشاهد غير صحيح";
                    int i2 = 0;
                    String str6 = "";
                    if (shahed.getStatus() == 1) {
                        if (shahed.getAyat().size() >= 2 && shahed.getAyat().get(1).intValue() <= as7a7AyatAllSequenceDifferentOld.size()) {
                            str5 = "";
                            for (int iIntValue = shahed.getAyat().get(0).intValue(); iIntValue <= shahed.getAyat().get(1).intValue(); iIntValue++) {
                                str5 = str5 + as7a7AyatAllSequenceDifferentOld.get(iIntValue - 1) + "\n";
                            }
                        }
                    } else if (shahed.getStatus() == 3) {
                        str5 = "";
                        while (i2 <= as7a7AyatAllSequenceDifferentOld.size()) {
                            str5 = str5 + as7a7AyatAllSequenceDifferentOld.get(i2) + "\n";
                            i2++;
                        }
                    } else {
                        while (i2 < shahed.getAyat().size()) {
                            str6 = shahed.getAyat().get(i2).intValue() - 1 < as7a7AyatAllSequenceDifferentOld.size() ? str6 + as7a7AyatAllSequenceDifferentOld.get(shahed.getAyat().get(i2).intValue() - 1) + "\n" : str6 + "هذا الشاهد غير صحيح";
                            i2++;
                        }
                        str5 = str6;
                    }
                    TextView textView3 = textView;
                    if (textView3 != null) {
                        textView3.setText(str5);
                    }
                    new AlertDialog.Builder(activity).setTitle("الشاهد (" + shahed.getFillShahed() + ")\nالرابط: " + shahed.getWord()).setMessage(str5).setPositiveButton("اذهب للشاهد", new DialogInterface.OnClickListener() { // from class: com.app.orsozoxi.ShawahedBeans.BibleFunctions.1.2
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i3) {
                            Intent intent = new Intent(activity, (Class<?>) MainActivity_Bible.class);
                            if (shahed.getSafrId() >= 47) {
                                intent.putExtra("isOld", false);
                            } else {
                                intent.putExtra("isOld", true);
                            }
                            intent.putExtra("safr", shahed.getSafrId());
                            intent.putExtra("as7a7", shahed.getAs7a7Id() - 1);
                            intent.putExtra("ayah", shahed.getAyat().get(0).intValue() - 1);
                            activity.startActivity(intent);
                        }
                    }).setNegativeButton("خروج", new DialogInterface.OnClickListener() { // from class: com.app.orsozoxi.ShawahedBeans.BibleFunctions.1.1
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i3) {
                        }
                    }).show();
                }
            }, length, shahed.getFillShahed().length() + length + 2, 0);
            length = length + shahed.getFillShahed().length() + 3;
        }
        textView2.setText(spannableString);
    }

    public static String loadTextFile(InputStream inputStream) throws IOException {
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

    public static ArrayList<SafrSpecial> fillSpecialSafrs() {
        ArrayList<SafrSpecial> arrayList = new ArrayList<>();
        SafrSpecial safrSpecial = new SafrSpecial();
        safrSpecial.setSafrId(1);
        safrSpecial.setSpecial("تك");
        arrayList.add(safrSpecial);
        SafrSpecial safrSpecial2 = new SafrSpecial();
        safrSpecial2.setSafrId(2);
        safrSpecial2.setSpecial("خر");
        arrayList.add(safrSpecial2);
        SafrSpecial safrSpecial3 = new SafrSpecial();
        safrSpecial3.setSafrId(3);
        safrSpecial3.setSpecial("لا");
        arrayList.add(safrSpecial3);
        SafrSpecial safrSpecial4 = new SafrSpecial();
        safrSpecial4.setSafrId(4);
        safrSpecial4.setSpecial("عد");
        arrayList.add(safrSpecial4);
        SafrSpecial safrSpecial5 = new SafrSpecial();
        safrSpecial5.setSafrId(5);
        safrSpecial5.setSpecial("تث");
        arrayList.add(safrSpecial5);
        SafrSpecial safrSpecial6 = new SafrSpecial();
        safrSpecial6.setSafrId(6);
        safrSpecial6.setSpecial("يش");
        arrayList.add(safrSpecial6);
        SafrSpecial safrSpecial7 = new SafrSpecial();
        safrSpecial7.setSafrId(7);
        safrSpecial7.setSpecial("قض");
        arrayList.add(safrSpecial7);
        SafrSpecial safrSpecial8 = new SafrSpecial();
        safrSpecial8.setSafrId(8);
        safrSpecial8.setSpecial("را");
        arrayList.add(safrSpecial8);
        SafrSpecial safrSpecial9 = new SafrSpecial();
        safrSpecial9.setSafrId(9);
        safrSpecial9.setSpecial("1صم");
        arrayList.add(safrSpecial9);
        SafrSpecial safrSpecial10 = new SafrSpecial();
        safrSpecial10.setSafrId(10);
        safrSpecial10.setSpecial("2صم");
        arrayList.add(safrSpecial10);
        SafrSpecial safrSpecial11 = new SafrSpecial();
        safrSpecial11.setSafrId(11);
        safrSpecial11.setSpecial("1مل");
        arrayList.add(safrSpecial11);
        SafrSpecial safrSpecial12 = new SafrSpecial();
        safrSpecial12.setSafrId(12);
        safrSpecial12.setSpecial("2مل");
        arrayList.add(safrSpecial12);
        SafrSpecial safrSpecial13 = new SafrSpecial();
        safrSpecial13.setSafrId(13);
        safrSpecial13.setSpecial("1أي");
        arrayList.add(safrSpecial13);
        SafrSpecial safrSpecial14 = new SafrSpecial();
        safrSpecial14.setSafrId(14);
        safrSpecial14.setSpecial("2أي");
        arrayList.add(safrSpecial14);
        SafrSpecial safrSpecial15 = new SafrSpecial();
        safrSpecial15.setSafrId(15);
        safrSpecial15.setSpecial("عز");
        arrayList.add(safrSpecial15);
        SafrSpecial safrSpecial16 = new SafrSpecial();
        safrSpecial16.setSafrId(16);
        safrSpecial16.setSpecial("نح");
        arrayList.add(safrSpecial16);
        SafrSpecial safrSpecial17 = new SafrSpecial();
        safrSpecial17.setSafrId(17);
        safrSpecial17.setSpecial("طو");
        arrayList.add(safrSpecial17);
        SafrSpecial safrSpecial18 = new SafrSpecial();
        safrSpecial18.setSafrId(18);
        safrSpecial18.setSpecial("يهو");
        arrayList.add(safrSpecial18);
        SafrSpecial safrSpecial19 = new SafrSpecial();
        safrSpecial19.setSafrId(19);
        safrSpecial19.setSpecial("أس");
        arrayList.add(safrSpecial19);
        SafrSpecial safrSpecial20 = new SafrSpecial();
        safrSpecial20.setSafrId(20);
        safrSpecial20.setSpecial("أي");
        arrayList.add(safrSpecial20);
        SafrSpecial safrSpecial21 = new SafrSpecial();
        safrSpecial21.setSafrId(21);
        safrSpecial21.setSpecial("مز");
        arrayList.add(safrSpecial21);
        SafrSpecial safrSpecial22 = new SafrSpecial();
        safrSpecial22.setSafrId(22);
        safrSpecial22.setSpecial("أم");
        arrayList.add(safrSpecial22);
        SafrSpecial safrSpecial23 = new SafrSpecial();
        safrSpecial23.setSafrId(23);
        safrSpecial23.setSpecial("جا");
        arrayList.add(safrSpecial23);
        SafrSpecial safrSpecial24 = new SafrSpecial();
        safrSpecial24.setSafrId(24);
        safrSpecial24.setSpecial("نش");
        arrayList.add(safrSpecial24);
        SafrSpecial safrSpecial25 = new SafrSpecial();
        safrSpecial25.setSafrId(25);
        safrSpecial25.setSpecial("حك");
        arrayList.add(safrSpecial25);
        SafrSpecial safrSpecial26 = new SafrSpecial();
        safrSpecial26.setSafrId(26);
        safrSpecial26.setSpecial("سي");
        arrayList.add(safrSpecial26);
        SafrSpecial safrSpecial27 = new SafrSpecial();
        safrSpecial27.setSafrId(27);
        safrSpecial27.setSpecial("أش");
        arrayList.add(safrSpecial27);
        SafrSpecial safrSpecial28 = new SafrSpecial();
        safrSpecial28.setSafrId(28);
        safrSpecial28.setSpecial("أر");
        arrayList.add(safrSpecial28);
        SafrSpecial safrSpecial29 = new SafrSpecial();
        safrSpecial29.setSafrId(29);
        safrSpecial29.setSpecial("مرا");
        arrayList.add(safrSpecial29);
        SafrSpecial safrSpecial30 = new SafrSpecial();
        safrSpecial30.setSafrId(30);
        safrSpecial30.setSpecial("با");
        arrayList.add(safrSpecial30);
        SafrSpecial safrSpecial31 = new SafrSpecial();
        safrSpecial31.setSafrId(31);
        safrSpecial31.setSpecial("حز");
        arrayList.add(safrSpecial31);
        SafrSpecial safrSpecial32 = new SafrSpecial();
        safrSpecial32.setSafrId(32);
        safrSpecial32.setSpecial("دا");
        arrayList.add(safrSpecial32);
        SafrSpecial safrSpecial33 = new SafrSpecial();
        safrSpecial33.setSafrId(33);
        safrSpecial33.setSpecial("هو");
        arrayList.add(safrSpecial33);
        SafrSpecial safrSpecial34 = new SafrSpecial();
        safrSpecial34.setSafrId(34);
        safrSpecial34.setSpecial("يؤ");
        safrSpecial34.setSpecial2("يوء");
        arrayList.add(safrSpecial34);
        SafrSpecial safrSpecial35 = new SafrSpecial();
        safrSpecial35.setSafrId(35);
        safrSpecial35.setSpecial("عا");
        arrayList.add(safrSpecial35);
        SafrSpecial safrSpecial36 = new SafrSpecial();
        safrSpecial36.setSafrId(36);
        safrSpecial36.setSpecial("عو");
        arrayList.add(safrSpecial36);
        SafrSpecial safrSpecial37 = new SafrSpecial();
        safrSpecial37.setSafrId(37);
        safrSpecial37.setSpecial("يون");
        arrayList.add(safrSpecial37);
        SafrSpecial safrSpecial38 = new SafrSpecial();
        safrSpecial38.setSafrId(38);
        safrSpecial38.setSpecial("مي");
        arrayList.add(safrSpecial38);
        SafrSpecial safrSpecial39 = new SafrSpecial();
        safrSpecial39.setSafrId(39);
        safrSpecial39.setSpecial("نا");
        arrayList.add(safrSpecial39);
        SafrSpecial safrSpecial40 = new SafrSpecial();
        safrSpecial40.setSafrId(40);
        safrSpecial40.setSpecial("حب");
        arrayList.add(safrSpecial40);
        SafrSpecial safrSpecial41 = new SafrSpecial();
        safrSpecial41.setSafrId(41);
        safrSpecial41.setSpecial("صف");
        arrayList.add(safrSpecial41);
        SafrSpecial safrSpecial42 = new SafrSpecial();
        safrSpecial42.setSafrId(42);
        safrSpecial42.setSpecial("حج");
        arrayList.add(safrSpecial42);
        SafrSpecial safrSpecial43 = new SafrSpecial();
        safrSpecial43.setSafrId(43);
        safrSpecial43.setSpecial("زك");
        arrayList.add(safrSpecial43);
        SafrSpecial safrSpecial44 = new SafrSpecial();
        safrSpecial44.setSafrId(44);
        safrSpecial44.setSpecial("مل");
        arrayList.add(safrSpecial44);
        SafrSpecial safrSpecial45 = new SafrSpecial();
        safrSpecial45.setSafrId(45);
        safrSpecial45.setSpecial("1مك");
        arrayList.add(safrSpecial45);
        SafrSpecial safrSpecial46 = new SafrSpecial();
        safrSpecial46.setSafrId(46);
        safrSpecial46.setSpecial("2مك");
        arrayList.add(safrSpecial46);
        SafrSpecial safrSpecial47 = new SafrSpecial();
        safrSpecial47.setSafrId(47);
        safrSpecial47.setSpecial("مت");
        arrayList.add(safrSpecial47);
        SafrSpecial safrSpecial48 = new SafrSpecial();
        safrSpecial48.setSafrId(48);
        safrSpecial48.setSpecial("مر");
        arrayList.add(safrSpecial48);
        SafrSpecial safrSpecial49 = new SafrSpecial();
        safrSpecial49.setSafrId(49);
        safrSpecial49.setSpecial("لو");
        arrayList.add(safrSpecial49);
        SafrSpecial safrSpecial50 = new SafrSpecial();
        safrSpecial50.setSafrId(50);
        safrSpecial50.setSpecial("يو");
        arrayList.add(safrSpecial50);
        SafrSpecial safrSpecial51 = new SafrSpecial();
        safrSpecial51.setSafrId(51);
        safrSpecial51.setSpecial("أع");
        arrayList.add(safrSpecial51);
        SafrSpecial safrSpecial52 = new SafrSpecial();
        safrSpecial52.setSafrId(52);
        safrSpecial52.setSpecial("رو");
        arrayList.add(safrSpecial52);
        SafrSpecial safrSpecial53 = new SafrSpecial();
        safrSpecial53.setSafrId(53);
        safrSpecial53.setSpecial("1كو");
        arrayList.add(safrSpecial53);
        SafrSpecial safrSpecial54 = new SafrSpecial();
        safrSpecial54.setSafrId(54);
        safrSpecial54.setSpecial("2كو");
        arrayList.add(safrSpecial54);
        SafrSpecial safrSpecial55 = new SafrSpecial();
        safrSpecial55.setSafrId(55);
        safrSpecial55.setSpecial("غل");
        arrayList.add(safrSpecial55);
        SafrSpecial safrSpecial56 = new SafrSpecial();
        safrSpecial56.setSafrId(56);
        safrSpecial56.setSpecial("أف");
        arrayList.add(safrSpecial56);
        SafrSpecial safrSpecial57 = new SafrSpecial();
        safrSpecial57.setSafrId(57);
        safrSpecial57.setSpecial("في");
        arrayList.add(safrSpecial57);
        SafrSpecial safrSpecial58 = new SafrSpecial();
        safrSpecial58.setSafrId(58);
        safrSpecial58.setSpecial("كو");
        arrayList.add(safrSpecial58);
        SafrSpecial safrSpecial59 = new SafrSpecial();
        safrSpecial59.setSafrId(59);
        safrSpecial59.setSpecial("1تس");
        arrayList.add(safrSpecial59);
        SafrSpecial safrSpecial60 = new SafrSpecial();
        safrSpecial60.setSafrId(60);
        safrSpecial60.setSpecial("2تس");
        arrayList.add(safrSpecial60);
        SafrSpecial safrSpecial61 = new SafrSpecial();
        safrSpecial61.setSafrId(61);
        safrSpecial61.setSpecial("1تى");
        arrayList.add(safrSpecial61);
        SafrSpecial safrSpecial62 = new SafrSpecial();
        safrSpecial62.setSafrId(62);
        safrSpecial62.setSpecial("2تي");
        arrayList.add(safrSpecial62);
        SafrSpecial safrSpecial63 = new SafrSpecial();
        safrSpecial63.setSafrId(63);
        safrSpecial63.setSpecial("تي");
        arrayList.add(safrSpecial63);
        SafrSpecial safrSpecial64 = new SafrSpecial();
        safrSpecial64.setSafrId(64);
        safrSpecial64.setSpecial("فل");
        arrayList.add(safrSpecial64);
        SafrSpecial safrSpecial65 = new SafrSpecial();
        safrSpecial65.setSafrId(65);
        safrSpecial65.setSpecial("عب");
        arrayList.add(safrSpecial65);
        SafrSpecial safrSpecial66 = new SafrSpecial();
        safrSpecial66.setSafrId(66);
        safrSpecial66.setSpecial("يع");
        arrayList.add(safrSpecial66);
        SafrSpecial safrSpecial67 = new SafrSpecial();
        safrSpecial67.setSafrId(67);
        safrSpecial67.setSpecial("1بط");
        arrayList.add(safrSpecial67);
        SafrSpecial safrSpecial68 = new SafrSpecial();
        safrSpecial68.setSafrId(68);
        safrSpecial68.setSpecial("2بط");
        arrayList.add(safrSpecial68);
        SafrSpecial safrSpecial69 = new SafrSpecial();
        safrSpecial69.setSafrId(69);
        safrSpecial69.setSpecial("1يو");
        arrayList.add(safrSpecial69);
        SafrSpecial safrSpecial70 = new SafrSpecial();
        safrSpecial70.setSafrId(70);
        safrSpecial70.setSpecial("2يو");
        arrayList.add(safrSpecial70);
        SafrSpecial safrSpecial71 = new SafrSpecial();
        safrSpecial71.setSafrId(71);
        safrSpecial71.setSpecial("3يو");
        arrayList.add(safrSpecial71);
        SafrSpecial safrSpecial72 = new SafrSpecial();
        safrSpecial72.setSafrId(72);
        safrSpecial72.setSpecial("يه");
        arrayList.add(safrSpecial72);
        SafrSpecial safrSpecial73 = new SafrSpecial();
        safrSpecial73.setSafrId(73);
        safrSpecial73.setSpecial("رؤ");
        arrayList.add(safrSpecial73);
        return arrayList;
    }
}
