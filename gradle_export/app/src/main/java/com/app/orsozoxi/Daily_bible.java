package com.app.orsozoxi;

import android.app.Activity;
import android.app.DatePickerDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.content.res.AssetManager;
import android.graphics.Color;
import android.media.MediaPlayer;
import android.os.Bundle;
import android.util.Log;
import android.view.GestureDetector;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.DatePicker;
import android.widget.ExpandableListView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import com.app.orsozoxi.Adapters.DailyBibleOneYearListAdapter;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Beans.Bible;
import com.app.orsozoxi.Beans.WhiteBackgroundActivition;
import com.app.orsozoxi.Beans.highlightAyat;
import com.app.orsozoxi.Others.SavePrefs;
import com.app.orsozoxi.Others.checksim;
import com.app.orsozoxi.Views.CustomCopticTextView;
import com.facebook.appevents.AppEventsConstants;
import com.github.clans.fab.FloatingActionMenu;
import com.hieupt.android.standalonescrollbar.StandaloneScrollBar;
import com.hieupt.android.standalonescrollbar.ViewExtensionsKt;
import com.hieupt.android.standalonescrollbar.view.NestedScrollView2;
import com.ibm.icu.impl.locale.LanguageTag;
import com.ibm.icu.text.DateFormat;
import com.navdrawer.SimpleSideDrawer;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.schedulers.Schedulers;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintStream;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.Dictionary;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;
import net.lingala.zip4j.util.InternalZipConstants;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes3.dex */
public class Daily_bible extends BaseActivity implements MediaPlayer.OnCompletionListener, View.OnClickListener {
    static final int DATE_DIALOG_ID = 999;
    private Spinner asksSpin;
    DailyBibleOneYearListAdapter bibleAdapter;
    String[] books;
    int chaptersnumbers;
    private Context ctx;
    Dictionary<Integer, String> d;
    Button dailysearch;
    private int dayy;
    private GestureDetector gestureDetector;
    AdapterView.AdapterContextMenuInfo info;
    private Spinner introSpin;
    List<Bible> legendList;
    ArrayList<String> levels;
    HashMap<String, ArrayList<String>> levelsMap;
    private ExpandableListAdapter listAdapter;
    private ListView listViewFootballLegend;
    private FloatingActionMenu mHomeFloatingActionMenu;
    private int monthh;
    MediaPlayer mp;
    Button playmusic;
    Button search;
    SimpleSideDrawer slide_me;
    Spinner spinner2;
    private int yearr;
    int book = 0;
    int chapter = 0;
    int pos = 0;
    private boolean sp1 = false;
    private boolean sp2 = false;
    private DatePickerDialog.OnDateSetListener datePickerListener = new DatePickerDialog.OnDateSetListener() { // from class: com.app.orsozoxi.Daily_bible.8
        @Override // android.app.DatePickerDialog.OnDateSetListener
        public void onDateSet(DatePicker datePicker, int i, int i2, int i3) {
            Daily_bible.this.yearr = i;
            Daily_bible.this.monthh = i2;
            Daily_bible.this.dayy = i3;
            Daily_bible.this.legendList.clear();
            Daily_bible.this.bibleAdapter.notifyDataSetChanged();
            System.out.println("monthh" + Daily_bible.this.monthh);
            Daily_bible daily_bible = Daily_bible.this;
            String str = Daily_bible.this.dayy + "";
            Daily_bible daily_bible2 = Daily_bible.this;
            daily_bible.updateData(str, daily_bible2.getmonth(daily_bible2.monthh + 1));
            Daily_bible.this.listViewFootballLegend.setSelection(0);
        }
    };
    String bookPath = "";
    int bookPathChapters = 0;

