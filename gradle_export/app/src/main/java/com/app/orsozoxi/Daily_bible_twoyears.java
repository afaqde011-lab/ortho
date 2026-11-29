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
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Adapters.daily_BibleListAdapter;
import com.app.orsozoxi.Beans.Bible;
import com.app.orsozoxi.Beans.WhiteBackgroundActivition;
import com.app.orsozoxi.Beans.highlightAyat;
import com.app.orsozoxi.Others.SavePrefs;
import com.app.orsozoxi.Others.checksim;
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
public class Daily_bible_twoyears extends BaseActivity implements MediaPlayer.OnCompletionListener, View.OnClickListener {
    static final int DATE_DIALOG_ID = 999;
    private Spinner asksSpin;
    daily_BibleListAdapter bibleAdapter;
    String[] books;
    private Context ctx;
    Dictionary<Integer, String> d;
    Button dailysearch;
    private int dayy;
    int def;
    private GestureDetector gestureDetector;
    AdapterView.AdapterContextMenuInfo info;
    private Spinner introSpin;
    List<Bible> legendList;
    ArrayList<String> levels;
    HashMap<String, ArrayList<String>> levelsMap;
    private ListView listViewFootballLegend;
    private FloatingActionMenu mHomeFloatingActionMenu;
    private int monthh;
    MediaPlayer mp;
    Button playmusic;
    Button search;
    private int yearr;
    int book = 0;
    int chapter = 0;
    int pos = 0;
    private final int CONTEXT_MENU_ID = 1;
    private boolean sp1 = false;
    private boolean sp2 = false;
    private AdapterView.OnItemLongClickListener itemLongClickHandler = new AdapterView.OnItemLongClickListener() { // from class: com.app.orsozoxi.Daily_bible_twoyears.7
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            Daily_bible_twoyears.this.pos = i;
            Daily_bible_twoyears.this.highlight();
            return true;
        }
    };
    private DatePickerDialog.OnDateSetListener datePickerListener = new DatePickerDialog.OnDateSetListener() { // from class: com.app.orsozoxi.Daily_bible_twoyears.8
        @Override // android.app.DatePickerDialog.OnDateSetListener
        public void onDateSet(DatePicker datePicker, int i, int i2, int i3) {
            Daily_bible_twoyears.this.yearr = i;
            Daily_bible_twoyears.this.monthh = i2;
            Daily_bible_twoyears.this.dayy = i3;
            Daily_bible_twoyears.this.legendList.clear();
            Daily_bible_twoyears.this.bibleAdapter.notifyDataSetChanged();
            System.out.println("monthh" + Daily_bible_twoyears.this.monthh);
            Daily_bible_twoyears daily_bible_twoyears = Daily_bible_twoyears.this;
            String str = Daily_bible_twoyears.this.dayy + "";
            Daily_bible_twoyears daily_bible_twoyears2 = Daily_bible_twoyears.this;
            daily_bible_twoyears.updateData(str, daily_bible_twoyears2.getmonth(daily_bible_twoyears2.monthh + 1), "" + Daily_bible_twoyears.this.yearr);
        }
    };
    String bookPath = "";
    int bookPathChapters = 0;

    @Override // com.app.orsozoxi.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_daily_bible);
        this.ctx = this;
        ((TextView) findViewById(R.id.tv_header_title)).setText(R.string.t_bible_two_years);
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) { // from class: com.app.orsozoxi.Daily_bible_twoyears.1
            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                if (Daily_bible_twoyears.this.mHomeFloatingActionMenu.isOpened()) {
                    Daily_bible_twoyears.this.mHomeFloatingActionMenu.toggle(true);
                } else {
                    setEnabled(false);
                    Daily_bible_twoyears.this.getOnBackPressedDispatcher().onBackPressed();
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
            this.asksSpin.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.app.orsozoxi.Daily_bible_twoyears.2
                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onNothingSelected(AdapterView<?> adapterView) {
                }

                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
                    try {
                        InputStream inputStreamOpen2 = Daily_bible_twoyears.this.getAssets().open("daily/asks.xml");
                        byte[] bArr2 = new byte[inputStreamOpen2.available()];
                        inputStreamOpen2.read(bArr2);
                        String str = new String(bArr2);
                        int i3 = i2 + 1;
                        String str2 = "A+" + i3;
                        if (i3 >= 6 && i3 < 47) {
                            Toast.makeText(Daily_bible_twoyears.this.getApplicationContext(), R.string.no_questions, 1).show();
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
                        if (!Daily_bible_twoyears.this.sp1) {
                            Daily_bible_twoyears.this.sp1 = true;
                            return;
                        }
                        Intent intent = new Intent(Daily_bible_twoyears.this, (Class<?>) TafserActivity.class);
                        intent.putExtra("tafser", str3.replace("+++", ""));
                        intent.putStringArrayListExtra("tafserList", null);
                        intent.putExtra("title", "أسئله على " + Daily_bible_twoyears.this.books[i2]);
                        Daily_bible_twoyears.this.startActivity(intent);
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            });
            this.introSpin.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.app.orsozoxi.Daily_bible_twoyears.3
                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onNothingSelected(AdapterView<?> adapterView) {
                }

                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
                    try {
                        InputStream inputStreamOpen2 = Daily_bible_twoyears.this.getAssets().open("daily/intro.xml");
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
                        if (!Daily_bible_twoyears.this.sp2) {
                            Daily_bible_twoyears.this.sp2 = true;
                            return;
                        }
                        Intent intent = new Intent(Daily_bible_twoyears.this, (Class<?>) TafserActivity.class);
                        intent.putExtra("tafser", str2.replace("+++", ""));
                        intent.putStringArrayListExtra("tafserList", null);
                        intent.putExtra("title", "مقدمة " + Daily_bible_twoyears.this.books[i2]);
                        Daily_bible_twoyears.this.startActivity(intent);
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            });
        } catch (IOException unused) {
        }
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Daily_bible_twoyears.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        new SimpleDateFormat("dd-MM-yyyy").format(new Date());
        this.mp = MediaPlayer.create(getApplicationContext(), R.raw.music);
        Button button2 = (Button) findViewById(R.id.btn_play_music);
        this.playmusic = button2;
        button2.setVisibility(0);
        this.playmusic.setBackgroundResource(R.drawable.btn_play);
        this.playmusic.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Daily_bible_twoyears.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (!Daily_bible_twoyears.this.mp.isPlaying()) {
                    Daily_bible_twoyears daily_bible_twoyears = Daily_bible_twoyears.this;
                    MediaPlayer mediaPlayerCreate = MediaPlayer.create(daily_bible_twoyears.getApplicationContext(), R.raw.music);
                    daily_bible_twoyears.mp = mediaPlayerCreate;
                    daily_bible_twoyears.mp = mediaPlayerCreate;
                    Daily_bible_twoyears.this.playSong();
                    Daily_bible_twoyears.this.playmusic.setBackgroundResource(R.drawable.btn_pause);
                    return;
                }
                Daily_bible_twoyears.this.playmusic.setBackgroundResource(R.drawable.btn_play);
                Daily_bible_twoyears.this.mp.stop();
            }
        });
        getWindow().addFlags(128);
        new checksim();
        getResources();
        this.legendList = new ArrayList();
        this.dailysearch = (Button) findViewById(R.id.dailyysea);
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
        daily_BibleListAdapter daily_biblelistadapter = new daily_BibleListAdapter(getApplicationContext(), R.layout.row_agpya_item, this.legendList, this.books, null, -1);
        this.bibleAdapter = daily_biblelistadapter;
        this.listViewFootballLegend.setAdapter((ListAdapter) daily_biblelistadapter);
        this.listViewFootballLegend.setOnItemLongClickListener(this.itemLongClickHandler);
        Calendar calendar = Calendar.getInstance();
        String[] strArrSplit3 = new java.sql.Date(System.currentTimeMillis()).toGMTString().split(" ");
        int i3 = calendar.get(5);
        int i4 = calendar.get(2);
        int i5 = calendar.get(1);
        String str = strArrSplit3[1];
        updateData(i3 + "", getmonth(i4 + 1), i5 + "");
        this.yearr = calendar.get(1);
        this.monthh = calendar.get(2);
        this.dayy = calendar.get(5);
        this.dailysearch.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Daily_bible_twoyears.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Daily_bible_twoyears.this.showDialog(999);
            }
        });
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

    public List<Bible> loading(int i, String str, int i2) throws Throwable {
        String str2;
        char c;
        String[] strArr;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        String str11;
        String str12;
        String str13;
        String str14;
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
        int i3;
        int i4;
        int i5;
        String str25;
        String str26;
        String str27;
        ArrayList<String> arrayList;
        int i6;
        int i7;
        int i8;
        String str28;
        String str29;
        String str30;
        String str31;
        String str32;
        Daily_bible_twoyears daily_bible_twoyears = this;
        ArrayList arrayList2 = new ArrayList();
        char c2 = 2;
        int i9 = i2 % 2;
        if (i9 != 0 && str.equals("jan")) {
            str2 = "daily/jan1.xml";
        } else if (i9 != 0 && str.equals("feb")) {
            str2 = "daily/feb1.xml";
        } else if (i9 != 0 && str.equals("mar")) {
            str2 = "daily/mar1.xml";
        } else if (i9 != 0 && str.equals("apr")) {
            str2 = "daily/apr1.xml";
        } else if (i9 != 0 && str.equals("may")) {
            str2 = "daily/may1.xml";
        } else if (i9 != 0 && str.equals("jun")) {
            str2 = "daily/june1.xml";
        } else if (i9 != 0 && str.equals("jul")) {
            str2 = "daily/july1.xml";
        } else if (i9 != 0 && str.equals("aug")) {
            str2 = "daily/aug1.xml";
        } else if (i9 != 0 && str.equals("sep")) {
            str2 = "daily/sep1.xml";
        } else if (i9 != 0 && str.equals("oct")) {
            str2 = "daily/oct1.xml";
        } else if (i9 != 0 && str.equals("nov")) {
            str2 = "daily/nov1.xml";
        } else {
            str2 = (i9 == 0 || !str.equals("dec")) ? "" : "daily/dec1.xml";
        }
        if (i9 == 0 && str.equals("jan")) {
            str2 = "daily/jan2.xml";
        } else if (i9 == 0 && str.equals("feb")) {
            str2 = "daily/feb2.xml";
        } else if (i9 == 0 && str.equals("mar")) {
            str2 = "daily/mar2.xml";
        } else if (i9 == 0 && str.equals("apr")) {
            str2 = "daily/apr2.xml";
        } else if (i9 == 0 && str.equals("may")) {
            str2 = "daily/may2.xml";
        } else if (i9 == 0 && str.equals("jun")) {
            str2 = "daily/june2.xml";
        } else if (i9 == 0 && str.equals("jul")) {
            str2 = "daily/july2.xml";
        } else if (i9 == 0 && str.equals("aug")) {
            str2 = "daily/aug2.xml";
        } else if (i9 == 0 && str.equals("sep")) {
            str2 = "daily/sep2.xml";
        } else if (i9 == 0 && str.equals("oct")) {
            str2 = "daily/oct2.xml";
        } else if (i9 == 0 && str.equals("nov")) {
            str2 = "daily/nov2.xml";
        } else if (i9 == 0 && str.equals("dec")) {
            str2 = "daily/dec2.xml";
        }
        if (!str2.equals("")) {
            try {
                InputStream inputStreamOpen = daily_bible_twoyears.getAssets().open(str2);
                byte[] bArr = new byte[inputStreamOpen.available()];
                inputStreamOpen.read(bArr);
                String[] strArrSplit = new String(bArr).split("\n");
                System.out.println("beshooooooooooooooooooooooooolrnght" + strArrSplit.length);
                int i10 = 0;
                boolean z = false;
                int i11 = 0;
                int i12 = 1;
                boolean z2 = false;
                boolean z3 = false;
                while (true) {
                    int length = strArrSplit.length;
                    c = c2;
                    boolean z4 = z;
                    i12 = i12;
                    boolean z5 = z2;
                    boolean z6 = z3;
                    strArr = strArrSplit;
                    str3 = "sizeee";
                    str4 = ":";
                    str5 = "naas";
                    str6 = "yarab";
                    str7 = "dis:";
                    str8 = "yarabbb";
                    str9 = "to";
                    str10 = "الفترة الصباحية";
                    str11 = "from:";
                    str12 = "@b";
                    str13 = "key1";
                    str14 = Marker.ANY_NON_NULL_MARKER;
                    str15 = " ";
                    str16 = "+++";
                    if (i10 >= length) {
                        break;
                    }
                    String strTrim = strArr[i10].replaceAll(" ", "").trim();
                    if (strTrim.equals("")) {
                        i7 = i10;
                        i8 = i11;
                    } else {
                        i7 = i10;
                        if ((strTrim.contains(DateFormat.NUM_MONTH) || strTrim.contains(DateFormat.MINUTE)) && i == i11) {
                            if (z4) {
                                z = z4;
                            } else {
                                arrayList2.add(new Bible("", "الفترة الصباحية"));
                                z = true;
                            }
                            daily_bible_twoyears.addIntroAndAsks(strTrim, arrayList2, true);
                            i12 = i12;
                            z2 = z5;
                            z3 = z6;
                        } else if (!strTrim.contains(Marker.ANY_NON_NULL_MARKER) && !strTrim.contains("@b")) {
                            i12++;
                            z = z4;
                            i11 = i12;
                            z2 = z5;
                            z3 = true;
                        } else if (strTrim.contains("@b")) {
                            z = z4;
                            i12 = i12;
                            z3 = z6;
                            z2 = true;
                        } else if (strTrim.contains(Marker.ANY_NON_NULL_MARKER) && !strTrim.contains("+++")) {
                            String[] strArrSplit2 = strTrim.split("\\+");
                            String strReplaceAll = strArrSplit2[0].replaceAll(" ", "");
                            String strReplaceAll2 = strArrSplit2[1].replaceAll(" ", "");
                            if (strArrSplit2.length == 4) {
                                str30 = strArrSplit2[c];
                                str28 = strReplaceAll2;
                                System.out.println("sizeee" + strArrSplit2.length);
                                str29 = strArrSplit2[3];
                            } else {
                                str28 = strReplaceAll2;
                                if (strArrSplit2.length == 3) {
                                    str30 = strArrSplit2[c];
                                    System.out.println("sizeee" + strArrSplit2.length);
                                    str29 = "";
                                } else {
                                    str29 = "";
                                    str30 = str29;
                                }
                            }
                            System.out.println("yarabbb" + i + "yarab" + str + "dd" + i11);
                            if (i == i11) {
                                if (z5) {
                                    arrayList2.add(new Bible("", "الفترة المسائية"));
                                    z5 = false;
                                    z4 = true;
                                } else {
                                    z4 = z4;
                                }
                                if (z6 && !z4) {
                                    arrayList2.add(new Bible("", "الفترة الصباحية"));
                                    z6 = false;
                                    z4 = true;
                                }
                                int i13 = Integer.parseInt(strReplaceAll) - 1;
                                int i14 = Integer.parseInt(str28) - 1;
                                String str33 = i13 + Marker.ANY_NON_NULL_MARKER + i14;
                                System.out.println("key" + str33);
                                if (!str30.equals("") && !str29.equals("")) {
                                    int i15 = Integer.parseInt(str30) - 1;
                                    int i16 = Integer.parseInt(str29) - 1;
                                    PrintStream printStream = System.out;
                                    StringBuilder sb = new StringBuilder();
                                    i8 = i11;
                                    sb.append(str13);
                                    sb.append(str33);
                                    sb.append(str11);
                                    sb.append(i15);
                                    sb.append(str9);
                                    sb.append(i16);
                                    printStream.println(sb.toString());
                                } else {
                                    i8 = i11;
                                    if (!str30.equals("") && str29.equals("")) {
                                        int i17 = Integer.parseInt(str30) - 1;
                                        System.out.println(str13 + str33 + str11 + i17 + str9 + 0);
                                    } else {
                                        System.out.println("key2" + str33);
                                    }
                                }
                                new ArrayList();
                                daily_bible_twoyears.loadinmapp(daily_bible_twoyears.choosebook(i13), i13, i14);
                                for (Map.Entry<String, ArrayList<String>> entry : daily_bible_twoyears.levelsMap.entrySet()) {
                                    String key = entry.getKey();
                                    PrintStream printStream2 = System.out;
                                    StringBuilder sb2 = new StringBuilder();
                                    String str34 = str7;
                                    sb2.append(str34);
                                    sb2.append(str33);
                                    sb2.append(str34);
                                    sb2.append(key);
                                    printStream2.println(sb2.toString());
                                    if (key.equals(AppEventsConstants.EVENT_PARAM_VALUE_NO)) {
                                        System.out.println("found" + str33);
                                        entry.getValue();
                                        int i18 = Integer.parseInt(str28);
                                        if (!str30.equals("") && !str29.equals("")) {
                                            str32 = str5;
                                            System.out.println(str32);
                                            StringBuilder sb3 = new StringBuilder();
                                            sb3.append(daily_bible_twoyears.books[i13]);
                                            sb3.append(str29);
                                            sb3.append(LanguageTag.SEP);
                                            sb3.append(str30);
                                            str31 = str4;
                                            sb3.append(str31);
                                            sb3.append(i18);
                                            arrayList2.add(new Bible("", sb3.toString()));
                                        } else {
                                            str31 = str4;
                                            str32 = str5;
                                            if (!str30.equals("") && str29.equals("")) {
                                                System.out.println(str32);
                                                arrayList2.add(new Bible("", daily_bible_twoyears.books[i13] + str30 + str31 + i18));
                                            } else {
                                                System.out.println("kamel");
                                                arrayList2.add(new Bible("", daily_bible_twoyears.books[i13] + i18));
                                            }
                                        }
                                        str5 = str32;
                                        str7 = str34;
                                        str29 = str29;
                                        str4 = str31;
                                    } else {
                                        str31 = str4;
                                        str32 = str5;
                                    }
                                    str5 = str32;
                                    str7 = str34;
                                    str29 = str29;
                                    str4 = str31;
                                }
                            } else {
                                i8 = i11;
                            }
                            z = z4;
                            z2 = z5;
                            z3 = z6;
                            i11 = i8;
                        } else {
                            i8 = i11;
                            if (strTrim.equals("+++") || strTrim.contains("+++")) {
                                System.out.println("yarabbb" + i + "yarab" + str + "dd" + i8);
                                PrintStream printStream3 = System.out;
                                StringBuilder sb4 = new StringBuilder();
                                sb4.append(DbHelper.KEY_ATTACHMENT_SIZE);
                                sb4.append(arrayList2.size());
                                printStream3.println(sb4.toString());
                                z = z4;
                                i12 = i12;
                                i11 = 0;
                                z2 = false;
                                z3 = false;
                            }
                        }
                        i10 = i7 + 1;
                        c2 = c;
                        strArrSplit = strArr;
                    }
                    z = z4;
                    z2 = z5;
                    z3 = z6;
                    i11 = i8;
                    i10 = i7 + 1;
                    c2 = c;
                    strArrSplit = strArr;
                }
                String str35 = str4;
                String str36 = str5;
                String str37 = str7;
                String str38 = "dd";
                arrayList2.add(new Bible("", "+++"));
                String str39 = "key";
                int i19 = 0;
                int i20 = 0;
                boolean z7 = false;
                boolean z8 = false;
                int i21 = 1;
                boolean z9 = false;
                while (true) {
                    str38 = str38;
                    String[] strArr2 = strArr;
                    if (i19 >= strArr2.length) {
                        break;
                    }
                    String strTrim2 = strArr2[i19].replaceAll(str15, "").trim();
                    if (strTrim2.equals("")) {
                        str16 = str16;
                        str15 = str15;
                        str3 = str3;
                        strArr = strArr2;
                        str18 = str8;
                        i19 = i19;
                        str10 = str10;
                        str12 = str12;
                        i20 = i20;
                        str13 = str13;
                        str39 = str39;
                        str19 = str38;
                        str35 = str35;
                        str36 = str36;
                        str20 = str6;
                        str14 = str14;
                        str17 = str9;
                    } else {
                        strArr = strArr2;
                        if ((strTrim2.contains(DateFormat.NUM_MONTH) || strTrim2.contains(DateFormat.MINUTE)) && i == i20) {
                            if (!z9) {
                                arrayList2.add(new Bible("", str10));
                                z9 = true;
                            }
                            daily_bible_twoyears.addIntroAndAsks(strTrim2, arrayList2, false);
                        } else {
                            if (!strTrim2.contains(str14) && !strTrim2.contains(str12)) {
                                str16 = str16;
                                str15 = str15;
                                str3 = str3;
                                str6 = str6;
                                str8 = str8;
                                i19 = i19;
                                str10 = str10;
                                str12 = str12;
                                i20 = i21;
                                str13 = str13;
                                str39 = str39;
                                str38 = str38;
                                str35 = str35;
                                str36 = str36;
                                z8 = true;
                                i21++;
                                str14 = str14;
                                str17 = str9;
                            } else if (strTrim2.contains(str12)) {
                                z7 = true;
                            } else if (strTrim2.contains(str14) && !strTrim2.contains(str16)) {
                                String[] strArrSplit3 = strTrim2.split("\\+");
                                String strReplaceAll3 = strArrSplit3[0].replaceAll(str15, "");
                                String strReplaceAll4 = strArrSplit3[1].replaceAll(str15, "");
                                str15 = str15;
                                if (strArrSplit3.length == 4) {
                                    String str40 = strArrSplit3[c];
                                    System.out.println(str3 + strArrSplit3.length);
                                    str22 = strArrSplit3[3];
                                    str21 = str40;
                                } else {
                                    str21 = "";
                                    str22 = str21;
                                }
                                String str41 = str21;
                                if (strArrSplit3.length == 3) {
                                    String str42 = strArrSplit3[c];
                                    str41 = str42;
                                    System.out.println(str3 + strArrSplit3.length);
                                }
                                String str43 = str41;
                                PrintStream printStream4 = System.out;
                                StringBuilder sb5 = new StringBuilder();
                                sb5.append(str8);
                                sb5.append(i);
                                sb5.append(str6);
                                str3 = str3;
                                sb5.append(str);
                                str12 = str12;
                                str19 = str38;
                                sb5.append(str19);
                                sb5.append(i20);
                                printStream4.println(sb5.toString());
                                if (i == i20) {
                                    if (z7) {
                                        arrayList2.add(new Bible("", "الفترة المسائية"));
                                        z7 = false;
                                        z9 = true;
                                    }
                                    if (z8 && !z9) {
                                        arrayList2.add(new Bible("", str10));
                                        z8 = false;
                                        z9 = true;
                                    }
                                    int i22 = Integer.parseInt(strReplaceAll3) - 1;
                                    int i23 = Integer.parseInt(strReplaceAll4) - 1;
                                    String str44 = i22 + str14 + i23;
                                    PrintStream printStream5 = System.out;
                                    StringBuilder sb6 = new StringBuilder();
                                    str39 = str39;
                                    sb6.append(str39);
                                    sb6.append(str44);
                                    printStream5.println(sb6.toString());
                                    if (!str43.equals("") && !str22.equals("")) {
                                        int i24 = Integer.parseInt(str43) - 1;
                                        i5 = Integer.parseInt(str22) - 1;
                                        PrintStream printStream6 = System.out;
                                        str20 = str6;
                                        StringBuilder sb7 = new StringBuilder();
                                        str18 = str8;
                                        str24 = str13;
                                        sb7.append(str24);
                                        sb7.append(str44);
                                        str23 = str16;
                                        String str45 = str11;
                                        sb7.append(str45);
                                        sb7.append(i24);
                                        str17 = str9;
                                        sb7.append(str17);
                                        sb7.append(i5);
                                        printStream6.println(sb7.toString());
                                        i4 = i24;
                                        i3 = 1;
                                        str11 = str45;
                                    } else {
                                        str20 = str6;
                                        str18 = str8;
                                        str17 = str9;
                                        str24 = str13;
                                        str23 = str16;
                                        String str46 = str11;
                                        if (!str43.equals("") && str22.equals("")) {
                                            i3 = 1;
                                            i4 = Integer.parseInt(str43) - 1;
                                            PrintStream printStream7 = System.out;
                                            StringBuilder sb8 = new StringBuilder();
                                            sb8.append(str24);
                                            sb8.append(str44);
                                            sb8.append(str46);
                                            sb8.append(i4);
                                            sb8.append(str17);
                                            str11 = str46;
                                            sb8.append(0);
                                            printStream7.println(sb8.toString());
                                            i5 = 0;
                                        } else {
                                            str11 = str46;
                                            i3 = 1;
                                            System.out.println("key2" + str44);
                                            i4 = 0;
                                            i5 = 0;
                                        }
                                    }
                                    new ArrayList();
                                    daily_bible_twoyears.loadinmapp(daily_bible_twoyears.choosebook(i22), i22, i23);
                                    Iterator<Map.Entry<String, ArrayList<String>>> it2 = daily_bible_twoyears.levelsMap.entrySet().iterator();
                                    int i25 = i4;
                                    String str47 = "";
                                    int i26 = i3;
                                    while (it2.hasNext()) {
                                        Map.Entry<String, ArrayList<String>> next = it2.next();
                                        String key2 = next.getKey();
                                        int i27 = i22;
                                        PrintStream printStream8 = System.out;
                                        int i28 = i26;
                                        StringBuilder sb9 = new StringBuilder();
                                        Iterator<Map.Entry<String, ArrayList<String>>> it3 = it2;
                                        String str48 = str37;
                                        sb9.append(str48);
                                        sb9.append(str44);
                                        sb9.append(str48);
                                        sb9.append(key2);
                                        printStream8.println(sb9.toString());
                                        if (key2.equals(AppEventsConstants.EVENT_PARAM_VALUE_NO)) {
                                            System.out.println("found" + str44);
                                            ArrayList<String> value = next.getValue();
                                            int i29 = Integer.parseInt(strReplaceAll4);
                                            if (!str43.equals("") && !str22.equals("")) {
                                                str37 = str48;
                                                String str49 = str36;
                                                System.out.println(str49);
                                                arrayList = value;
                                                StringBuilder sb10 = new StringBuilder();
                                                str25 = str24;
                                                sb10.append(daily_bible_twoyears.books[i27]);
                                                sb10.append(str22);
                                                sb10.append(LanguageTag.SEP);
                                                sb10.append(str43);
                                                str26 = str35;
                                                sb10.append(str26);
                                                sb10.append(i29);
                                                arrayList2.add(new Bible("", sb10.toString()));
                                                str27 = str49;
                                            } else {
                                                str37 = str48;
                                                str25 = str24;
                                                str26 = str35;
                                                String str50 = str36;
                                                arrayList = value;
                                                if (!str43.equals("") && str22.equals("")) {
                                                    System.out.println(str50);
                                                    StringBuilder sb11 = new StringBuilder();
                                                    str27 = str50;
                                                    sb11.append(daily_bible_twoyears.books[i27]);
                                                    sb11.append(str43);
                                                    sb11.append(str26);
                                                    sb11.append(i29);
                                                    arrayList2.add(new Bible("", sb11.toString()));
                                                } else {
                                                    str27 = str50;
                                                    System.out.println("kamel");
                                                    arrayList2.add(new Bible("", daily_bible_twoyears.books[i27] + i29));
                                                }
                                            }
                                            Iterator<String> it4 = arrayList.iterator();
                                            String str51 = str47;
                                            i26 = i28;
                                            int i30 = 0;
                                            while (it4.hasNext()) {
                                                String next2 = it4.next();
                                                Iterator<String> it5 = it4;
                                                if (str43.equals("") || str22.equals("")) {
                                                    i6 = i26;
                                                    if (str43.equals("") || !str22.equals("")) {
                                                        System.out.println(str39 + next2);
                                                        arrayList2.add(new Bible(String.valueOf(i6), next2));
                                                        i26 = i6 + 1;
                                                        str51 = str51 + next2 + "<br>";
                                                        i30 = i30;
                                                    } else if (i30 >= i25) {
                                                        if (i5 != -2) {
                                                            i5 = i25;
                                                        }
                                                        str51 = str51 + next2 + "<br>";
                                                        if (i25 <= i5) {
                                                            System.out.println("fromto" + i25);
                                                            i25++;
                                                            arrayList2.add(new Bible(String.valueOf(i25), next2));
                                                        }
                                                        i5 = -2;
                                                    }
                                                    it4 = it5;
                                                } else if (i30 >= i25) {
                                                    i6 = i26;
                                                    str51 = str51 + next2 + "<br>";
                                                    if (i25 <= i5) {
                                                        System.out.println("fromto" + i25);
                                                        i25++;
                                                        arrayList2.add(new Bible(String.valueOf(i25), next2));
                                                        str51 = str51;
                                                    }
                                                } else {
                                                    i6 = i26;
                                                }
                                                i30++;
                                                i26 = i6;
                                                it4 = it5;
                                            }
                                            str47 = str51;
                                        } else {
                                            str37 = str48;
                                            str25 = str24;
                                            str26 = str35;
                                            str27 = str36;
                                            i26 = i28;
                                        }
                                        daily_bible_twoyears = this;
                                        str36 = str27;
                                        i22 = i27;
                                        it2 = it3;
                                        str35 = str26;
                                        str24 = str25;
                                    }
                                    str13 = str24;
                                } else {
                                    str18 = str8;
                                    str17 = str9;
                                    str13 = str13;
                                    str39 = str39;
                                    str23 = str16;
                                    str20 = str6;
                                }
                                str35 = str35;
                                str36 = str36;
                                z7 = z7;
                                str16 = str23;
                                str6 = str20;
                                i20 = i20;
                                str38 = str19;
                                str8 = str18;
                            } else {
                                str15 = str15;
                                str3 = str3;
                                str18 = str8;
                                i19 = i19;
                                str10 = str10;
                                str12 = str12;
                                i20 = i20;
                                str13 = str13;
                                str39 = str39;
                                str19 = str38;
                                str35 = str35;
                                str36 = str36;
                                str20 = str6;
                                str14 = str14;
                                str17 = str9;
                                str16 = str16;
                                if (strTrim2.equals(str16) || strTrim2.contains(str16)) {
                                    PrintStream printStream9 = System.out;
                                    StringBuilder sb12 = new StringBuilder();
                                    str8 = str18;
                                    sb12.append(str8);
                                    sb12.append(i);
                                    str6 = str20;
                                    sb12.append(str6);
                                    sb12.append(str);
                                    str38 = str19;
                                    sb12.append(str38);
                                    sb12.append(i20);
                                    printStream9.println(sb12.toString());
                                    System.out.println(DbHelper.KEY_ATTACHMENT_SIZE + arrayList2.size());
                                    i20 = 0;
                                    z7 = false;
                                    z8 = false;
                                }
                            }
                            i19++;
                            str16 = str16;
                            str6 = str6;
                            str39 = str39;
                            str9 = str17;
                            str10 = str10;
                            str14 = str14;
                            str3 = str3;
                            str36 = str36;
                            str12 = str12;
                            str13 = str13;
                            daily_bible_twoyears = this;
                            str35 = str35;
                            str8 = str8;
                            str15 = str15;
                        }
                        str14 = str14;
                        str17 = str9;
                        i19++;
                        str16 = str16;
                        str6 = str6;
                        str39 = str39;
                        str9 = str17;
                        str10 = str10;
                        str14 = str14;
                        str3 = str3;
                        str36 = str36;
                        str12 = str12;
                        str13 = str13;
                        daily_bible_twoyears = this;
                        str35 = str35;
                        str8 = str8;
                        str15 = str15;
                    }
                    str6 = str20;
                    i20 = i20;
                    str38 = str19;
                    str8 = str18;
                    i19++;
                    str16 = str16;
                    str6 = str6;
                    str39 = str39;
                    str9 = str17;
                    str10 = str10;
                    str14 = str14;
                    str3 = str3;
                    str36 = str36;
                    str12 = str12;
                    str13 = str13;
                    daily_bible_twoyears = this;
                    str35 = str35;
                    str8 = str8;
                    str15 = str15;
                }
            } catch (IOException e) {
                e.printStackTrace();
                return arrayList2;
            }
        }
        return arrayList2;
    }

    private void addIntroAndAsks(String str, List<Bible> list, boolean z) {
        try {
            InputStream inputStreamOpen = getAssets().open("daily/intro.xml");
            byte[] bArr = new byte[inputStreamOpen.available()];
            inputStreamOpen.read(bArr);
            String[] strArrSplit = new String(bArr).split("\n");
            if (z) {
                boolean z2 = false;
                for (String str2 : strArrSplit) {
                    String strTrim = str2.trim();
                    if (str.toLowerCase().equals(strTrim.toLowerCase())) {
                        z2 = true;
                    } else if (z2) {
                        list.add(new Bible("", "مقدمة" + strTrim));
                        z2 = false;
                    }
                    if (strTrim.contains("+++") && z2) {
                        break;
                    }
                }
            } else {
                boolean z3 = false;
                for (String str3 : strArrSplit) {
                    String strTrim2 = str3.trim();
                    if (str.toLowerCase().equals(strTrim2.toLowerCase())) {
                        z3 = true;
                    } else if (z3) {
                        list.add(new Bible("", strTrim2));
                    }
                    if (strTrim2.contains("+++") && z3) {
                        break;
                    }
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
            break;
        }
        try {
            InputStream inputStreamOpen2 = getAssets().open("daily/asks.xml");
            byte[] bArr2 = new byte[inputStreamOpen2.available()];
            inputStreamOpen2.read(bArr2);
            String[] strArrSplit2 = new String(bArr2).split("\n");
            if (z) {
                boolean z4 = false;
                for (String str4 : strArrSplit2) {
                    String strTrim3 = str4.trim();
                    if (str.replace(DateFormat.NUM_MONTH, "A").toLowerCase().equals(strTrim3.toLowerCase())) {
                        z4 = true;
                    } else if (z4) {
                        list.add(new Bible("", strTrim3));
                        z4 = false;
                    }
                    if (strTrim3.contains("+++") && z4) {
                        return;
                    }
                }
                return;
            }
            boolean z5 = false;
            for (String str5 : strArrSplit2) {
                String strTrim4 = str5.trim();
                if (str.replace(DateFormat.NUM_MONTH, "A").toLowerCase().equals(strTrim4.toLowerCase())) {
                    z5 = true;
                } else if (z5) {
                    list.add(new Bible("", strTrim4));
                }
                if (strTrim4.contains("+++") && z5) {
                    return;
                }
            }
        } catch (IOException e2) {
            e2.printStackTrace();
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
    public void updateData(final String str, final String str2, final String str3) {
        findViewById(R.id.progress).setVisibility(0);
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.Daily_bible_twoyears$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m7267lambda$updateData$0$comapporsozoxiDaily_bible_twoyears(str, str2, str3);
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.Daily_bible_twoyears$$ExternalSyntheticLambda1
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) throws Exception {
                this.f$0.m7268lambda$updateData$1$comapporsozoxiDaily_bible_twoyears((List) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$updateData$0$com-app-orsozoxi-Daily_bible_twoyears, reason: not valid java name */
    /* synthetic */ List m7267lambda$updateData$0$comapporsozoxiDaily_bible_twoyears(String str, String str2, String str3) throws Exception {
        return loading(Integer.valueOf(str).intValue(), str2, Integer.valueOf(str3).intValue());
    }

    /* JADX INFO: renamed from: lambda$updateData$1$com-app-orsozoxi-Daily_bible_twoyears, reason: not valid java name */
    /* synthetic */ void m7268lambda$updateData$1$comapporsozoxiDaily_bible_twoyears(List list) throws Exception {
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
        super.onResume();
    }

    private void initFloating() {
        FloatingActionMenu floatingActionMenu = (FloatingActionMenu) findViewById(R.id.menu_options);
        this.mHomeFloatingActionMenu = floatingActionMenu;
        floatingActionMenu.setIconAnimated(false);
        this.mHomeFloatingActionMenu.setClosedOnTouchOutside(true);
        this.mHomeFloatingActionMenu.setOnMenuButtonClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Daily_bible_twoyears.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Daily_bible_twoyears.this.mHomeFloatingActionMenu.toggle(true);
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