    @Override // com.app.orsozoxi.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_daily_bible);
        this.ctx = this;
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) { // from class: com.app.orsozoxi.Daily_bible.1
            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                if (Daily_bible.this.mHomeFloatingActionMenu.isOpened()) {
                    Daily_bible.this.mHomeFloatingActionMenu.toggle(true);
                } else {
                    setEnabled(false);
                    Daily_bible.this.getOnBackPressedDispatcher().onBackPressed();
                }
            }
        });
        NestedScrollView2 nestedScrollView2 = (NestedScrollView2) findViewById(R.id.v_nested);
        ViewExtensionsKt.attachTo((StandaloneScrollBar) findViewById(R.id.scrollbar), nestedScrollView2);
        WhiteBackgroundActivition whiteBackgroundActivition = (WhiteBackgroundActivition) new SavePrefs((Activity) this, (Class<?>) WhiteBackgroundActivition.class).load();
        if (whiteBackgroundActivition == null || !whiteBackgroundActivition.isWhiteBackground()) {
            nestedScrollView2.setBackgroundResource(2131230865);
        }
        this.introSpin = (Spinner) findViewById(R.id.sp_intro);
        this.asksSpin = (Spinner) findViewById(R.id.sp_asks);
        initFloating();
        try {
            InputStream inputStreamOpen = getAssets().open("biblenames.xml");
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
            ArrayAdapter arrayAdapter = new ArrayAdapter(this, R.layout.spinner_item_white, this.books);
            arrayAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            this.introSpin.setAdapter((SpinnerAdapter) arrayAdapter);
            this.introSpin.setPrompt(getString(R.string.bible_intros));
            this.asksSpin.setAdapter((SpinnerAdapter) arrayAdapter);
            this.asksSpin.setPrompt(getString(R.string.bible_questions));
            this.asksSpin.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.app.orsozoxi.Daily_bible.2
                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onNothingSelected(AdapterView<?> adapterView) {
                }

                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
                    Log.d("orso", "asks spin 0");
                    try {
                        InputStream inputStreamOpen2 = Daily_bible.this.getAssets().open("daily/asks.xml");
                        byte[] bArr2 = new byte[inputStreamOpen2.available()];
                        inputStreamOpen2.read(bArr2);
                        String str = new String(bArr2);
                        int i3 = i2 + 1;
                        String str2 = "A+" + i3;
                        if (i3 >= 6 && i3 < 47) {
                            Toast.makeText(Daily_bible.this.getApplicationContext(), R.string.no_questions, 1).show();
                            return;
                        }
                        Log.d("orso", "asks spin 1");
                        boolean z = false;
                        String str3 = "";
                        for (String str4 : str.split("\n")) {
                            String strTrim = str4.trim();
                            if (str2.replace(DateFormat.NUM_MONTH, "A").toLowerCase().equals(strTrim.toLowerCase())) {
                                z = true;
                            } else if (z) {
                                str3 = str3 + strTrim + "\n";
                            }
                            if (strTrim.contains("+++") && z) {
                                break;
                            }
                        }
                        if (!Daily_bible.this.sp1) {
                            Daily_bible.this.sp1 = true;
                            return;
                        }
                        Intent intent = new Intent(Daily_bible.this, (Class<?>) TafserActivity.class);
                        intent.putExtra("tafser", str3.replace("+++", ""));
                        intent.putStringArrayListExtra("tafserList", null);
                        intent.putExtra("title", "أسئله على " + Daily_bible.this.books[i2]);
                        Daily_bible.this.startActivity(intent);
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            });
            this.introSpin.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.app.orsozoxi.Daily_bible.3
                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onNothingSelected(AdapterView<?> adapterView) {
                }

                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
                    try {
                        InputStream inputStreamOpen2 = Daily_bible.this.getAssets().open("daily/intro.xml");
                        byte[] bArr2 = new byte[inputStreamOpen2.available()];
                        inputStreamOpen2.read(bArr2);
                        String str = "M+" + (i2 + 1);
                        String str2 = "";
                        boolean z = false;
                        for (String str3 : new String(bArr2).split("\n")) {
                            String strTrim = str3.trim();
                            if (str.toLowerCase().equals(strTrim.toLowerCase())) {
                                z = true;
                            } else if (z) {
                                str2 = str2 + strTrim + "\n";
                            }
                            if (strTrim.contains("+++") && z) {
                                break;
                            }
                        }
                        if (!Daily_bible.this.sp2) {
                            Daily_bible.this.sp2 = true;
                            return;
                        }
                        Intent intent = new Intent(Daily_bible.this, (Class<?>) TafserActivity.class);
                        intent.putExtra("tafser", str2.replace("+++", ""));
                        intent.putStringArrayListExtra("tafserList", null);
                        intent.putExtra("title", "مقدمة " + Daily_bible.this.books[i2]);
                        Daily_bible.this.startActivity(intent);
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            });
        } catch (IOException unused) {
        }
        new SimpleDateFormat("dd-MM-yyyy").format(new Date());
        this.mp = MediaPlayer.create(getApplicationContext(), R.raw.music);
        Button button = (Button) findViewById(R.id.btn_play_music);
        this.playmusic = button;
        button.setVisibility(0);
        this.playmusic.setBackgroundResource(R.drawable.btn_play);
        this.playmusic.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Daily_bible.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (!Daily_bible.this.mp.isPlaying()) {
                    Daily_bible daily_bible = Daily_bible.this;
                    MediaPlayer mediaPlayerCreate = MediaPlayer.create(daily_bible.getApplicationContext(), R.raw.music);
                    daily_bible.mp = mediaPlayerCreate;
                    daily_bible.mp = mediaPlayerCreate;
                    Daily_bible.this.playSong();
                    Daily_bible.this.playmusic.setBackgroundResource(R.drawable.btn_pause);
                    return;
                }
                Daily_bible.this.playmusic.setBackgroundResource(R.drawable.btn_play);
                Daily_bible.this.mp.pause();
            }
        });
        Button button2 = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button2.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Daily_bible.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        getWindow().addFlags(128);
        new checksim();
        setTitle(getString(R.string.t_bible_one_year));
        ((TextView) findViewById(R.id.tv_header_title)).setText(getString(R.string.t_bible_one_year));
        getResources();
        this.legendList = new ArrayList();
        Button button3 = (Button) findViewById(R.id.dailyysea);
        this.dailysearch = button3;
        button3.setVisibility(0);
        this.d = new Hashtable();
        this.books = new String[73];
        this.book = 0;
        this.chapter = 0;
        this.levelsMap = new HashMap<>();
        this.levels = new ArrayList<>();
        try {
            InputStream inputStreamOpen2 = getAssets().open("biblenames.xml");
            byte[] bArr2 = new byte[inputStreamOpen2.available()];
            inputStreamOpen2.read(bArr2);
            String[] strArrSplit2 = new String(bArr2).split("\n");
            this.books = new String[73];
            this.d = new Hashtable();
            for (int i2 = 0; i2 < strArrSplit2.length; i2++) {
                if (i2 < 73) {
                    System.out.println("beshooooooooooooooooooooooooo" + strArrSplit2[i2]);
                    this.d.put(Integer.valueOf(i2), strArrSplit2[i2]);
                    this.books[i2] = strArrSplit2[i2];
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        ListView listView = (ListView) findViewById(R.id.liss1);
        this.listViewFootballLegend = listView;
        listView.setBackgroundColor(0);
        this.listViewFootballLegend.setCacheColorHint(0);
        this.listViewFootballLegend.setDivider(null);
        DailyBibleOneYearListAdapter dailyBibleOneYearListAdapter = new DailyBibleOneYearListAdapter(getApplicationContext(), R.layout.row_agpya_item, this.legendList, this.books, null, -1);
        this.bibleAdapter = dailyBibleOneYearListAdapter;
        this.listViewFootballLegend.setAdapter((ListAdapter) dailyBibleOneYearListAdapter);
        this.listViewFootballLegend.setOnItemLongClickListener(new AdapterView.OnItemLongClickListener() { // from class: com.app.orsozoxi.Daily_bible.6
            @Override // android.widget.AdapterView.OnItemLongClickListener
            public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i3, long j) {
                Daily_bible.this.pos = i3;
                Daily_bible.this.highlight();
                return false;
            }
        });
        Calendar calendar = Calendar.getInstance();
        String[] strArrSplit3 = new java.sql.Date(System.currentTimeMillis()).toGMTString().split(" ");
        int i3 = calendar.get(5);
        int i4 = calendar.get(2);
        String str = strArrSplit3[1];
        updateData(i3 + "", getmonth(i4 + 1));
        this.yearr = calendar.get(1);
        this.monthh = calendar.get(2);
        this.dayy = calendar.get(5);
        this.dailysearch.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Daily_bible.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Daily_bible.this.showDialog(999);
            }
        });
    }

    public List<Bible> loading(int i, String str) throws Throwable {
        ArrayList arrayList;
        String[] strArr;
        int i2;
        String str2;
        String str3;
        String str4;
        String str5;
        ArrayList arrayList2;
        String str6;
        String str7;
        ArrayList arrayList3;
        int iIntValue;
        int iIntValue2;
        String str8;
        String str9;
        String str10;
        String str11;
        ArrayList arrayList4;
        ArrayList arrayList5;
        int iIntValue3;
        int iIntValue4;
        int i3;
        String str12;
        String str13;
        String str14;
        String str15;
        String str16 = CustomCopticTextView.TWO_CHINESE_BLANK;
        String str17 = "+++";
        ArrayList arrayList6 = new ArrayList();
        try {
            InputStream inputStreamOpen = getAssets().open("daily_bible.xml");
            byte[] bArr = new byte[inputStreamOpen.available()];
            inputStreamOpen.read(bArr);
            String[] strArrSplit = new String(bArr).split("\\r?\\n");
            System.out.println("beshooooooooooooooooooooooooolrnght" + strArrSplit.length);
            String str18 = "";
            String str19 = str18;
            String str20 = str19;
            String str21 = str20;
            String str22 = str21;
            int i4 = 0;
            int iIntValue5 = 0;
            while (i4 < strArrSplit.length) {
                if (strArrSplit[i4].equals("")) {
                    str16 = str16;
                    arrayList5 = arrayList6;
                    strArr = strArrSplit;
                    i2 = i4;
                    str2 = str19;
                    str3 = str20;
                } else {
                    boolean zEquals = strArrSplit[i4].equals(str17);
                    strArr = strArrSplit;
                    i2 = i4;
                    str2 = str19;
                    str3 = str20;
                    String str23 = "kamel";
                    ArrayList arrayList7 = arrayList6;
                    String str24 = LanguageTag.SEP;
                    String str25 = "naas";
                    String str26 = "found";
                    Object obj = AppEventsConstants.EVENT_PARAM_VALUE_NO;
                    String str27 = "<br>";
                    String str28 = "dis:";
                    int i5 = 1;
                    try {
                        if (zEquals) {
                            str4 = str28;
                            str5 = "from:";
                        } else {
                            try {
                                if (strArr[i2].contains(str17)) {
                                    str4 = str28;
                                    str5 = "from:";
                                } else {
                                    if (!strArr[i2].contains(Marker.ANY_NON_NULL_MARKER)) {
                                        try {
                                            if (strArr[i2].contains(str16)) {
                                                strArr[i2].replace(str16, " ");
                                            }
                                            String[] strArrSplit2 = strArr[i2].split(" ");
                                            str18 = strArrSplit2[1];
                                            System.out.println("month:-" + str18);
                                            iIntValue5 = Integer.valueOf(strArrSplit2[0]).intValue();
                                            str16 = str16;
                                            str17 = str17;
                                            str19 = str2;
                                            str20 = str3;
                                            arrayList3 = arrayList7;
                                        } catch (IOException e) {
                                            e = e;
                                            arrayList = arrayList7;
                                            e.printStackTrace();
                                            return arrayList;
                                        }
                                    } else if (strArr[i2].equals(Marker.ANY_NON_NULL_MARKER)) {
                                        str16 = str16;
                                        System.out.println("yarabbb" + i + "yarab" + str + "dd" + iIntValue5 + "dd" + str18);
                                        if (i == iIntValue5 && str.equals(str18)) {
                                            int iIntValue6 = Integer.valueOf(str2).intValue() - 1;
                                            int iIntValue7 = Integer.valueOf(str3).intValue() - 1;
                                            String str29 = iIntValue6 + Marker.ANY_NON_NULL_MARKER + iIntValue7;
                                            System.out.println("key" + str29);
                                            if (str21.equals("") || str22.equals("")) {
                                                System.out.println("key2" + str29);
                                                iIntValue3 = 0;
                                                iIntValue4 = 0;
                                            } else {
                                                iIntValue3 = Integer.valueOf(str21).intValue() - 1;
                                                iIntValue4 = Integer.valueOf(str22).intValue() - 1;
                                                System.out.println("key1" + str29 + "from:" + iIntValue3 + "to" + iIntValue4);
                                            }
                                            new ArrayList();
                                            try {
                                                loadinmapp(choosebook(iIntValue6), iIntValue6, iIntValue7);
                                                Iterator<Map.Entry<String, ArrayList<String>>> it2 = this.levelsMap.entrySet().iterator();
                                                String str30 = "";
                                                while (it2.hasNext()) {
                                                    Map.Entry<String, ArrayList<String>> next = it2.next();
                                                    int i6 = iIntValue6;
                                                    String key = next.getKey();
                                                    Iterator<Map.Entry<String, ArrayList<String>>> it3 = it2;
                                                    PrintStream printStream = System.out;
                                                    String str31 = str30;
                                                    StringBuilder sb = new StringBuilder();
                                                    int i7 = iIntValue3;
                                                    String str32 = str28;
                                                    sb.append(str32);
                                                    sb.append(str29);
                                                    sb.append(str32);
                                                    sb.append(key);
                                                    printStream.println(sb.toString());
                                                    obj = obj;
                                                    if (key.equals(obj)) {
                                                        PrintStream printStream2 = System.out;
                                                        StringBuilder sb2 = new StringBuilder();
                                                        str13 = str26;
                                                        sb2.append(str13);
                                                        sb2.append(str29);
                                                        printStream2.println(sb2.toString());
                                                        ArrayList<String> value = next.getValue();
                                                        int iIntValue8 = Integer.valueOf(str3).intValue();
                                                        if (str21.equals("") || str22.equals("")) {
                                                            arrayList4 = arrayList7;
                                                            str12 = str25;
                                                            String str33 = str23;
                                                            System.out.println(str33);
                                                            str23 = str33;
                                                            StringBuilder sb3 = new StringBuilder();
                                                            String[] strArr2 = this.books;
                                                            Integer.valueOf(i6).getClass();
                                                            sb3.append(strArr2[i6]);
                                                            sb3.append(iIntValue8);
                                                            arrayList4.add(new Bible("", sb3.toString()));
                                                        } else {
                                                            String str34 = str25;
                                                            System.out.println(str34);
                                                            StringBuilder sb4 = new StringBuilder();
                                                            str12 = str34;
                                                            String[] strArr3 = this.books;
                                                            Integer.valueOf(i6).getClass();
                                                            sb4.append(strArr3[i6]);
                                                            sb4.append(str22);
                                                            String str35 = str24;
                                                            sb4.append(str35);
                                                            sb4.append(str21);
                                                            str24 = str35;
                                                            sb4.append(":");
                                                            sb4.append(iIntValue8);
                                                            arrayList4 = arrayList7;
                                                            try {
                                                                arrayList4.add(new Bible("", sb4.toString()));
                                                            } catch (IOException e2) {
                                                                e = e2;
                                                                arrayList = arrayList4;
                                                                e.printStackTrace();
                                                                return arrayList;
                                                            }
                                                        }
                                                        Iterator<String> it4 = value.iterator();
                                                        int i8 = 0;
                                                        str30 = str31;
                                                        int i9 = i7;
                                                        while (it4.hasNext()) {
                                                            Iterator<String> it5 = it4;
                                                            String next2 = it4.next();
                                                            if (str21.equals("") || str22.equals("")) {
                                                                iIntValue4 = iIntValue4;
                                                                int i10 = i8;
                                                                str15 = str27;
                                                                System.out.println("key" + next2);
                                                                str30 = str30 + next2 + str15;
                                                                arrayList4.add(new Bible(String.valueOf(i5), next2));
                                                                i5++;
                                                                i8 = i10;
                                                                i9 = i9;
                                                            } else {
                                                                if (i8 >= i9) {
                                                                    StringBuilder sb5 = new StringBuilder();
                                                                    sb5.append(str30);
                                                                    sb5.append(next2);
                                                                    String str36 = str27;
                                                                    sb5.append(str36);
                                                                    String string = sb5.toString();
                                                                    if (i9 <= iIntValue4) {
                                                                        System.out.println("fromto" + i9);
                                                                        i9++;
                                                                        arrayList4.add(new Bible(String.valueOf(i9), next2));
                                                                        str15 = str36;
                                                                    } else {
                                                                        str15 = str36;
                                                                    }
                                                                    str30 = string;
                                                                } else {
                                                                    iIntValue4 = iIntValue4;
                                                                    str15 = str27;
                                                                }
                                                                i8++;
                                                            }
                                                            str27 = str15;
                                                            it4 = it5;
                                                            iIntValue4 = iIntValue4;
                                                        }
                                                        i3 = iIntValue4;
                                                        str14 = str27;
                                                        i7 = i9;
                                                    } else {
                                                        i3 = iIntValue4;
                                                        arrayList4 = arrayList7;
                                                        str12 = str25;
                                                        str13 = str26;
                                                        str14 = str27;
                                                        str29 = str29;
                                                        str30 = str31;
                                                    }
                                                    str27 = str14;
                                                    it2 = it3;
                                                    str26 = str13;
                                                    str29 = str29;
                                                    str25 = str12;
                                                    iIntValue4 = i3;
                                                    arrayList7 = arrayList4;
                                                    str28 = str32;
                                                    iIntValue6 = i6;
                                                    iIntValue3 = i7;
                                                }
                                                arrayList5 = arrayList7;
                                            } catch (IOException e3) {
                                                e = e3;
                                                arrayList4 = arrayList7;
                                                arrayList = arrayList4;
                                                e.printStackTrace();
                                                return arrayList;
                                            }
                                        } else {
                                            arrayList5 = arrayList7;
                                        }
                                        arrayList3 = arrayList5;
                                        str19 = str2;
                                        str20 = str3;
                                    } else {
                                        str16 = str16;
                                        str17 = str17;
                                        String[] strArrSplit3 = strArr[i2].split("\\+");
                                        str19 = strArrSplit3[0];
                                        str20 = strArrSplit3[1];
                                        if (strArrSplit3.length == 4) {
                                            str21 = strArrSplit3[2];
                                            System.out.println("sizeee" + strArrSplit3.length);
                                            str22 = strArrSplit3[3];
                                            arrayList3 = arrayList7;
                                        } else {
                                            arrayList3 = arrayList7;
                                            str21 = "";
                                            str22 = str21;
                                        }
                                    }
                                    i4 = i2 + 1;
                                    arrayList6 = arrayList3;
                                    strArrSplit = strArr;
                                    str16 = str16;
                                    str17 = str17;
                                }
                            } catch (IOException e4) {
                                e = e4;
                            }
                        }
                        System.out.println("yarabbb" + i + "yarab" + str + "dd" + iIntValue5 + "dd" + str18);
                        if (i == iIntValue5 && str.equals(str18)) {
                            int iIntValue9 = Integer.valueOf(str2).intValue() - 1;
                            int iIntValue10 = Integer.valueOf(str3).intValue() - 1;
                            String str37 = iIntValue9 + Marker.ANY_NON_NULL_MARKER + iIntValue10;
                            System.out.println("key" + str37);
                            if (str21.equals("") || str22.equals("")) {
                                System.out.println("key2" + str37);
                                iIntValue = 0;
                                iIntValue2 = 0;
                            } else {
                                iIntValue = Integer.valueOf(str21).intValue() - 1;
                                iIntValue2 = Integer.valueOf(str22).intValue() - 1;
                                System.out.println("key1" + str37 + str5 + iIntValue + "to" + iIntValue2);
                            }
                            new ArrayList();
                            Daily_bible daily_bible = this;
                            daily_bible.loadinmapp(daily_bible.choosebook(iIntValue9), iIntValue9, iIntValue10);
                            Iterator<Map.Entry<String, ArrayList<String>>> it6 = daily_bible.levelsMap.entrySet().iterator();
                            String string2 = "";
                            while (it6.hasNext()) {
                                Map.Entry<String, ArrayList<String>> next3 = it6.next();
                                String key2 = next3.getKey();
                                PrintStream printStream3 = System.out;
                                StringBuilder sb6 = new StringBuilder();
                                String str38 = str4;
                                sb6.append(str38);
                                sb6.append(str37);
                                sb6.append(str38);
                                sb6.append(key2);
                                printStream3.println(sb6.toString());
                                obj = obj;
                                if (key2.equals(obj)) {
                                    PrintStream printStream4 = System.out;
                                    StringBuilder sb7 = new StringBuilder();
                                    str9 = str6;
                                    sb7.append(str9);
                                    sb7.append(str37);
                                    printStream4.println(sb7.toString());
                                    ArrayList<String> value2 = next3.getValue();
                                    int iIntValue11 = Integer.valueOf(str3).intValue();
                                    if (str21.equals("") || str22.equals("")) {
                                        str10 = str25;
                                        arrayList = arrayList2;
                                        str8 = str23;
                                        System.out.println(str8);
                                        StringBuilder sb8 = new StringBuilder();
                                        String[] strArr4 = daily_bible.books;
                                        Integer.valueOf(iIntValue9).getClass();
                                        sb8.append(strArr4[iIntValue9]);
                                        sb8.append(iIntValue11);
                                        arrayList.add(new Bible("", sb8.toString()));
                                    } else {
                                        String str39 = str25;
                                        System.out.println(str39);
                                        str10 = str39;
                                        StringBuilder sb9 = new StringBuilder();
                                        String[] strArr5 = daily_bible.books;
                                        Integer.valueOf(iIntValue9).getClass();
                                        sb9.append(strArr5[iIntValue9]);
                                        sb9.append(str22);
                                        String str40 = str24;
                                        sb9.append(str40);
                                        sb9.append(str21);
                                        str24 = str40;
                                        sb9.append(":");
                                        sb9.append(iIntValue11);
                                        arrayList = arrayList2;
                                        try {
                                            arrayList.add(new Bible("", sb9.toString()));
                                            str8 = str23;
                                        } catch (IOException e5) {
                                            e = e5;
                                            e.printStackTrace();
                                            return arrayList;
                                        }
                                    }
                                    Iterator<String> it7 = value2.iterator();
                                    int i11 = 0;
                                    while (it7.hasNext()) {
                                        String next4 = it7.next();
                                        if (str21.equals("") || str22.equals("")) {
                                            it7 = it7;
                                            str11 = str7;
                                            System.out.println("key" + next4);
                                            arrayList.add(new Bible(String.valueOf(i5), next4));
                                            i5++;
                                            string2 = string2 + next4 + str11;
                                        } else {
                                            if (i11 >= iIntValue) {
                                                StringBuilder sb10 = new StringBuilder();
                                                sb10.append(string2);
                                                sb10.append(next4);
                                                str11 = str7;
                                                sb10.append(str11);
                                                string2 = sb10.toString();
                                                if (iIntValue <= iIntValue2) {
                                                    System.out.println("fromto" + iIntValue);
                                                    iIntValue++;
                                                    arrayList.add(new Bible(String.valueOf(iIntValue), next4));
                                                }
                                            } else {
                                                str11 = str7;
                                            }
                                            i11++;
                                        }
                                        str7 = str11;
                                        it7 = it7;
                                    }
                                } else {
                                    it6 = it6;
                                    str8 = str23;
                                    str9 = str6;
                                    str10 = str25;
                                    str38 = str38;
                                    arrayList = arrayList2;
                                    str37 = str37;
                                }
                                String str41 = str38;
                                str25 = str10;
                                str4 = str41;
                                daily_bible = this;
                                str7 = str7;
                                str23 = str8;
                                str37 = str37;
                                it6 = it6;
                                str6 = str9;
                                arrayList2 = arrayList;
                            }
                        }
                        arrayList3 = arrayList2;
                        System.out.println(DbHelper.KEY_ATTACHMENT_SIZE + arrayList3.size());
                        str18 = "";
                        str19 = str18;
                        str20 = str19;
                        str21 = str20;
                        str22 = str21;
                        iIntValue5 = 0;
                        i4 = i2 + 1;
                        arrayList6 = arrayList3;
                        strArrSplit = strArr;
                        str16 = str16;
                        str17 = str17;
                    } catch (IOException e6) {
                        e = e6;
                        arrayList = arrayList2;
                    }
                    str17 = str17;
                    arrayList2 = arrayList7;
                    str6 = str26;
                    str7 = str27;
                }
                arrayList3 = arrayList5;
                str19 = str2;
                str20 = str3;
                i4 = i2 + 1;
                arrayList6 = arrayList3;
                strArrSplit = strArr;
                str16 = str16;
                str17 = str17;
            }
            return arrayList6;
        } catch (IOException e7) {
            e = e7;
            arrayList = arrayList6;
        }
    }

    @Override // android.app.Activity
    protected Dialog onCreateDialog(int i) {
        if (i != 999) {
            return null;
        }
        System.out.println("monthhdialog" + this.monthh + "++" + this.yearr + "==" + this.dayy);
        return new DatePickerDialog(this, this.datePickerListener, this.yearr, this.monthh, this.dayy);
    }

    public String getmonth(int i) {
        if (i == 1) {
            return "jan";
        }
        if (i == 2) {
            return "feb";
        }
        if (i == 3) {
            return "mar";
        }
        if (i == 4) {
            return "apr";
        }
        if (i == 5) {
            return "may";
        }
        if (i == 6) {
            return "jun";
        }
        if (i == 7) {
            return "jul";
        }
        if (i == 8) {
            return "aug";
        }
        if (i == 9) {
            return "sep";
        }
        if (i == 10) {
            return "oct";
        }
        if (i == 11) {
            return "nov";
        }
        if (i == 12) {
            return "dec";
        }
        return "";
    }

    public void highlight() {
        ArrayList<String> arrayList;
        String nick = this.legendList.get((int) this.listViewFootballLegend.getAdapter().getItemId(this.pos)).getNick();
        highlightAyat highlightayat = (highlightAyat) new SavePrefs((Activity) this, (Class<?>) highlightAyat.class).load();
        if (highlightayat != null) {
            arrayList = highlightayat.getAyat();
        } else {
            arrayList = new ArrayList<>();
        }
        boolean z = false;
        for (int i = 0; i < arrayList.size(); i++) {
            if (arrayList.get(i).equals(nick)) {
                arrayList.remove(i);
                z = true;
            }
        }
        if (!z) {
            arrayList.add(nick);
        }
        if (((highlightAyat) new SavePrefs((Activity) this, (Class<?>) highlightAyat.class).load()) != null) {
            SavePrefs savePrefs = new SavePrefs((Activity) this, (Class<?>) highlightAyat.class);
            highlightAyat highlightayat2 = new highlightAyat();
            highlightayat2.setAyat(arrayList);
            savePrefs.save(highlightayat2);
        } else {
            SavePrefs savePrefs2 = new SavePrefs((Activity) this, (Class<?>) highlightAyat.class);
            highlightAyat highlightayat3 = new highlightAyat();
            highlightayat3.setAyat(arrayList);
            savePrefs2.save(highlightayat3);
        }
        this.bibleAdapter.notifyDataSetChanged();
    }

    public void playSong() {
        try {
            this.mp.setLooping(true);
            this.mp.start();
            this.playmusic.setBackgroundResource(R.drawable.btn_play);
        } catch (IllegalArgumentException e) {
            e.printStackTrace();
        } catch (IllegalStateException e2) {
            e2.printStackTrace();
        }
    }

    @Override // android.media.MediaPlayer.OnCompletionListener
    public void onCompletion(MediaPlayer mediaPlayer) {
        playSong();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        this.mp.stop();
        super.onDestroy();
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

    /* JADX INFO: Access modifiers changed from: private */
    public void updateData(final String str, final String str2) {
        findViewById(R.id.progress).setVisibility(0);
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.Daily_bible$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m7265lambda$updateData$0$comapporsozoxiDaily_bible(str, str2);
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.Daily_bible$$ExternalSyntheticLambda1
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) throws Exception {
                this.f$0.m7266lambda$updateData$1$comapporsozoxiDaily_bible((List) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$updateData$0$com-app-orsozoxi-Daily_bible, reason: not valid java name */
    /* synthetic */ List m7265lambda$updateData$0$comapporsozoxiDaily_bible(String str, String str2) throws Exception {
        return loading(Integer.valueOf(str).intValue(), str2);
    }

    /* JADX INFO: renamed from: lambda$updateData$1$com-app-orsozoxi-Daily_bible, reason: not valid java name */
    /* synthetic */ void m7266lambda$updateData$1$comapporsozoxiDaily_bible(List list) throws Exception {
        this.legendList.addAll(list);
        findViewById(R.id.progress).setVisibility(8);
        this.bibleAdapter.notifyDataSetChanged();
        this.listViewFootballLegend.setSelection(0);
        NestedScrollView2 nestedScrollView2 = (NestedScrollView2) findViewById(R.id.v_nested);
        WhiteBackgroundActivition whiteBackgroundActivition = (WhiteBackgroundActivition) new SavePrefs((Activity) this, (Class<?>) WhiteBackgroundActivition.class).load();
        if (whiteBackgroundActivition != null) {
            if (!whiteBackgroundActivition.isWhiteBackground()) {
                nestedScrollView2.setBackgroundResource(2131230865);
                return;
            } else {
                nestedScrollView2.setBackgroundColor(Color.parseColor("#ffffff"));
                return;
            }
        }
        nestedScrollView2.setBackgroundResource(2131230865);
    }

    /* JADX WARN: Code duplicated, block: B:252:0x07b1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public String[] updatelistOld(int i, int i2) throws Throwable {
        InputStream inputStreamOpen;
        AssetManager assets = getAssets();
        int i3 = i2 + 1;
        InputStream inputStream = null;
        String str = "";
        try {
            if (i == 0) {
                str = "mybible/old/01-Takwen/" + i3 + ".txt";
            } else if (i == 1) {
                str = "mybible/old/02-Khrog/" + i3 + ".txt";
            } else if (i == 2) {
                str = "mybible/old/03-Laween/" + i3 + ".txt";
            } else if (i == 3) {
                str = "mybible/old/04-Addad/" + i3 + ".txt";
            } else if (i == 4) {
                str = "mybible/old/05-Tasnya/" + i3 + ".txt";
            } else if (i == 5) {
                str = "mybible/old/06-Yasho3/" + i3 + ".txt";
            } else if (i == 6) {
                str = "mybible/old/07-Kodah/" + i3 + ".txt";
            } else if (i == 7) {
                str = "mybible/old/08-Ra3os/" + i3 + ".txt";
            } else if (i == 8) {
                str = "mybible/old/09-Samuel1/" + i3 + ".txt";
            } else if (i == 9) {
                str = "mybible/old/10-Samuel2/" + i3 + ".txt";
            } else if (i == 10) {
                str = "mybible/old/11-Mlokk1/" + i3 + ".txt";
            } else if (i == 11) {
                str = "mybible/old/12-Mlokk2/" + i3 + ".txt";
            } else if (i == 12) {
                str = "mybible/old/13-AkhbarAyam1/" + i3 + ".txt";
            } else if (i == 13) {
                str = "mybible/old/14-AkhbarAyam2/" + i3 + ".txt";
            } else if (i == 14) {
                str = "mybible/old/15-Ezra/" + i3 + ".txt";
            } else if (i == 15) {
                str = "mybible/old/16-Na7amya/" + i3 + ".txt";
            } else if (i == 16) {
                str = "mybible/old/17-Tobya/" + i3 + ".txt";
            } else if (i == 17) {
                str = "mybible/old/18-Yahodet/" + i3 + ".txt";
            } else if (i == 18) {
                str = "mybible/old/19-Aster/" + i3 + ".txt";
            } else if (i == 19) {
                str = "mybible/old/20-Ayob/" + i3 + ".txt";
            } else if (i == 20) {
                str = "mybible/old/21-Psalms/" + i3 + ".txt";
            } else if (i == 21) {
                str = "mybible/old/22-Amsal/" + i3 + ".txt";
            } else if (i == 22) {
                str = "mybible/old/23-Gam3a/" + i3 + ".txt";
            } else if (i == 23) {
                str = "mybible/old/24-NashedElAnshad/" + i3 + ".txt";
            } else if (i == 24) {
                str = "mybible/old/25-7ekma/" + i3 + ".txt";
            } else if (i == 25) {
                str = "mybible/old/26-Yasho3EbnSira5/" + i3 + ".txt";
            } else if (i == 26) {
                str = "mybible/old/27-Ash3ya/" + i3 + ".txt";
            } else if (i == 27) {
                str = "mybible/old/28-Armya/" + i3 + ".txt";
            } else if (i == 28) {
                str = "mybible/old/29-MarasyArmya/" + i3 + ".txt";
            } else if (i == 29) {
                str = "mybible/old/30-Baroo5/" + i3 + ".txt";
            } else if (i == 30) {
                str = "mybible/old/31-Ezkial/" + i3 + ".txt";
            } else if (i == 31) {
                str = "mybible/old/32-Daniel/" + i3 + ".txt";
            } else if (i == 32) {
                str = "mybible/old/33-Hosa3/" + i3 + ".txt";
            } else if (i == 33) {
                str = "mybible/old/34-Uoyel/" + i3 + ".txt";
            } else if (i == 34) {
                str = "mybible/old/35-Amous/" + i3 + ".txt";
            } else if (i == 35) {
                str = "mybible/old/36-Obadiah/" + i3 + ".txt";
            } else if (i == 36) {
                str = "mybible/old/37-Younan/" + i3 + ".txt";
            } else if (i == 37) {
                str = "mybible/old/38-Mikha/" + i3 + ".txt";
            } else if (i == 38) {
                str = "mybible/old/39-Na7oum/" + i3 + ".txt";
            } else if (i == 39) {
                str = "mybible/old/40-Habakouk/" + i3 + ".txt";
            } else if (i == 40) {
                str = "mybible/old/41-Saphnia/" + i3 + ".txt";
            } else if (i == 41) {
                str = "mybible/old/42-Heggi/" + i3 + ".txt";
            } else if (i == 42) {
                str = "mybible/old/43-Zakaria/" + i3 + ".txt";
            } else if (i == 43) {
                str = "mybible/old/44-Malakhy/" + i3 + ".txt";
            } else if (i == 44) {
                str = "mybible/old/45-Makabyeen1/" + i3 + ".txt";
            } else if (i == 45) {
                str = "mybible/old/46-Makabyeen2/" + i3 + ".txt";
            }
            if (i == 46) {
                str = "mybible/new/47-Matta/" + i3 + ".txt";
            } else if (i == 47) {
                str = "mybible/new/48-Morkos/" + i3 + ".txt";
            } else if (i == 48) {
                str = "mybible/new/49-Loka/" + i3 + ".txt";
            } else if (i == 49) {
                str = "mybible/new/50-Yo7ana/" + i3 + ".txt";
            } else if (i == 50) {
                str = "mybible/new/51-A3mal/" + i3 + ".txt";
            } else if (i == 51) {
                str = "mybible/new/52-Romia/" + i3 + ".txt";
            } else if (i == 52) {
                str = "mybible/new/53-Koronsos1/" + i3 + ".txt";
            } else if (i == 53) {
                str = "mybible/new/54-Koronsos2/" + i3 + ".txt";
            } else if (i == 54) {
                str = "mybible/new/55-Ghalatia/" + i3 + ".txt";
            } else if (i == 55) {
                str = "mybible/new/56-Afasos/" + i3 + ".txt";
            } else if (i == 56) {
                str = "mybible/new/57-Philipy/" + i3 + ".txt";
            } else if (i == 57) {
                str = "mybible/new/58-Kolosy/" + i3 + ".txt";
            } else if (i == 58) {
                str = "mybible/new/59-Tsaloneky1/" + i3 + ".txt";
            } else if (i == 59) {
                str = "mybible/new/60-Tsaloneky2/" + i3 + ".txt";
            } else if (i == 60) {
                str = "mybible/new/61-Timosawes1/" + i3 + ".txt";
            } else if (i == 61) {
                str = "mybible/new/62-Timosawes2/" + i3 + ".txt";
            } else if (i == 62) {
                str = "mybible/new/63-Titues/" + i3 + ".txt";
            } else if (i == 63) {
                str = "mybible/new/64-Philimon/" + i3 + ".txt";
            } else if (i == 64) {
                str = "mybible/new/65-Abranyen/" + i3 + ".txt";
            } else if (i == 65) {
                str = "mybible/new/66-Yaquob/" + i3 + ".txt";
            } else if (i == 66) {
                str = "mybible/new/67-Botros1/" + i3 + ".txt";
            } else if (i == 67) {
                str = "mybible/new/68-Botros2/" + i3 + ".txt";
            } else if (i == 68) {
                str = "mybible/new/69-You7ana1/" + i3 + ".txt";
            } else if (i == 69) {
                str = "mybible/new/70-You7ana2/" + i3 + ".txt";
            } else if (i == 70) {
                str = "mybible/new/71-You7ana3/" + i3 + ".txt";
            } else if (i == 71) {
                str = "mybible/new/72-Yahouza/" + i3 + ".txt";
            } else if (i == 72) {
                str = "mybible/new/73-RoyaYou7ana/" + i3 + ".txt";
            }
            inputStreamOpen = assets.open(str);
            try {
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
            } catch (Throwable th) {
                th = th;
                inputStream = inputStreamOpen;
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (IOException unused3) {
                    }
                }
                throw th;
            }
        } catch (IOException e2) {
            e = e2;
            inputStreamOpen = null;
        } catch (Throwable th2) {
            th = th2;
            if (inputStream != null) {
                inputStream.close();
            }
            throw th;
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

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        AppLeftSlider.setCurrentActivity(this);
        super.onResume();
    }

    private void initFloating() {
        FloatingActionMenu floatingActionMenu = (FloatingActionMenu) findViewById(R.id.menu_options);
        this.mHomeFloatingActionMenu = floatingActionMenu;
        floatingActionMenu.setIconAnimated(false);
        this.mHomeFloatingActionMenu.setClosedOnTouchOutside(true);
        this.mHomeFloatingActionMenu.setOnMenuButtonClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Daily_bible.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Daily_bible.this.mHomeFloatingActionMenu.toggle(true);
            }
        });
        findViewById(R.id.fb_copy).setOnClickListener(this);
        findViewById(R.id.fb_highlight).setOnClickListener(this);
        findViewById(R.id.fb_share).setOnClickListener(this);
        findViewById(R.id.fb_ask).setOnClickListener(this);
        findViewById(R.id.fb_intro).setOnClickListener(this);
        findViewById(R.id.fb_show_colored).setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int itemId = (int) this.listViewFootballLegend.getAdapter().getItemId(this.pos);
        NestedScrollView2 nestedScrollView2 = (NestedScrollView2) findViewById(R.id.v_nested);
        int i = 0;
        switch (view.getId()) {
            case R.id.fb_ask /* 2131296668 */:
                this.mHomeFloatingActionMenu.toggle(false);
                nestedScrollView2.scrollTo(0, 0);
                this.asksSpin.performClick();
                break;
            case R.id.fb_copy /* 2131296669 */:
                this.mHomeFloatingActionMenu.toggle(false);
                String nick = this.legendList.get(itemId).getNick();
                while (i < this.legendList.size()) {
                    nick = nick + "\n" + this.legendList.get(i).getNick();
                    i++;
                }
                app.copyText(this, nick);
                break;
            case R.id.fb_highlight /* 2131296673 */:
                this.mHomeFloatingActionMenu.toggle(false);
                Toast.makeText(getApplicationContext(), R.string.plz_long_press, 1).show();
                break;
            case R.id.fb_intro /* 2131296674 */:
                this.mHomeFloatingActionMenu.toggle(false);
                nestedScrollView2.scrollTo(0, 0);
                this.introSpin.performClick();
                break;
            case R.id.fb_share /* 2131296678 */:
                this.mHomeFloatingActionMenu.toggle(false);
                String str = "";
                while (i < this.legendList.size()) {
                    str = str + "\n" + this.legendList.get(i).getNick();
                    i++;
                }
                app.shareText(this, str);
                break;
            case R.id.fb_show_colored /* 2131296680 */:
                this.mHomeFloatingActionMenu.toggle(false);
                startActivity(new Intent(this, (Class<?>) ShowHighlightsActivity.class));
                break;
        }
    }
}
