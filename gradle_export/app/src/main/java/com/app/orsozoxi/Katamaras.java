package com.app.orsozoxi;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DatePickerDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.AssetManager;
import android.graphics.Color;
import android.media.MediaPlayer;
import android.os.Bundle;
import android.util.Log;
import android.view.GestureDetector;
import android.view.View;
import android.widget.Button;
import android.widget.DatePicker;
import android.widget.ExpandableListView;
import android.widget.ListAdapter;
import android.widget.Spinner;
import android.widget.TextView;
import androidx.activity.OnBackPressedCallback;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Adapters.bible_BibleListAdapter;
import com.app.orsozoxi.Beans.Bible;
import com.app.orsozoxi.Beans.WhiteBackgroundActivition;
import com.app.orsozoxi.KholgayBeans.KatamarasDay;
import com.app.orsozoxi.KholgayBeans.KatamarasNewItem;
import com.app.orsozoxi.Others.SavePrefs;
import com.app.orsozoxi.Others.checksim;
import com.app.orsozoxi.Views.MenuDateView;
import com.app.orsozoxi.Views.NonScrollListView;
import com.facebook.appevents.AppEventsConstants;
import com.github.clans.fab.FloatingActionMenu;
import com.hieupt.android.standalonescrollbar.StandaloneScrollBar;
import com.hieupt.android.standalonescrollbar.ViewExtensionsKt;
import com.hieupt.android.standalonescrollbar.view.NestedScrollView2;
import com.ibm.icu.text.DateFormat;
import com.ibm.icu.util.CopticCalendar;
import com.navdrawer.SimpleSideDrawer;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.schedulers.Schedulers;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintStream;
import java.sql.Date;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Dictionary;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.Callable;
import net.fortuna.ical4j.model.property.RequestStatus;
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
public class Katamaras extends BaseActivity implements MediaPlayer.OnCompletionListener, View.OnClickListener {
    static final int DATE_DIALOG_ID = 999;
    TextView arabic;
    bible_BibleListAdapter bibleAdapter;
    String[] books;
    int chaptersnumbers;
    private View content;
    TextView coptic;
    private Context ctx;
    Dictionary<Integer, String> d;
    Button dailysearch;
    private int dayy;
    TextView event;
    private GestureDetector gestureDetector;
    public KatamarasDay katamarasDay;
    List<Bible> legendList;
    ArrayList<String> levels;
    HashMap<String, ArrayList<String>> levelsMap;
    private NonScrollListView listViewFootballLegend;
    private FloatingActionMenu mHomeFloatingActionMenu;
    private MenuDateView menuDateView;
    private int monthh;
    private MediaPlayer mp;
    Button playmusic;
    Button search;
    SimpleSideDrawer slide_me;
    Spinner spinner2;
    private int yearr;
    int book = 0;
    int chapter = 0;
    int pos = 0;
    private final int CONTEXT_MENU_ID = 1;
    String ma = "مزمور عشية";
    String ba = "إنجيل عشية";
    String mb = "مزمور باكر";
    String bb = "إنجيل باكر";
    String bo = "البولس";
    String ka = "الكاثوليكون";
    String ab = "الإبركسيس";
    String m = "مزمور الإنجيل";
    String mm = "مزمور المساء";
    String b = "الإنجيل";
    String n = "النبؤات";
    int def = 0;
    private DatePickerDialog.OnDateSetListener datePickerListener = new DatePickerDialog.OnDateSetListener() { // from class: com.app.orsozoxi.Katamaras.8
        @Override // android.app.DatePickerDialog.OnDateSetListener
        public void onDateSet(DatePicker datePicker, int i, int i2, int i3) {
            Katamaras.this.yearr = i;
            Katamaras.this.monthh = i2;
            Katamaras.this.dayy = i3;
            Calendar calendar = Calendar.getInstance();
            calendar.set(11, calendar.get(11));
            Calendar calendar2 = Calendar.getInstance();
            calendar2.set(5, Katamaras.this.dayy);
            calendar2.set(2, Katamaras.this.monthh);
            calendar2.set(1, Katamaras.this.yearr);
            calendar2.set(11, calendar.get(11));
            calendar2.set(12, calendar.get(12));
            calendar2.set(13, calendar.get(13));
            int iIntValue = Integer.valueOf(((calendar2.getTimeInMillis() - calendar.getTimeInMillis()) / 86400000) + "").intValue();
            CopticCalendar copticCalendar = new CopticCalendar();
            System.out.println("dayssdayy" + Katamaras.this.dayy);
            System.out.println("dayssthatDay" + calendar2.getTime().toLocaleString());
            System.out.println("daysstoday" + calendar.getTime().toLocaleString());
            try {
                copticCalendar.setTime(new SimpleDateFormat("MMM dd , yyyy hh:mm:ss a", Locale.getDefault()).parse(calendar2.getTime().toLocaleString()));
            } catch (ParseException unused) {
                copticCalendar.set(6, copticCalendar.get(6) + iIntValue);
                copticCalendar.set(11, calendar.get(11));
                copticCalendar.set(12, calendar.get(12));
                copticCalendar.set(13, calendar.get(13));
            }
            System.out.println("dayssthatDayCoptic" + copticCalendar.getTime().toLocaleString());
            System.out.println("dayssthatDayCopticDay" + copticCalendar.get(5));
            if (!copticCalendar.getTime().toLocaleString().equals(calendar2.getTime().toLocaleString())) {
                if (copticCalendar.getTime().after(calendar2.getTime())) {
                    copticCalendar.set(6, copticCalendar.get(6) - 1);
                } else {
                    copticCalendar.set(6, copticCalendar.get(6) + 1);
                }
                System.out.println("dayssthatDayCopticUpdated" + copticCalendar.getTime().toLocaleString());
                System.out.println("dayssthatDayCopticDayUpdated" + copticCalendar.get(5));
            }
            Katamaras.this.legendList.clear();
            Katamaras.this.calculateEvents(copticCalendar.get(5), copticCalendar.get(2), copticCalendar.get(1), calendar2.get(5), calendar2.get(2), calendar2.get(1), Katamaras.this.dayOfWeek(calendar2.get(7)));
            System.out.println("monthh" + Katamaras.this.monthh);
            Katamaras.this.listViewFootballLegend.setSelection(0);
        }
    };
    public boolean isNewKatamarasFromExcel = true;
    public boolean isReadSoomKeber = false;
    private int idAndFontColumn = 0;
    private int mainTitleColumn = 1;
    private int subTitleColumn = 2;
    private int arabicColumn = 3;
    boolean isSoomKeber = false;
    boolean is7amaseen = false;
    int soomKeberDayForTafser = 1;

    @Override // android.media.MediaPlayer.OnCompletionListener
    public void onCompletion(MediaPlayer mediaPlayer) {
    }

    @Override // com.app.orsozoxi.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_katamars_main);
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) { // from class: com.app.orsozoxi.Katamaras.1
            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                if (Katamaras.this.mHomeFloatingActionMenu.isOpened()) {
                    Katamaras.this.mHomeFloatingActionMenu.toggle(true);
                } else {
                    setEnabled(false);
                    Katamaras.this.getOnBackPressedDispatcher().onBackPressed();
                }
            }
        });
        this.ma = getString(R.string.t_mzmor_ashya);
        this.ba = getString(R.string.t_engel_ashya);
        this.mb = getString(R.string.t_mzmor_baker);
        this.bb = getString(R.string.t_engel_baker);
        this.bo = getString(R.string.t_boules);
        this.ka = getString(R.string.t_kathlekon);
        this.ab = getString(R.string.t_apraksis);
        this.m = getString(R.string.t_mzmor_engel);
        this.mm = getString(R.string.t_mzmor_night);
        this.b = getString(R.string.t_the_bible);
        this.n = getString(R.string.t_predictions);
        Button button = (Button) findViewById(R.id.btn_play_music);
        this.playmusic = button;
        button.setVisibility(0);
        this.mp = MediaPlayer.create(getApplicationContext(), R.raw.music);
        this.playmusic.setBackgroundResource(R.drawable.btn_play);
        this.playmusic.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Katamaras.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (!Katamaras.this.mp.isPlaying()) {
                    Katamaras katamaras = Katamaras.this;
                    katamaras.mp = katamaras.mp = MediaPlayer.create(katamaras.getApplicationContext(), R.raw.music);
                    Katamaras.this.playSong();
                    Katamaras.this.playmusic.setBackgroundResource(R.drawable.btn_pause);
                    return;
                }
                Katamaras.this.playmusic.setBackgroundResource(R.drawable.btn_play);
                Katamaras.this.mp.pause();
            }
        });
        this.ctx = this;
        getWindow().addFlags(128);
        new checksim();
        initFloating();
        this.arabic = (TextView) findViewById(R.id.tv_arabic);
        this.coptic = (TextView) findViewById(R.id.tv_coptic);
        this.event = (TextView) findViewById(R.id.tv_event);
        NestedScrollView2 nestedScrollView2 = (NestedScrollView2) findViewById(R.id.v_nested);
        ViewExtensionsKt.attachTo((StandaloneScrollBar) findViewById(R.id.scrollbar), nestedScrollView2);
        WhiteBackgroundActivition whiteBackgroundActivition = (WhiteBackgroundActivition) new SavePrefs((Activity) this, (Class<?>) WhiteBackgroundActivition.class).load();
        if (whiteBackgroundActivition == null || !whiteBackgroundActivition.isWhiteBackground()) {
            nestedScrollView2.setBackgroundResource(2131230865);
        } else {
            this.arabic.setTextColor(Color.parseColor("#000000"));
            this.coptic.setTextColor(Color.parseColor("#000000"));
            this.event.setTextColor(Color.parseColor("#000000"));
        }
        Button button2 = (Button) findViewById(R.id.btn_slide);
        SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        this.slide_me = simpleSideDrawer;
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button2.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Katamaras.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Katamaras.this.slide_me.toggleLeftDrawer();
            }
        });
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
        } catch (IOException e) {
            e.printStackTrace();
        }
        NonScrollListView nonScrollListView = (NonScrollListView) findViewById(R.id.liss1);
        this.listViewFootballLegend = nonScrollListView;
        nonScrollListView.setBackgroundColor(0);
        this.listViewFootballLegend.setCacheColorHint(0);
        this.listViewFootballLegend.setDivider(null);
        bible_BibleListAdapter bible_biblelistadapter = new bible_BibleListAdapter(getApplicationContext(), R.layout.row_agpya_item, this.legendList, this.books, null, -1);
        this.bibleAdapter = bible_biblelistadapter;
        this.listViewFootballLegend.setAdapter((ListAdapter) bible_biblelistadapter);
        Calendar calendar = Calendar.getInstance();
        new Date(System.currentTimeMillis()).toGMTString().split(" ");
        this.yearr = calendar.get(1);
        this.monthh = calendar.get(2);
        this.dayy = calendar.get(5);
        ShowAfter5Message();
        Calendar calendar2 = Calendar.getInstance();
        Calendar calendar3 = Calendar.getInstance();
        calendar3.set(11, calendar3.get(11));
        if (calendar3.get(11) >= 17) {
            Calendar calendar4 = Calendar.getInstance();
            calendar4.set(11, calendar2.get(11));
            CopticCalendar copticCalendar = new CopticCalendar();
            calendar4.set(6, calendar4.get(6) + 1);
            copticCalendar.set(6, copticCalendar.get(6) + 1);
            calculateEvents(copticCalendar.get(5), copticCalendar.get(2), copticCalendar.get(1), calendar4.get(5), calendar4.get(2), calendar4.get(1), dayOfWeek(calendar4.get(7)));
        } else {
            Calendar calendar5 = Calendar.getInstance();
            calendar5.set(11, calendar5.get(11));
            CopticCalendar copticCalendar2 = new CopticCalendar();
            calculateEvents(copticCalendar2.get(5), copticCalendar2.get(2), copticCalendar2.get(1), calendar5.get(5), calendar5.get(2), calendar5.get(1), dayOfWeek(calendar5.get(7)));
        }
        this.dailysearch.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Katamaras.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Katamaras.this.showDialog(999);
            }
        });
        ((Button) findViewById(R.id.dailyyseaCoptic)).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Katamaras.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Katamaras.this.startActivity(new Intent(Katamaras.this, (Class<?>) SanksarCopticDataPickerActivity.class));
            }
        });
    }

    private void ShowAfter5Message() {
        katamarsReaders katamarsreaders = new katamarsReaders(this, false);
        if (Calendar.getInstance().get(11) < 17 || katamarsreaders.eidName.equals("kyama") || katamarsreaders.eidName.equals("gomaa_azema") || katamarsreaders.eidName.contains("sabt_farah") || katamarsreaders.eidName.equals("barmoon_gotas_lastday") || katamarsreaders.eidName.equals("barmoon_gotas_lastday_sun") || katamarsreaders.eidName.equals("eid_gotas") || katamarsreaders.eidName.equals("barmoon_melad_lastday") || katamarsreaders.eidName.equals("eid_melad")) {
            return;
        }
        new AlertDialog.Builder(this).setIcon(2131231367).setTitle(getString(R.string.alert_txt)).setMessage(getString(R.string.alert_5_msg)).setPositiveButton(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.app.orsozoxi.Katamaras.6
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        }).show();
    }

    private void initFloating() {
        FloatingActionMenu floatingActionMenu = (FloatingActionMenu) findViewById(R.id.menu_options);
        this.mHomeFloatingActionMenu = floatingActionMenu;
        floatingActionMenu.setIconAnimated(false);
        this.mHomeFloatingActionMenu.setClosedOnTouchOutside(true);
        this.mHomeFloatingActionMenu.setOnMenuButtonClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Katamaras.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (Katamaras.this.isSoomKeber) {
                    Katamaras.this.findViewById(R.id.menu_options).setVisibility(0);
                } else {
                    Katamaras.this.findViewById(R.id.menu_options).setVisibility(8);
                }
                Katamaras.this.mHomeFloatingActionMenu.toggle(true);
            }
        });
        findViewById(R.id.fb_tafser).setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.listViewFootballLegend.getAdapter().getItemId(this.pos);
        String str = this.event.getText().toString() + "\n" + this.arabic.getText().toString() + "\n" + this.coptic.getText().toString();
        for (int i = 0; i < this.legendList.size(); i++) {
            str = str + "\n" + this.legendList.get(i).getNick();
        }
        int id = view.getId();
        if (id == R.id.fb_copy) {
            this.mHomeFloatingActionMenu.toggle(false);
            app.copyText(this, str);
            return;
        }
        if (id == R.id.fb_share) {
            this.mHomeFloatingActionMenu.toggle(false);
            app.shareText(this, str);
        } else {
            if (id != R.id.fb_tafser) {
                return;
            }
            this.mHomeFloatingActionMenu.toggle(false);
            Intent intent = new Intent(this, (Class<?>) KatamarasTafserActivity.class);
            intent.putExtra("tafserDay", this.soomKeberDayForTafser);
            intent.putExtra("title", "تفسير قطمارس الصوم");
            startActivity(intent);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String dayOfWeek(int i) {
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

    private String dayOfWeekArabic(String str) {
        if (str.equals("Sun")) {
            return getString(R.string.sun);
        }
        if (str.equals("Mon")) {
            return getString(R.string.mon);
        }
        if (str.equals("Tue")) {
            return getString(R.string.tues);
        }
        if (str.equals("Wed")) {
            return getString(R.string.wed);
        }
        if (str.equals("Thu")) {
            return getString(R.string.thurs);
        }
        if (str.equals("Fri")) {
            return getString(R.string.fri);
        }
        return getString(R.string.satur);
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

    /* JADX WARN: Code duplicated, block: B:359:0x082b  */
    public String calculateEvents(int i, int i2, int i3, int i4, int i5, int i6, String str) {
        int i7;
        int i8;
        boolean z;
        boolean z2;
        int i9;
        String string;
        int i10;
        NestedScrollView2 nestedScrollView2 = (NestedScrollView2) findViewById(R.id.v_nested);
        WhiteBackgroundActivition whiteBackgroundActivition = (WhiteBackgroundActivition) new SavePrefs((Activity) this, (Class<?>) WhiteBackgroundActivition.class).load();
        if (whiteBackgroundActivition == null || !whiteBackgroundActivition.isWhiteBackground()) {
            nestedScrollView2.setBackgroundResource(2131230865);
        } else {
            nestedScrollView2.setBackgroundColor(Color.parseColor("#ffffff"));
        }
        this.arabic.setText(dayOfWeekArabic(str) + " " + i4 + " " + getmonthArabic(i5 + 1) + " " + i6);
        TextView textView = this.coptic;
        StringBuilder sb = new StringBuilder();
        sb.append(i);
        sb.append(" ");
        sb.append(getmonthCoptic(i2 + 1));
        sb.append(" ");
        sb.append(i3);
        textView.setText(sb.toString());
        Calendar calendar = Calendar.getInstance();
        calendar.set(1, i6);
        calendar.set(2, i5);
        calendar.set(5, i4);
        Log.d("cal", "cal " + calendar.getTime().toString());
        Log.d("cal", "cal gmt " + calendar.getTime().toGMTString());
        Calendar orthodoxEaster = getOrthodoxEaster(i6);
        int i11 = orthodoxEaster.get(5);
        int i12 = orthodoxEaster.get(2);
        if (i6 == orthodoxEaster.get(1) && i5 == i12 && i4 == i11) {
            load7maseenData("1");
            this.event.setText(R.string.e_kyama);
            return "read eid kyama";
        }
        Calendar orthodoxEaster2 = getOrthodoxEaster(i6);
        orthodoxEaster2.set(6, orthodoxEaster2.get(6) - 69);
        String string2 = "";
        Log.d("cal", "" + orthodoxEaster2.getTime().toString());
        Calendar orthodoxEaster3 = getOrthodoxEaster(i6);
        orthodoxEaster3.set(6, orthodoxEaster3.get(6) + (-66));
        if (((isCalendarsEqual(calendar, orthodoxEaster2) == 0 || calendar.compareTo(orthodoxEaster2) == 1) && calendar.compareTo(orthodoxEaster3) == -1) || calendar.compareTo(orthodoxEaster3) == 0) {
            if (i2 == 5 && i == 8) {
                loadingAyam(8, 5);
                this.event.setText(R.string.e_jesus_inside_hykal);
                return "read d7'ol jesus el hykal from ayam katamars";
            }
            int i13 = (calendar.get(6) - orthodoxEaster2.get(6)) + 1;
            loadYounanData(i13 + "", RequestStatus.SUCCESS);
            if (str.equals("Thu")) {
                this.event.setText(R.string.e_fes7_younan);
            } else {
                this.event.setText(R.string.e_soom_younan);
            }
            return "read yunan we are in day=" + i13;
        }
        Calendar orthodoxEaster4 = getOrthodoxEaster(i6);
        orthodoxEaster4.set(6, orthodoxEaster4.get(6) - 57);
        Calendar orthodoxEaster5 = getOrthodoxEaster(i6);
        orthodoxEaster5.set(6, orthodoxEaster5.get(6) - 9);
        if ((isCalendarsEqual(calendar, orthodoxEaster4) == 0 || calendar.compareTo(orthodoxEaster4) == 1) && calendar.compareTo(getOrthodoxEaster(i6)) == -1) {
            int i14 = (calendar.get(6) - orthodoxEaster4.get(6)) + 1;
            if (i14 < 50 && i == 29 && i2 == 6) {
                loadSoomData("60", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_beshara);
                return "read eid el beshara from katamars el ayam";
            }
            if (i14 < 49 && i == 10 && i2 == 6) {
                loadSoomData("61", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_saleb);
                return "read eid el saleb";
            }
            if (i14 == 1) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_sabet_refa3_soom_kbier);
            } else if (i14 == 2) {
                if (i2 == 5 && i == 8) {
                    loadingAyam(8, 5);
                    Log.d("orso", "orsoعيد  دخول السيد المسيح الهيكل");
                    this.event.setText(getString(R.string.e_jesus_inside_hykal) + "\n" + getString(R.string.e_a7ad_refa3_soom_kbier));
                    return "read d7'ol jesus el hykal from ayam katamars";
                }
                this.event.setText(R.string.e_a7ad_refa3_soom_kbier);
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
            } else if (i14 == 9) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_a7ad_konoz);
            } else if (i14 == 16) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_a7ad_tagroba);
            } else if (i14 == 23) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_a7ad_ebn_dal);
            } else if (i14 == 30) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_a7ad_samrya);
            } else if (i14 == 37) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_a7ad_m7la3);
            } else if (i14 == 44) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_a7ad_mwlood_3maa);
            } else if (i14 == 49) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_gomat_7etam);
            } else if (i14 == 50) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_sabt_laazer);
            } else if (i14 == 51) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_a7ad_shaneen);
            } else if (i14 == 52) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_mon_bas7a);
            } else if (i14 == 53) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_tue_bas7a);
            } else if (i14 == 54) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_wed_bas7a);
            } else if (i14 == 55) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_khames_ahd);
            } else if (i14 == 56) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_gomaa_azema);
            } else if (i14 == 57) {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                this.event.setText(R.string.e_sabt_farah);
            } else {
                loadSoomData(i14 + "", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                if (i14 == 3 || i14 == 10 || i14 == 17 || i14 == 24 || i14 == 31 || i14 == 38 || i14 == 45) {
                    string2 = getString(R.string.e_mon);
                } else if (i14 == 4 || i14 == 11 || i14 == 18 || i14 == 25 || i14 == 32 || i14 == 39 || i14 == 46) {
                    string2 = getString(R.string.e_tue);
                } else if (i14 == 5 || i14 == 12 || i14 == 19 || i14 == 26 || i14 == 33 || i14 == 40 || i14 == 47) {
                    string2 = getString(R.string.e_wed);
                } else if (i14 == 6 || i14 == 13 || i14 == 20 || i14 == 27 || i14 == 34 || i14 == 41 || i14 == 48) {
                    string2 = getString(R.string.e_thur);
                } else if (i14 == 7 || i14 == 14 || i14 == 21 || i14 == 28 || i14 == 35 || i14 == 42) {
                    string2 = getString(R.string.e_fri);
                } else if (i14 == 8 || i14 == 15 || i14 == 22 || i14 == 29 || i14 == 36 || i14 == 43) {
                    string2 = getString(R.string.e_sat);
                }
                if (i14 >= 3 && i14 <= 8) {
                    string2 = string2 + " " + getString(R.string.e_week1);
                } else if (i14 >= 10 && i14 <= 15) {
                    string2 = string2 + " " + getString(R.string.e_week2);
                } else if (i14 >= 17 && i14 <= 22) {
                    string2 = string2 + " " + getString(R.string.e_week3);
                } else if (i14 >= 24 && i14 <= 29) {
                    string2 = string2 + " " + getString(R.string.e_week4);
                } else if (i14 >= 31 && i14 <= 36) {
                    string2 = string2 + " " + getString(R.string.e_week5);
                } else if (i14 >= 38 && i14 <= 43) {
                    string2 = string2 + " " + getString(R.string.e_week6);
                } else if (i14 >= 45) {
                    string2 = string2 + " " + getString(R.string.e_week7);
                }
                this.event.setText(string2);
            }
            return "read soom kyama we are in day=" + i14;
        }
        Calendar orthodoxEaster6 = getOrthodoxEaster(i6);
        orthodoxEaster6.set(6, orthodoxEaster6.get(6) + 1);
        Calendar orthodoxEaster7 = getOrthodoxEaster(i6);
        orthodoxEaster7.set(6, orthodoxEaster7.get(6) + 49);
        if (((isCalendarsEqual(calendar, orthodoxEaster6) == 0 || calendar.compareTo(orthodoxEaster6) == 1) && calendar.compareTo(orthodoxEaster7) == -1) || isCalendarsEqual(calendar, orthodoxEaster7) == 0) {
            int i15 = (calendar.get(6) - orthodoxEaster6.get(6)) + 2;
            load7maseenData(i15 + "");
            if (i15 == 40) {
                this.event.setText(R.string.e_sood);
            } else if (i15 == 50) {
                this.event.setText(R.string.e_helol);
            } else {
                this.event.setText(R.string.e_7maseen);
            }
            if (i15 != 51) {
                return "read from katmars el kamaseen we are in day=" + i15;
            }
        }
        if (Integer.valueOf(String.valueOf(i3).substring(2, 4)).intValue() % 4 == 0) {
            i7 = 3;
            if (i2 == 3) {
                if (i == 27) {
                    loadingAyam(28, 3);
                    this.event.setText(R.string.e_barmoon_melad);
                    return "read barmoon 28 kiahk instead of 27kiahk";
                }
                if (i == 28 || i == 29) {
                    loadingAyam(29, 3);
                    this.event.setText(R.string.e_melad);
                    return "read 29 kiahk";
                }
                if (i == 27 && str.equals("Fri")) {
                    loadingAyam(28, 3);
                    this.event.setText(R.string.e_barmoon_melad);
                    return "read barmon melad 28 kiahk";
                }
                if (i == 30 && i2 == 3 && str.equals("Sun")) {
                    loadingAyam(30, 3);
                    this.event.setText(getString(R.string.e_melad_second_day));
                    return "read 30 kiahk";
                }
                if (i == 26 && str.equals("Fri")) {
                    loadingAyam(28, 3);
                    this.event.setText(R.string.e_barmoon_melad);
                    return "read barmon melad 28 kiahk";
                }
                i7 = 3;
                if (i == 27 && str.equals("Sat")) {
                    loadingAyam(28, 3);
                    this.event.setText(R.string.e_barmoon_melad);
                    return "read barmon melad 28 kiahk";
                }
                if (i == 25 && str.equals("Fri")) {
                    loadingAyam(28, 3);
                    this.event.setText(R.string.e_barmoon_melad);
                    return "read barmon melad 28 kiahk";
                }
                if (i == 26 && str.equals("Sat")) {
                    loadingAyam(28, 3);
                    this.event.setText(R.string.e_barmoon_melad);
                    return "read barmon melad 28 kiahk";
                }
                if (i == 27 && str.equals("Sun")) {
                    loadingAyam(28, 3);
                    this.event.setText(R.string.e_barmoon_melad);
                    return "read barmon melad 28 kiahk";
                }
            }
        } else {
            i7 = 3;
        }
        if (i2 == i7 && i == 28 && str.equals("Fri")) {
            loadingAyam(28, i7);
            this.event.setText(R.string.e_barmoon_melad);
            return "read barmon melad 28 kiahk";
        }
        if (i == 30 && i2 == i7 && str.equals("Sun")) {
            loadingAyam(30, i7);
            this.event.setText(getString(R.string.e_melad_second_day));
            return "read 30 kiahk";
        }
        if (i2 == i7 && i == 27 && str.equals("Fri")) {
            loadingAyam(28, i7);
            this.event.setText(R.string.e_barmoon_melad);
            return "read barmon melad 28 kiahk";
        }
        if (i2 == i7 && i == 28 && str.equals("Sat")) {
            loadingAyam(28, i7);
            this.event.setText(R.string.e_barmoon_melad);
            return "read barmon melad 28 kiahk";
        }
        if (i2 == i7 && i == 29 && str.equals("Sun")) {
            loadingAyam(29, i7);
            this.event.setText(R.string.e_melad);
            return "read 29 kiahk";
        }
        if (i2 == i7 && i == 26 && str.equals("Fri")) {
            loadingAyam(28, i7);
            this.event.setText(R.string.e_barmoon_melad);
            return "read barmon melad 28 kiahk";
        }
        if (i2 == i7 && i == 27 && str.equals("Sat")) {
            loadingAyam(28, i7);
            this.event.setText(R.string.e_barmoon_melad);
            return "read barmon melad 28 kiahk";
        }
        if (i2 == i7 && i == 28 && str.equals("Sun")) {
            loadingAyam(28, i7);
            this.event.setText(R.string.e_barmoon_melad);
            return "read barmon melad 28 kiahk";
        }
        if (i2 == 2 || i2 == i7) {
            CopticCalendar copticCalendar = new CopticCalendar();
            copticCalendar.set(5, 1);
            copticCalendar.set(2, i7);
            copticCalendar.set(1, i3);
            if (dayOfWeek(copticCalendar.get(7)).equals("Mon")) {
                z = true;
                i8 = 4;
                z2 = false;
            } else {
                if (dayOfWeek(copticCalendar.get(7)).equals("Tue")) {
                    i8 = 4;
                    if (Integer.valueOf(String.valueOf(i3).substring(2, 4)).intValue() % 4 == 0) {
                        z = false;
                        z2 = true;
                    }
                } else {
                    i8 = 4;
                }
                z = false;
                z2 = false;
            }
        } else {
            i8 = 4;
            z = false;
            z2 = false;
        }
        if (i2 == i8 && i == 9 && str.equals("Fri")) {
            loadingAyam(10, i8);
            this.event.setText(R.string.e_barmoon_gotas);
            return "read barmon eid 7'otas 10 tobak";
        }
        if (i2 == i8 && i == 10 && str.equals("Sat")) {
            this.event.setText(R.string.e_barmoon_gotas);
            loadingAyam(10, i8);
            return "read barmon eid 7'otas 10 toba";
        }
        if (i2 == i8 && i == 8 && str.equals("Fri")) {
            this.event.setText(R.string.e_barmoon_gotas);
            loadingAyam(10, i8);
            return "read barmon eid 7'otas 10 toba";
        }
        if (i2 == i8 && i == 9 && str.equals("Sat")) {
            this.event.setText(R.string.e_barmoon_gotas);
            loadingAyam(10, i8);
            return "read barmon eid 7'otas 10 toba";
        }
        if (i2 == i8 && i == 10 && str.equals("Sun")) {
            this.event.setText(R.string.e_barmoon_gotas);
            loadingAyam(10, i8);
            return "read barmon eid 7'otas 10 toba";
        }
        if (i2 == 0 && i > 16 && i < 20) {
            this.event.setText(R.string.e_saleb);
            loadingAyam(i, i2);
            return "";
        }
        if (!str.equals("Sun")) {
            if (i == 29 && i2 == 3) {
                this.event.setText(R.string.e_melad);
            } else if (i == 28 && i2 == 3) {
                this.event.setText(R.string.e_barmoon_melad);
            } else if (i == 6 && i2 == 4) {
                this.event.setText(R.string.e_7etan);
            } else if (i == 10 && i2 == 4) {
                this.event.setText(R.string.e_barmoon_gotas);
            } else if (i == 11 && i2 == 4) {
                this.event.setText(R.string.e_gotas);
            } else if (i == 12 && i2 == 4) {
                this.event.setText(R.string.e_gotas_second_day);
            } else if (i == 13 && i2 == 4) {
                this.event.setText(R.string.e_ors_kana_galel);
            } else if (i == 21 && i2 == 4) {
                this.event.setText(R.string.e_3dra_tzkar_ny7ah);
            } else if (i == 8 && i2 == 5) {
                this.event.setText(R.string.e_jesus_inside_hykal);
            } else if (i == 10 && i2 == 6) {
                this.event.setText(R.string.e_saleb_zohor);
            } else if (i == 29 && i2 == 6) {
                this.event.setText(R.string.e_beshara);
            } else if (i == 24 && i2 == 8) {
                this.event.setText(R.string.e_jesus_inside_masr);
            } else if (i == 1 && i2 == 11) {
                this.event.setText(R.string.e_3dra_soom);
            } else if (i == 13 && i2 == 11) {
                this.event.setText(R.string.e_tagaly);
            } else if (i == 16 && i2 == 11) {
                this.event.setText(R.string.e_gasad_3dra_sood);
            } else if (i == 1 && i2 == 0) {
                this.event.setText(R.string.e_nayrooz);
            } else if (i == 17 && i2 == 0) {
                this.event.setText(R.string.e_saleb);
            } else {
                if (i == 16) {
                    i9 = 2;
                    if (i2 == 2) {
                        this.event.setText(R.string.e_soom_melad_start);
                    }
                } else {
                    i9 = 2;
                }
                if ((i > 16 && i2 == i9) || (i < 28 && i2 == 3)) {
                    this.event.setText(R.string.e_soom_melad);
                } else if (i == 30 && i2 == 3) {
                    this.event.setText(getString(R.string.e_melad_second_day));
                } else {
                    this.event.setText(R.string.e_katamars_ayam);
                }
            }
            loadingAyam(i, i2);
            return "read from katamars ayam";
        }
        if (i == 6 && i2 == 4) {
            this.event.setText(R.string.e_7etan);
            loadingAyam(6, 4);
            return "read 7'tan";
        }
        if (i == 11 && i2 == 4) {
            this.event.setText(R.string.e_gotas);
            loadingAyam(11, 4);
            return "";
        }
        if (i == 12 && i2 == 4) {
            this.event.setText(R.string.e_gotas_second_day);
            loadingAyam(12, 4);
            return "";
        }
        if (i == 13 && i2 == 4) {
            this.event.setText(R.string.e_ors_kana_galel);
            loadingAyam(13, 4);
            return "";
        }
        if (i == 8 && i2 == 5) {
            this.event.setText(R.string.e_jesus_inside_hykal);
            loadingAyam(8, 5);
            return "read 3id";
        }
        if (i == 10 && i2 == 6) {
            this.event.setText(R.string.e_saleb_zohor);
            loadingAyam(10, 6);
            return "read 3id ";
        }
        if (i == 29 && i2 != 3 && i2 != 4) {
            this.event.setText(R.string.e_tzkar_beshara);
            loadSoomData("60", AppEventsConstants.EVENT_PARAM_VALUE_NO);
            if (i2 == 6) {
                this.event.setText(R.string.e_beshara);
                return "read 3id ";
            }
            return "read 3id ";
        }
        if (i == 24 && i2 == 8) {
            this.event.setText(R.string.e_jesus_inside_masr);
            loadingAyam(24, 8);
            return "read 3id ";
        }
        if (i == 13 && i2 == 11) {
            this.event.setText(R.string.e_tagaly);
            loadingAyam(13, 11);
            return "read 3id ";
        }
        if (i == 1 && i2 == 0) {
            this.event.setText(R.string.e_nayrooz);
            loadingAyam(1, 0);
            return "read 3id ";
        }
        if (i == 17 && i2 == 0) {
            this.event.setText(R.string.e_saleb);
            loadingAyam(17, 0);
            return "read 3id ";
        }
        if (i < 8) {
            string = getString(R.string.week1);
            i10 = 1;
        } else if (i < 15) {
            string = getString(R.string.week2);
            i10 = 2;
        } else if (i < 22) {
            string = getString(R.string.week3);
            i10 = 3;
        } else if (i < 29) {
            string = getString(R.string.week4);
            i10 = 4;
        } else {
            string = getString(R.string.week5);
            i10 = 5;
        }
        if (i2 == 0 && i == 1 && str.equals("Sun")) {
            loadingAyam(1, 0);
            return "";
        }
        if (i2 == 0 && i == 8 && str.equals("Sun")) {
            loadingA7ad(1, 0);
            return "";
        }
        if (i2 == 0 && i == 15 && str.equals("Sun")) {
            loadingA7ad(2, 0);
            return "";
        }
        if (i2 == 0 && i == 22 && str.equals("Sun")) {
            loadingA7ad(3, 0);
            return "";
        }
        if (i2 == 0 && i == 29 && str.equals("Sun")) {
            loadingA7ad(4, 0);
            return "";
        }
        if (z) {
            if (i == 30 && i2 == 2) {
                loadingA7ad(1, 3);
                this.event.setText(getString(R.string.e_katamars_a7ad) + " " + getString(R.string.week1));
                return "read from katamars el a7ad";
            }
            if (i == 7 && i2 == 3) {
                loadingA7ad(2, 3);
                this.event.setText(getString(R.string.e_katamars_a7ad) + " " + getString(R.string.week2));
                return "read from katamars el a7ad";
            }
            if (i == 14 && i2 == 3) {
                loadingA7ad(3, 3);
                this.event.setText(getString(R.string.e_katamars_a7ad) + " " + getString(R.string.week3));
                return "read from katamars el a7ad";
            }
            if (i == 21 && i2 == 3) {
                loadingA7ad(4, 3);
                this.event.setText(getString(R.string.e_katamars_a7ad) + " " + getString(R.string.week4));
                return "read from katamars el a7ad";
            }
            if (i2 == 0 && i == 1 && str.equals("Sun")) {
                loadingAyam(1, 0);
                return "";
            }
            if (i2 == 0 && i == 8 && str.equals("Sun")) {
                loadingA7ad(1, 0);
                return "";
            }
            if (i2 == 0 && i == 15 && str.equals("Sun")) {
                loadingA7ad(2, 0);
                return "";
            }
            if (i2 == 0 && i == 22 && str.equals("Sun")) {
                loadingA7ad(3, 0);
                return "";
            }
            if (i2 == 0 && i == 29 && str.equals("Sun")) {
                loadingA7ad(4, 0);
                return "";
            }
            if (i10 == 5) {
                loadingA7ad(5, i2);
            } else {
                loadingA7ad(i10, i2);
            }
            this.event.setText(getString(R.string.e_katamars_a7ad) + " " + string);
            return "read from katamars el a7ad";
        }
        if (!z2) {
            if (i2 == 0 && i == 1 && str.equals("Sun")) {
                loadingAyam(1, 0);
                return "";
            }
            if (i2 == 0 && i == 8 && str.equals("Sun")) {
                loadingA7ad(1, 0);
                return "";
            }
            if (i2 == 0 && i == 15 && str.equals("Sun")) {
                loadingA7ad(2, 0);
                return "";
            }
            if (i2 == 0 && i == 22 && str.equals("Sun")) {
                loadingA7ad(3, 0);
                return "";
            }
            if (i2 == 0 && i == 29 && str.equals("Sun")) {
                loadingA7ad(4, 0);
                return "";
            }
            if (i10 == 5) {
                loadingA7ad(5, i2);
            } else {
                loadingA7ad(i10, i2);
            }
            this.event.setText(getString(R.string.e_katamars_a7ad) + " " + string);
            return "read from katamars el a7ad";
        }
        if (i == 29 && i2 == 2) {
            loadingA7ad(1, 3);
            this.event.setText(getString(R.string.e_katamars_a7ad) + " " + getString(R.string.week1));
            return "read from katamars el a7ad";
        }
        if (i == 6 && i2 == 3) {
            loadingA7ad(2, 3);
            this.event.setText(getString(R.string.e_katamars_a7ad) + " " + getString(R.string.week2));
            return "read from katamars el a7ad";
        }
        if (i == 13 && i2 == 3) {
            loadingA7ad(3, 3);
            this.event.setText(getString(R.string.e_katamars_a7ad) + " " + getString(R.string.week3));
            return "read from katamars el a7ad";
        }
        if (i == 20 && i2 == 3) {
            loadingA7ad(4, 3);
            this.event.setText(getString(R.string.e_katamars_a7ad) + " " + getString(R.string.week4));
            return "read from katamars el a7ad";
        }
        if (i2 == 0 && i == 1 && str.equals("Sun")) {
            loadingAyam(1, 0);
            return "";
        }
        if (i2 == 0 && i == 8 && str.equals("Sun")) {
            loadingA7ad(1, 0);
            return "";
        }
        if (i2 == 0 && i == 15 && str.equals("Sun")) {
            loadingA7ad(2, 0);
            return "";
        }
        if (i2 == 0 && i == 22 && str.equals("Sun")) {
            loadingA7ad(3, 0);
            return "";
        }
        if (i2 == 0 && i == 29 && str.equals("Sun")) {
            loadingA7ad(4, 0);
            return "";
        }
        if (i10 == 5) {
            loadingA7ad(5, i2);
        } else {
            loadingA7ad(i10, i2);
        }
        this.event.setText(getString(R.string.e_katamars_a7ad) + " " + string);
        return "read from katamars el a7ad";
    }

    private int isCalendarsEqual(Calendar calendar, Calendar calendar2) {
        int iIntValue = Integer.valueOf(((calendar.getTimeInMillis() - calendar2.getTimeInMillis()) / 86400000) + "").intValue();
        if (iIntValue == 0) {
            return 0;
        }
        return iIntValue > 0 ? 1 : -1;
    }

    private void loadingAyam(int i, int i2) {
        this.isSoomKeber = false;
        this.isReadSoomKeber = false;
        this.is7amaseen = false;
        findViewById(R.id.menu_options).setVisibility(8);
        String str = "katamars/KatamarsAyamExcel/" + (i2 + 1) + "/" + i + ".xls";
        Log.d("fileName", "fileName= " + str);
        loadKatamarasFromExcel(str);
    }

    private void loadingA7ad(int i, int i2) {
        this.isSoomKeber = false;
        this.isReadSoomKeber = false;
        this.is7amaseen = false;
        findViewById(R.id.menu_options).setVisibility(8);
        String str = "katamars/KatamarsA7adExcel/" + (i2 + 1) + "/" + i + ".xls";
        Log.d("fileName", "fileName= " + str);
        loadKatamarasFromExcel(str);
    }

    /* JADX WARN: Code duplicated, block: B:110:0x0438  */
    /* JADX WARN: Code duplicated, block: B:112:0x044a A[Catch: Exception -> 0x0b51, IOException -> 0x0b56, TryCatch #2 {IOException -> 0x0b56, Exception -> 0x0b51, blocks: (B:3:0x000b, B:5:0x0028, B:7:0x002b, B:10:0x003d, B:13:0x004d, B:15:0x0055, B:17:0x005d, B:18:0x0062, B:19:0x0076, B:22:0x0096, B:24:0x009e, B:26:0x00a6, B:28:0x00ae, B:31:0x00b9, B:34:0x00cd, B:36:0x010c, B:38:0x0111, B:40:0x0115, B:44:0x012a, B:46:0x0138, B:52:0x0154, B:54:0x0182, B:56:0x0188, B:63:0x01c4, B:64:0x01e1, B:66:0x01e7, B:68:0x021d, B:71:0x0243, B:73:0x0249, B:75:0x0256, B:77:0x028c, B:79:0x0294, B:81:0x02bd, B:86:0x02f3, B:88:0x02fc, B:90:0x0306, B:92:0x0324, B:94:0x0328, B:96:0x032e, B:98:0x0338, B:100:0x033e, B:102:0x0344, B:220:0x09f0, B:221:0x09fb, B:223:0x0a01, B:227:0x0a13, B:230:0x0a1b, B:232:0x0a5d, B:235:0x0a73, B:237:0x0a78, B:239:0x0a84, B:242:0x0a8c, B:243:0x0a9a, B:244:0x0a9d, B:103:0x039b, B:105:0x03b1, B:107:0x03b7, B:108:0x03f7, B:112:0x044a, B:114:0x0454, B:116:0x047d, B:117:0x04b0, B:119:0x04bc, B:121:0x04f5, B:122:0x052b, B:82:0x02cc, B:83:0x02d6, B:126:0x0597, B:128:0x05ae, B:130:0x05b4, B:132:0x05bd, B:134:0x05c7, B:136:0x05d7, B:140:0x0608, B:142:0x0615, B:144:0x0627, B:146:0x064d, B:148:0x0651, B:150:0x0657, B:152:0x065f, B:154:0x0665, B:156:0x066b, B:157:0x06b0, B:159:0x06ba, B:161:0x06c0, B:162:0x06f8, B:166:0x0739, B:168:0x0741, B:170:0x076b, B:171:0x0798, B:172:0x07c9, B:138:0x05e9, B:139:0x05f8, B:174:0x07e2, B:176:0x07f2, B:178:0x07fa, B:180:0x080a, B:183:0x082a, B:185:0x0837, B:187:0x083f, B:189:0x0851, B:191:0x0877, B:193:0x087b, B:195:0x0881, B:197:0x088b, B:199:0x0891, B:201:0x0897, B:202:0x08d1, B:204:0x08d9, B:206:0x08df, B:207:0x0911, B:211:0x0951, B:213:0x0959, B:215:0x0982, B:216:0x09a8, B:217:0x09d3, B:181:0x0819, B:251:0x0b1e, B:253:0x0b2d, B:57:0x01a5, B:59:0x01ab, B:61:0x01b1), top: B:265:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:114:0x0454 A[Catch: Exception -> 0x0b51, IOException -> 0x0b56, TryCatch #2 {IOException -> 0x0b56, Exception -> 0x0b51, blocks: (B:3:0x000b, B:5:0x0028, B:7:0x002b, B:10:0x003d, B:13:0x004d, B:15:0x0055, B:17:0x005d, B:18:0x0062, B:19:0x0076, B:22:0x0096, B:24:0x009e, B:26:0x00a6, B:28:0x00ae, B:31:0x00b9, B:34:0x00cd, B:36:0x010c, B:38:0x0111, B:40:0x0115, B:44:0x012a, B:46:0x0138, B:52:0x0154, B:54:0x0182, B:56:0x0188, B:63:0x01c4, B:64:0x01e1, B:66:0x01e7, B:68:0x021d, B:71:0x0243, B:73:0x0249, B:75:0x0256, B:77:0x028c, B:79:0x0294, B:81:0x02bd, B:86:0x02f3, B:88:0x02fc, B:90:0x0306, B:92:0x0324, B:94:0x0328, B:96:0x032e, B:98:0x0338, B:100:0x033e, B:102:0x0344, B:220:0x09f0, B:221:0x09fb, B:223:0x0a01, B:227:0x0a13, B:230:0x0a1b, B:232:0x0a5d, B:235:0x0a73, B:237:0x0a78, B:239:0x0a84, B:242:0x0a8c, B:243:0x0a9a, B:244:0x0a9d, B:103:0x039b, B:105:0x03b1, B:107:0x03b7, B:108:0x03f7, B:112:0x044a, B:114:0x0454, B:116:0x047d, B:117:0x04b0, B:119:0x04bc, B:121:0x04f5, B:122:0x052b, B:82:0x02cc, B:83:0x02d6, B:126:0x0597, B:128:0x05ae, B:130:0x05b4, B:132:0x05bd, B:134:0x05c7, B:136:0x05d7, B:140:0x0608, B:142:0x0615, B:144:0x0627, B:146:0x064d, B:148:0x0651, B:150:0x0657, B:152:0x065f, B:154:0x0665, B:156:0x066b, B:157:0x06b0, B:159:0x06ba, B:161:0x06c0, B:162:0x06f8, B:166:0x0739, B:168:0x0741, B:170:0x076b, B:171:0x0798, B:172:0x07c9, B:138:0x05e9, B:139:0x05f8, B:174:0x07e2, B:176:0x07f2, B:178:0x07fa, B:180:0x080a, B:183:0x082a, B:185:0x0837, B:187:0x083f, B:189:0x0851, B:191:0x0877, B:193:0x087b, B:195:0x0881, B:197:0x088b, B:199:0x0891, B:201:0x0897, B:202:0x08d1, B:204:0x08d9, B:206:0x08df, B:207:0x0911, B:211:0x0951, B:213:0x0959, B:215:0x0982, B:216:0x09a8, B:217:0x09d3, B:181:0x0819, B:251:0x0b1e, B:253:0x0b2d, B:57:0x01a5, B:59:0x01ab, B:61:0x01b1), top: B:265:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:116:0x047d A[Catch: Exception -> 0x0b51, IOException -> 0x0b56, TryCatch #2 {IOException -> 0x0b56, Exception -> 0x0b51, blocks: (B:3:0x000b, B:5:0x0028, B:7:0x002b, B:10:0x003d, B:13:0x004d, B:15:0x0055, B:17:0x005d, B:18:0x0062, B:19:0x0076, B:22:0x0096, B:24:0x009e, B:26:0x00a6, B:28:0x00ae, B:31:0x00b9, B:34:0x00cd, B:36:0x010c, B:38:0x0111, B:40:0x0115, B:44:0x012a, B:46:0x0138, B:52:0x0154, B:54:0x0182, B:56:0x0188, B:63:0x01c4, B:64:0x01e1, B:66:0x01e7, B:68:0x021d, B:71:0x0243, B:73:0x0249, B:75:0x0256, B:77:0x028c, B:79:0x0294, B:81:0x02bd, B:86:0x02f3, B:88:0x02fc, B:90:0x0306, B:92:0x0324, B:94:0x0328, B:96:0x032e, B:98:0x0338, B:100:0x033e, B:102:0x0344, B:220:0x09f0, B:221:0x09fb, B:223:0x0a01, B:227:0x0a13, B:230:0x0a1b, B:232:0x0a5d, B:235:0x0a73, B:237:0x0a78, B:239:0x0a84, B:242:0x0a8c, B:243:0x0a9a, B:244:0x0a9d, B:103:0x039b, B:105:0x03b1, B:107:0x03b7, B:108:0x03f7, B:112:0x044a, B:114:0x0454, B:116:0x047d, B:117:0x04b0, B:119:0x04bc, B:121:0x04f5, B:122:0x052b, B:82:0x02cc, B:83:0x02d6, B:126:0x0597, B:128:0x05ae, B:130:0x05b4, B:132:0x05bd, B:134:0x05c7, B:136:0x05d7, B:140:0x0608, B:142:0x0615, B:144:0x0627, B:146:0x064d, B:148:0x0651, B:150:0x0657, B:152:0x065f, B:154:0x0665, B:156:0x066b, B:157:0x06b0, B:159:0x06ba, B:161:0x06c0, B:162:0x06f8, B:166:0x0739, B:168:0x0741, B:170:0x076b, B:171:0x0798, B:172:0x07c9, B:138:0x05e9, B:139:0x05f8, B:174:0x07e2, B:176:0x07f2, B:178:0x07fa, B:180:0x080a, B:183:0x082a, B:185:0x0837, B:187:0x083f, B:189:0x0851, B:191:0x0877, B:193:0x087b, B:195:0x0881, B:197:0x088b, B:199:0x0891, B:201:0x0897, B:202:0x08d1, B:204:0x08d9, B:206:0x08df, B:207:0x0911, B:211:0x0951, B:213:0x0959, B:215:0x0982, B:216:0x09a8, B:217:0x09d3, B:181:0x0819, B:251:0x0b1e, B:253:0x0b2d, B:57:0x01a5, B:59:0x01ab, B:61:0x01b1), top: B:265:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:117:0x04b0 A[Catch: Exception -> 0x0b51, IOException -> 0x0b56, TryCatch #2 {IOException -> 0x0b56, Exception -> 0x0b51, blocks: (B:3:0x000b, B:5:0x0028, B:7:0x002b, B:10:0x003d, B:13:0x004d, B:15:0x0055, B:17:0x005d, B:18:0x0062, B:19:0x0076, B:22:0x0096, B:24:0x009e, B:26:0x00a6, B:28:0x00ae, B:31:0x00b9, B:34:0x00cd, B:36:0x010c, B:38:0x0111, B:40:0x0115, B:44:0x012a, B:46:0x0138, B:52:0x0154, B:54:0x0182, B:56:0x0188, B:63:0x01c4, B:64:0x01e1, B:66:0x01e7, B:68:0x021d, B:71:0x0243, B:73:0x0249, B:75:0x0256, B:77:0x028c, B:79:0x0294, B:81:0x02bd, B:86:0x02f3, B:88:0x02fc, B:90:0x0306, B:92:0x0324, B:94:0x0328, B:96:0x032e, B:98:0x0338, B:100:0x033e, B:102:0x0344, B:220:0x09f0, B:221:0x09fb, B:223:0x0a01, B:227:0x0a13, B:230:0x0a1b, B:232:0x0a5d, B:235:0x0a73, B:237:0x0a78, B:239:0x0a84, B:242:0x0a8c, B:243:0x0a9a, B:244:0x0a9d, B:103:0x039b, B:105:0x03b1, B:107:0x03b7, B:108:0x03f7, B:112:0x044a, B:114:0x0454, B:116:0x047d, B:117:0x04b0, B:119:0x04bc, B:121:0x04f5, B:122:0x052b, B:82:0x02cc, B:83:0x02d6, B:126:0x0597, B:128:0x05ae, B:130:0x05b4, B:132:0x05bd, B:134:0x05c7, B:136:0x05d7, B:140:0x0608, B:142:0x0615, B:144:0x0627, B:146:0x064d, B:148:0x0651, B:150:0x0657, B:152:0x065f, B:154:0x0665, B:156:0x066b, B:157:0x06b0, B:159:0x06ba, B:161:0x06c0, B:162:0x06f8, B:166:0x0739, B:168:0x0741, B:170:0x076b, B:171:0x0798, B:172:0x07c9, B:138:0x05e9, B:139:0x05f8, B:174:0x07e2, B:176:0x07f2, B:178:0x07fa, B:180:0x080a, B:183:0x082a, B:185:0x0837, B:187:0x083f, B:189:0x0851, B:191:0x0877, B:193:0x087b, B:195:0x0881, B:197:0x088b, B:199:0x0891, B:201:0x0897, B:202:0x08d1, B:204:0x08d9, B:206:0x08df, B:207:0x0911, B:211:0x0951, B:213:0x0959, B:215:0x0982, B:216:0x09a8, B:217:0x09d3, B:181:0x0819, B:251:0x0b1e, B:253:0x0b2d, B:57:0x01a5, B:59:0x01ab, B:61:0x01b1), top: B:265:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:119:0x04bc A[Catch: Exception -> 0x0b51, IOException -> 0x0b56, TryCatch #2 {IOException -> 0x0b56, Exception -> 0x0b51, blocks: (B:3:0x000b, B:5:0x0028, B:7:0x002b, B:10:0x003d, B:13:0x004d, B:15:0x0055, B:17:0x005d, B:18:0x0062, B:19:0x0076, B:22:0x0096, B:24:0x009e, B:26:0x00a6, B:28:0x00ae, B:31:0x00b9, B:34:0x00cd, B:36:0x010c, B:38:0x0111, B:40:0x0115, B:44:0x012a, B:46:0x0138, B:52:0x0154, B:54:0x0182, B:56:0x0188, B:63:0x01c4, B:64:0x01e1, B:66:0x01e7, B:68:0x021d, B:71:0x0243, B:73:0x0249, B:75:0x0256, B:77:0x028c, B:79:0x0294, B:81:0x02bd, B:86:0x02f3, B:88:0x02fc, B:90:0x0306, B:92:0x0324, B:94:0x0328, B:96:0x032e, B:98:0x0338, B:100:0x033e, B:102:0x0344, B:220:0x09f0, B:221:0x09fb, B:223:0x0a01, B:227:0x0a13, B:230:0x0a1b, B:232:0x0a5d, B:235:0x0a73, B:237:0x0a78, B:239:0x0a84, B:242:0x0a8c, B:243:0x0a9a, B:244:0x0a9d, B:103:0x039b, B:105:0x03b1, B:107:0x03b7, B:108:0x03f7, B:112:0x044a, B:114:0x0454, B:116:0x047d, B:117:0x04b0, B:119:0x04bc, B:121:0x04f5, B:122:0x052b, B:82:0x02cc, B:83:0x02d6, B:126:0x0597, B:128:0x05ae, B:130:0x05b4, B:132:0x05bd, B:134:0x05c7, B:136:0x05d7, B:140:0x0608, B:142:0x0615, B:144:0x0627, B:146:0x064d, B:148:0x0651, B:150:0x0657, B:152:0x065f, B:154:0x0665, B:156:0x066b, B:157:0x06b0, B:159:0x06ba, B:161:0x06c0, B:162:0x06f8, B:166:0x0739, B:168:0x0741, B:170:0x076b, B:171:0x0798, B:172:0x07c9, B:138:0x05e9, B:139:0x05f8, B:174:0x07e2, B:176:0x07f2, B:178:0x07fa, B:180:0x080a, B:183:0x082a, B:185:0x0837, B:187:0x083f, B:189:0x0851, B:191:0x0877, B:193:0x087b, B:195:0x0881, B:197:0x088b, B:199:0x0891, B:201:0x0897, B:202:0x08d1, B:204:0x08d9, B:206:0x08df, B:207:0x0911, B:211:0x0951, B:213:0x0959, B:215:0x0982, B:216:0x09a8, B:217:0x09d3, B:181:0x0819, B:251:0x0b1e, B:253:0x0b2d, B:57:0x01a5, B:59:0x01ab, B:61:0x01b1), top: B:265:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:120:0x04f1  */
    /* JADX WARN: Code duplicated, block: B:121:0x04f5 A[Catch: Exception -> 0x0b51, IOException -> 0x0b56, TryCatch #2 {IOException -> 0x0b56, Exception -> 0x0b51, blocks: (B:3:0x000b, B:5:0x0028, B:7:0x002b, B:10:0x003d, B:13:0x004d, B:15:0x0055, B:17:0x005d, B:18:0x0062, B:19:0x0076, B:22:0x0096, B:24:0x009e, B:26:0x00a6, B:28:0x00ae, B:31:0x00b9, B:34:0x00cd, B:36:0x010c, B:38:0x0111, B:40:0x0115, B:44:0x012a, B:46:0x0138, B:52:0x0154, B:54:0x0182, B:56:0x0188, B:63:0x01c4, B:64:0x01e1, B:66:0x01e7, B:68:0x021d, B:71:0x0243, B:73:0x0249, B:75:0x0256, B:77:0x028c, B:79:0x0294, B:81:0x02bd, B:86:0x02f3, B:88:0x02fc, B:90:0x0306, B:92:0x0324, B:94:0x0328, B:96:0x032e, B:98:0x0338, B:100:0x033e, B:102:0x0344, B:220:0x09f0, B:221:0x09fb, B:223:0x0a01, B:227:0x0a13, B:230:0x0a1b, B:232:0x0a5d, B:235:0x0a73, B:237:0x0a78, B:239:0x0a84, B:242:0x0a8c, B:243:0x0a9a, B:244:0x0a9d, B:103:0x039b, B:105:0x03b1, B:107:0x03b7, B:108:0x03f7, B:112:0x044a, B:114:0x0454, B:116:0x047d, B:117:0x04b0, B:119:0x04bc, B:121:0x04f5, B:122:0x052b, B:82:0x02cc, B:83:0x02d6, B:126:0x0597, B:128:0x05ae, B:130:0x05b4, B:132:0x05bd, B:134:0x05c7, B:136:0x05d7, B:140:0x0608, B:142:0x0615, B:144:0x0627, B:146:0x064d, B:148:0x0651, B:150:0x0657, B:152:0x065f, B:154:0x0665, B:156:0x066b, B:157:0x06b0, B:159:0x06ba, B:161:0x06c0, B:162:0x06f8, B:166:0x0739, B:168:0x0741, B:170:0x076b, B:171:0x0798, B:172:0x07c9, B:138:0x05e9, B:139:0x05f8, B:174:0x07e2, B:176:0x07f2, B:178:0x07fa, B:180:0x080a, B:183:0x082a, B:185:0x0837, B:187:0x083f, B:189:0x0851, B:191:0x0877, B:193:0x087b, B:195:0x0881, B:197:0x088b, B:199:0x0891, B:201:0x0897, B:202:0x08d1, B:204:0x08d9, B:206:0x08df, B:207:0x0911, B:211:0x0951, B:213:0x0959, B:215:0x0982, B:216:0x09a8, B:217:0x09d3, B:181:0x0819, B:251:0x0b1e, B:253:0x0b2d, B:57:0x01a5, B:59:0x01ab, B:61:0x01b1), top: B:265:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:122:0x052b A[Catch: Exception -> 0x0b51, IOException -> 0x0b56, TryCatch #2 {IOException -> 0x0b56, Exception -> 0x0b51, blocks: (B:3:0x000b, B:5:0x0028, B:7:0x002b, B:10:0x003d, B:13:0x004d, B:15:0x0055, B:17:0x005d, B:18:0x0062, B:19:0x0076, B:22:0x0096, B:24:0x009e, B:26:0x00a6, B:28:0x00ae, B:31:0x00b9, B:34:0x00cd, B:36:0x010c, B:38:0x0111, B:40:0x0115, B:44:0x012a, B:46:0x0138, B:52:0x0154, B:54:0x0182, B:56:0x0188, B:63:0x01c4, B:64:0x01e1, B:66:0x01e7, B:68:0x021d, B:71:0x0243, B:73:0x0249, B:75:0x0256, B:77:0x028c, B:79:0x0294, B:81:0x02bd, B:86:0x02f3, B:88:0x02fc, B:90:0x0306, B:92:0x0324, B:94:0x0328, B:96:0x032e, B:98:0x0338, B:100:0x033e, B:102:0x0344, B:220:0x09f0, B:221:0x09fb, B:223:0x0a01, B:227:0x0a13, B:230:0x0a1b, B:232:0x0a5d, B:235:0x0a73, B:237:0x0a78, B:239:0x0a84, B:242:0x0a8c, B:243:0x0a9a, B:244:0x0a9d, B:103:0x039b, B:105:0x03b1, B:107:0x03b7, B:108:0x03f7, B:112:0x044a, B:114:0x0454, B:116:0x047d, B:117:0x04b0, B:119:0x04bc, B:121:0x04f5, B:122:0x052b, B:82:0x02cc, B:83:0x02d6, B:126:0x0597, B:128:0x05ae, B:130:0x05b4, B:132:0x05bd, B:134:0x05c7, B:136:0x05d7, B:140:0x0608, B:142:0x0615, B:144:0x0627, B:146:0x064d, B:148:0x0651, B:150:0x0657, B:152:0x065f, B:154:0x0665, B:156:0x066b, B:157:0x06b0, B:159:0x06ba, B:161:0x06c0, B:162:0x06f8, B:166:0x0739, B:168:0x0741, B:170:0x076b, B:171:0x0798, B:172:0x07c9, B:138:0x05e9, B:139:0x05f8, B:174:0x07e2, B:176:0x07f2, B:178:0x07fa, B:180:0x080a, B:183:0x082a, B:185:0x0837, B:187:0x083f, B:189:0x0851, B:191:0x0877, B:193:0x087b, B:195:0x0881, B:197:0x088b, B:199:0x0891, B:201:0x0897, B:202:0x08d1, B:204:0x08d9, B:206:0x08df, B:207:0x0911, B:211:0x0951, B:213:0x0959, B:215:0x0982, B:216:0x09a8, B:217:0x09d3, B:181:0x0819, B:251:0x0b1e, B:253:0x0b2d, B:57:0x01a5, B:59:0x01ab, B:61:0x01b1), top: B:265:0x000b }] */
    /* JADX WARN: Instruction removed from duplicated block: B:114:0x0454, please report this as an issue */
    public List<Bible> loadingyunan(int i, int i2) throws Throwable {
        String str;
        String str2;
        String str3;
        int i3;
        boolean z;
        int iIntValue;
        int iIntValue2;
        String[] strArr;
        int i4;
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
        int i5;
        String str15;
        String str16;
        String str17;
        int i6;
        String str18;
        String str19;
        String str20;
        String str21;
        int i7;
        int i8;
        String str22;
        String str23;
        String str24;
        String str25;
        String str26;
        String str27;
        String[] strArrSplit;
        String str28;
        String str29;
        String str30;
        String str31;
        String str32;
        Katamaras katamaras = this;
        String str33 = "dis:";
        ArrayList arrayList = new ArrayList();
        try {
            String[] strArrSplit2 = new String(app.decodeFile2(katamaras, "orsozoxi", "katamars/yunan.orso")).split("\n");
            int i9 = 0;
            int i10 = 0;
            int iIntValue3 = 0;
            String str34 = "";
            String str35 = str34;
            String str36 = str35;
            String str37 = str36;
            String str38 = str37;
            while (i10 < strArrSplit2.length) {
                if (strArrSplit2[i10].equals("")) {
                    i3 = i10;
                    str2 = str34;
                    str = str35;
                    str3 = str38;
                } else {
                    str = str35;
                    if (strArrSplit2[i10].charAt(i9) != '+' && !strArrSplit2[i10].contains(Marker.ANY_NON_NULL_MARKER)) {
                        if (strArrSplit2[i10].contains(" ")) {
                            strArrSplit2[i10].replace(" ", "");
                        }
                        iIntValue3 = Integer.valueOf(strArrSplit2[i10]).intValue();
                        str33 = str33;
                        strArrSplit2 = strArrSplit2;
                        i3 = i10;
                        str35 = str;
                    } else {
                        String str39 = " ";
                        String str40 = "type:";
                        str2 = str34;
                        String str41 = "+++";
                        str3 = str38;
                        String str42 = "\\+";
                        i3 = i10;
                        if (strArrSplit2[i10].charAt(0) == '+' || strArrSplit2[i3].equals(Marker.ANY_NON_NULL_MARKER) || strArrSplit2[i3].equals("+++") || strArrSplit2[i3].contains("+++") || strArrSplit2[i3].length() < 2) {
                            if (i3 > 0) {
                                int i11 = i3 - 1;
                                boolean zContains = strArrSplit2[i11].contains("==");
                                if (zContains) {
                                    z = zContains;
                                    arrayList.add(new Bible("", strArrSplit2[i11].replace("==", "")));
                                } else {
                                    z = zContains;
                                }
                            } else {
                                z = false;
                            }
                            if (i != iIntValue3 || z) {
                                str33 = str33;
                                strArrSplit2 = strArrSplit2;
                            } else {
                                int iIntValue4 = Integer.valueOf(str2).intValue() - 1;
                                int iIntValue5 = Integer.valueOf(str).intValue() - 1;
                                String str43 = iIntValue4 + Marker.ANY_NON_NULL_MARKER + iIntValue5;
                                if (!str36.equals("") && !str37.equals("")) {
                                    iIntValue2 = Integer.valueOf(str36).intValue() - 1;
                                    iIntValue = Integer.valueOf(str37).intValue() - 1;
                                } else if (str36.equals("") || !str37.equals("")) {
                                    iIntValue = 0;
                                    iIntValue2 = 0;
                                } else {
                                    iIntValue2 = Integer.valueOf(str36).intValue() - 1;
                                    iIntValue = 0;
                                }
                                new ArrayList();
                                katamaras.loadinmapp(katamaras.choosebook(iIntValue4), iIntValue4, iIntValue5);
                                Iterator<Map.Entry<String, ArrayList<String>>> it2 = katamaras.levelsMap.entrySet().iterator();
                                String str44 = "";
                                int i12 = 1;
                                int i13 = 0;
                                while (it2.hasNext()) {
                                    Map.Entry<String, ArrayList<String>> next = it2.next();
                                    Iterator<Map.Entry<String, ArrayList<String>>> it3 = it2;
                                    String key = next.getKey();
                                    int i14 = iIntValue4;
                                    int i15 = i12;
                                    System.out.println(str33 + str43 + str33 + key);
                                    if (key.equals(AppEventsConstants.EVENT_PARAM_VALUE_NO)) {
                                        ArrayList<String> value = next.getValue();
                                        int iIntValue6 = Integer.valueOf(str).intValue();
                                        int i16 = i3 + 1;
                                        int i17 = iIntValue;
                                        if (!str36.equals("") && !str37.equals("")) {
                                            String str45 = str36;
                                            int i18 = i3;
                                            if (i18 < strArrSplit2.length - 1) {
                                                i3 = i18;
                                                System.out.println("data" + strArrSplit2.length + "data2:" + i16 + "xml:" + strArrSplit2[i16]);
                                                String[] strArrSplit3 = strArrSplit2[i16].split(str42);
                                                int i19 = i3 + (-3);
                                                if (i19 >= 0) {
                                                    if (!strArrSplit2[i19].contains(str41)) {
                                                        PrintStream printStream = System.out;
                                                        StringBuilder sb = new StringBuilder();
                                                        sb.append("data");
                                                        i8 = i19;
                                                        sb.append(strArrSplit2[i8]);
                                                        printStream.println(sb.toString());
                                                        String[] strArrSplit4 = strArrSplit2[i8].split(str42);
                                                        str23 = str3;
                                                        if (!strArrSplit4[0].equals(str23)) {
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str23)));
                                                            str22 = str2;
                                                        } else {
                                                            str22 = str2;
                                                            strArrSplit4[1].equals(str22);
                                                        }
                                                    } else {
                                                        i8 = i19;
                                                        str22 = str2;
                                                        str23 = str3;
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str23)));
                                                    }
                                                    if (strArrSplit3[0].equals(str23) || !strArrSplit3[1].equals(str22)) {
                                                        str24 = str41;
                                                        str11 = str40;
                                                        str9 = str22;
                                                        str8 = str39;
                                                        str25 = str23;
                                                        str26 = str45;
                                                        str27 = str42;
                                                        if (i8 >= 0) {
                                                            str4 = str24;
                                                            if (!strArrSplit2[i8].contains(str4)) {
                                                                System.out.println("data" + strArrSplit2[i8]);
                                                                String str46 = strArrSplit2[i8];
                                                                str12 = str27;
                                                                strArrSplit = str46.split(str12);
                                                                str10 = str25;
                                                                if (!strArrSplit[0].equals(str10)) {
                                                                    StringBuilder sb2 = new StringBuilder();
                                                                    String[] strArr2 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb2.append(strArr2[i14]);
                                                                    sb2.append(str8);
                                                                    sb2.append(iIntValue6);
                                                                    sb2.append(" : ");
                                                                    sb2.append(str37);
                                                                    sb2.append(" - ");
                                                                    sb2.append(str26);
                                                                    arrayList.add(new Bible("", sb2.toString()));
                                                                } else if (strArrSplit[1].equals(str9)) {
                                                                    str9 = str9;
                                                                } else {
                                                                    StringBuilder sb3 = new StringBuilder();
                                                                    str9 = str9;
                                                                    String[] strArr3 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb3.append(strArr3[i14]);
                                                                    sb3.append(str8);
                                                                    sb3.append(iIntValue6);
                                                                    sb3.append(" : ");
                                                                    sb3.append(str37);
                                                                    sb3.append(" - ");
                                                                    sb3.append(str26);
                                                                    arrayList.add(new Bible("", sb3.toString()));
                                                                }
                                                            } else {
                                                                str10 = str25;
                                                                str12 = str27;
                                                                StringBuilder sb4 = new StringBuilder();
                                                                String[] strArr4 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb4.append(strArr4[i14]);
                                                                sb4.append(str8);
                                                                sb4.append(iIntValue6);
                                                                sb4.append(" : ");
                                                                sb4.append(str37);
                                                                sb4.append(" - ");
                                                                sb4.append(str26);
                                                                arrayList.add(new Bible("", sb4.toString()));
                                                            }
                                                        } else {
                                                            str10 = str25;
                                                            str4 = str24;
                                                            str12 = str27;
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str10)));
                                                            StringBuilder sb5 = new StringBuilder();
                                                            String[] strArr5 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb5.append(strArr5[i14]);
                                                            sb5.append(str8);
                                                            sb5.append(iIntValue6);
                                                            sb5.append(" : ");
                                                            sb5.append(str37);
                                                            sb5.append(" - ");
                                                            sb5.append(str26);
                                                            arrayList.add(new Bible("", sb5.toString()));
                                                        }
                                                    } else {
                                                        String str47 = strArrSplit3[1];
                                                        String str48 = strArrSplit3[2];
                                                        System.out.println(str40 + str23);
                                                        if (strArrSplit3.length != 4) {
                                                            str28 = "";
                                                        } else {
                                                            str28 = strArrSplit3[3];
                                                        }
                                                        String str49 = str28;
                                                        if (strArrSplit3.length != 5) {
                                                            str29 = "";
                                                            str30 = str49;
                                                        } else {
                                                            str30 = strArrSplit3[3];
                                                            str29 = strArrSplit3[4];
                                                        }
                                                        if (!str30.equals("") && !str29.equals("")) {
                                                            str11 = str40;
                                                            StringBuilder sb6 = new StringBuilder();
                                                            str9 = str22;
                                                            String[] strArr6 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb6.append(strArr6[i14]);
                                                            str8 = str39;
                                                            sb6.append(str8);
                                                            sb6.append(iIntValue6);
                                                            sb6.append(" : ");
                                                            sb6.append(str37);
                                                            sb6.append(" - ");
                                                            str31 = str23;
                                                            str26 = str45;
                                                            sb6.append(str26);
                                                            str32 = str42;
                                                            sb6.append(" , ");
                                                            sb6.append(str48);
                                                            sb6.append(" : ");
                                                            sb6.append(str29);
                                                            sb6.append(" - ");
                                                            sb6.append(str30);
                                                            arrayList.add(new Bible("", sb6.toString()));
                                                        } else {
                                                            str11 = str40;
                                                            str9 = str22;
                                                            str8 = str39;
                                                            str31 = str23;
                                                            str26 = str45;
                                                            str32 = str42;
                                                            if (!str30.equals("") && str29.equals("")) {
                                                                StringBuilder sb7 = new StringBuilder();
                                                                String[] strArr7 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb7.append(strArr7[i14]);
                                                                sb7.append(str8);
                                                                sb7.append(iIntValue6);
                                                                sb7.append(" : ");
                                                                sb7.append(str37);
                                                                sb7.append(" - ");
                                                                sb7.append(str26);
                                                                sb7.append(" , ");
                                                                sb7.append(str48);
                                                                sb7.append(" : ");
                                                                sb7.append(str30);
                                                                arrayList.add(new Bible("", sb7.toString()));
                                                            } else {
                                                                StringBuilder sb8 = new StringBuilder();
                                                                String[] strArr8 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb8.append(strArr8[i14]);
                                                                sb8.append(str8);
                                                                sb8.append(iIntValue6);
                                                                sb8.append(" : ");
                                                                sb8.append(str37);
                                                                sb8.append(" - ");
                                                                sb8.append(str26);
                                                                sb8.append(" , ");
                                                                sb8.append(str48);
                                                                arrayList.add(new Bible("", sb8.toString()));
                                                            }
                                                        }
                                                        str10 = str31;
                                                        str4 = str41;
                                                        str12 = str32;
                                                    }
                                                    str14 = str26;
                                                    strArr = strArrSplit2;
                                                    i5 = 0;
                                                } else {
                                                    i8 = i19;
                                                    str22 = str2;
                                                    str23 = str3;
                                                }
                                                if (strArrSplit3[0].equals(str23)) {
                                                    str24 = str41;
                                                    str11 = str40;
                                                    str9 = str22;
                                                    str8 = str39;
                                                    str25 = str23;
                                                    str26 = str45;
                                                    str27 = str42;
                                                    if (i8 >= 0) {
                                                        str4 = str24;
                                                        if (!strArrSplit2[i8].contains(str4)) {
                                                            System.out.println("data" + strArrSplit2[i8]);
                                                            String str410 = strArrSplit2[i8];
                                                            str12 = str27;
                                                            strArrSplit = str410.split(str12);
                                                            str10 = str25;
                                                            if (!strArrSplit[0].equals(str10)) {
                                                                StringBuilder sb9 = new StringBuilder();
                                                                String[] strArr9 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb9.append(strArr9[i14]);
                                                                sb9.append(str8);
                                                                sb9.append(iIntValue6);
                                                                sb9.append(" : ");
                                                                sb9.append(str37);
                                                                sb9.append(" - ");
                                                                sb9.append(str26);
                                                                arrayList.add(new Bible("", sb9.toString()));
                                                            } else if (strArrSplit[1].equals(str9)) {
                                                                StringBuilder sb10 = new StringBuilder();
                                                                str9 = str9;
                                                                String[] strArr10 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb10.append(strArr10[i14]);
                                                                sb10.append(str8);
                                                                sb10.append(iIntValue6);
                                                                sb10.append(" : ");
                                                                sb10.append(str37);
                                                                sb10.append(" - ");
                                                                sb10.append(str26);
                                                                arrayList.add(new Bible("", sb10.toString()));
                                                            } else {
                                                                str9 = str9;
                                                            }
                                                        } else {
                                                            str10 = str25;
                                                            str12 = str27;
                                                            StringBuilder sb11 = new StringBuilder();
                                                            String[] strArr11 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb11.append(strArr11[i14]);
                                                            sb11.append(str8);
                                                            sb11.append(iIntValue6);
                                                            sb11.append(" : ");
                                                            sb11.append(str37);
                                                            sb11.append(" - ");
                                                            sb11.append(str26);
                                                            arrayList.add(new Bible("", sb11.toString()));
                                                        }
                                                    } else {
                                                        str10 = str25;
                                                        str4 = str24;
                                                        str12 = str27;
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str10)));
                                                        StringBuilder sb12 = new StringBuilder();
                                                        String[] strArr12 = katamaras.books;
                                                        Integer.valueOf(i14).getClass();
                                                        sb12.append(strArr12[i14]);
                                                        sb12.append(str8);
                                                        sb12.append(iIntValue6);
                                                        sb12.append(" : ");
                                                        sb12.append(str37);
                                                        sb12.append(" - ");
                                                        sb12.append(str26);
                                                        arrayList.add(new Bible("", sb12.toString()));
                                                    }
                                                } else {
                                                    str24 = str41;
                                                    str11 = str40;
                                                    str9 = str22;
                                                    str8 = str39;
                                                    str25 = str23;
                                                    str26 = str45;
                                                    str27 = str42;
                                                    if (i8 >= 0) {
                                                        str4 = str24;
                                                        if (!strArrSplit2[i8].contains(str4)) {
                                                            System.out.println("data" + strArrSplit2[i8]);
                                                            String str411 = strArrSplit2[i8];
                                                            str12 = str27;
                                                            strArrSplit = str411.split(str12);
                                                            str10 = str25;
                                                            if (!strArrSplit[0].equals(str10)) {
                                                                StringBuilder sb13 = new StringBuilder();
                                                                String[] strArr13 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb13.append(strArr13[i14]);
                                                                sb13.append(str8);
                                                                sb13.append(iIntValue6);
                                                                sb13.append(" : ");
                                                                sb13.append(str37);
                                                                sb13.append(" - ");
                                                                sb13.append(str26);
                                                                arrayList.add(new Bible("", sb13.toString()));
                                                            } else if (strArrSplit[1].equals(str9)) {
                                                                StringBuilder sb14 = new StringBuilder();
                                                                str9 = str9;
                                                                String[] strArr14 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb14.append(strArr14[i14]);
                                                                sb14.append(str8);
                                                                sb14.append(iIntValue6);
                                                                sb14.append(" : ");
                                                                sb14.append(str37);
                                                                sb14.append(" - ");
                                                                sb14.append(str26);
                                                                arrayList.add(new Bible("", sb14.toString()));
                                                            } else {
                                                                str9 = str9;
                                                            }
                                                        } else {
                                                            str10 = str25;
                                                            str12 = str27;
                                                            StringBuilder sb15 = new StringBuilder();
                                                            String[] strArr15 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb15.append(strArr15[i14]);
                                                            sb15.append(str8);
                                                            sb15.append(iIntValue6);
                                                            sb15.append(" : ");
                                                            sb15.append(str37);
                                                            sb15.append(" - ");
                                                            sb15.append(str26);
                                                            arrayList.add(new Bible("", sb15.toString()));
                                                        }
                                                    } else {
                                                        str10 = str25;
                                                        str4 = str24;
                                                        str12 = str27;
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str10)));
                                                        StringBuilder sb16 = new StringBuilder();
                                                        String[] strArr16 = katamaras.books;
                                                        Integer.valueOf(i14).getClass();
                                                        sb16.append(strArr16[i14]);
                                                        sb16.append(str8);
                                                        sb16.append(iIntValue6);
                                                        sb16.append(" : ");
                                                        sb16.append(str37);
                                                        sb16.append(" - ");
                                                        sb16.append(str26);
                                                        arrayList.add(new Bible("", sb16.toString()));
                                                    }
                                                }
                                                str14 = str26;
                                                strArr = strArrSplit2;
                                                i5 = 0;
                                            } else {
                                                str4 = str41;
                                                i3 = i18;
                                                str8 = str39;
                                                str9 = str2;
                                                str10 = str3;
                                                String[] strArr17 = strArrSplit2;
                                                str11 = str40;
                                                str12 = str42;
                                                str14 = str45;
                                                i5 = 0;
                                                strArr = strArr17;
                                            }
                                            str13 = str37;
                                        } else {
                                            String str50 = str3;
                                            str11 = str40;
                                            str9 = str2;
                                            String[] strArr18 = strArrSplit2;
                                            str12 = str42;
                                            str4 = str41;
                                            String str51 = str36;
                                            str8 = str39;
                                            if (!str51.equals("") && str37.equals("")) {
                                                strArr18[i16].split(str12);
                                                int i20 = i3 - 3;
                                                if (i20 >= 0) {
                                                    i6 = i20;
                                                    if (strArr18[i6].contains(str4) || !strArr18[i6].split(str12)[0].equals(str50)) {
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str50)));
                                                    }
                                                } else {
                                                    i6 = i20;
                                                    arrayList.add(new Bible("", katamaras.typeofslah(str50)));
                                                }
                                                int length = strArr18.length - 2;
                                                str13 = str37;
                                                int i21 = i3;
                                                if (i21 < length) {
                                                    String[] strArrSplit5 = strArr18[i16].split(str12);
                                                    i3 = i21;
                                                    if (strArrSplit5[0].equals(str50)) {
                                                        String str52 = strArrSplit5[1];
                                                        String str53 = strArrSplit5[2];
                                                        strArr = strArr18;
                                                        System.out.println(str11 + str50);
                                                        if (strArrSplit5.length != 4) {
                                                            str18 = "";
                                                        } else {
                                                            str18 = strArrSplit5[3];
                                                        }
                                                        if (strArrSplit5.length != 5) {
                                                            str19 = "";
                                                        } else {
                                                            str18 = strArrSplit5[3];
                                                            str19 = strArrSplit5[4];
                                                        }
                                                        if (!str18.equals("") && !str19.equals("")) {
                                                            str11 = str11;
                                                            StringBuilder sb17 = new StringBuilder();
                                                            str20 = str50;
                                                            String[] strArr19 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb17.append(strArr19[i14]);
                                                            sb17.append(str8);
                                                            sb17.append(iIntValue6);
                                                            sb17.append(" : ");
                                                            sb17.append(str51);
                                                            sb17.append(" , ");
                                                            sb17.append(str53);
                                                            sb17.append(" : ");
                                                            sb17.append(str19);
                                                            sb17.append(" -");
                                                            sb17.append(str18);
                                                            arrayList.add(new Bible("", sb17.toString()));
                                                        } else {
                                                            str11 = str11;
                                                            str20 = str50;
                                                            if (!str18.equals("") && str19.equals("")) {
                                                                StringBuilder sb18 = new StringBuilder();
                                                                String[] strArr20 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb18.append(strArr20[i14]);
                                                                sb18.append(str8);
                                                                sb18.append(iIntValue6);
                                                                sb18.append(" : ");
                                                                sb18.append(str51);
                                                                sb18.append(" , ");
                                                                sb18.append(str53);
                                                                sb18.append(" : ");
                                                                sb18.append(str18);
                                                                arrayList.add(new Bible("", sb18.toString()));
                                                            } else {
                                                                StringBuilder sb19 = new StringBuilder();
                                                                String[] strArr21 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb19.append(strArr21[i14]);
                                                                sb19.append(str8);
                                                                sb19.append(iIntValue6);
                                                                sb19.append(" : ");
                                                                sb19.append(str51);
                                                                sb19.append(", ");
                                                                sb19.append(str53);
                                                                arrayList.add(new Bible("", sb19.toString()));
                                                            }
                                                        }
                                                        str12 = str12;
                                                        str10 = str20;
                                                    } else {
                                                        strArr = strArr18;
                                                        if (i6 >= 0) {
                                                            if (!strArr[i6].contains(str4)) {
                                                                System.out.println("data" + strArr[i6]);
                                                                str12 = str12;
                                                                str10 = str50;
                                                                if (!strArr[i6].split(str12)[0].equals(str10)) {
                                                                    StringBuilder sb20 = new StringBuilder();
                                                                    String[] strArr22 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb20.append(strArr22[i14]);
                                                                    sb20.append(str8);
                                                                    sb20.append(iIntValue6);
                                                                    sb20.append(" : ");
                                                                    sb20.append(str51);
                                                                    arrayList.add(new Bible("", sb20.toString()));
                                                                }
                                                            } else {
                                                                str12 = str12;
                                                                str10 = str50;
                                                                StringBuilder sb21 = new StringBuilder();
                                                                String[] strArr23 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb21.append(strArr23[i14]);
                                                                sb21.append(str8);
                                                                sb21.append(iIntValue6);
                                                                sb21.append(" : ");
                                                                sb21.append(str51);
                                                                arrayList.add(new Bible("", sb21.toString()));
                                                            }
                                                        } else {
                                                            str12 = str12;
                                                            str10 = str50;
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str10)));
                                                        }
                                                    }
                                                } else {
                                                    strArr = strArr18;
                                                    str10 = str50;
                                                    i3 = i21;
                                                }
                                            } else {
                                                str10 = str50;
                                                str13 = str37;
                                                strArr18[i16].split(str12);
                                                int i22 = i3 - 3;
                                                if (i22 >= 0 && (strArr18[i22].contains(str4) || !strArr18[i22].split(str12)[0].equals(str10))) {
                                                    arrayList.add(new Bible("", katamaras.typeofslah(str10)));
                                                }
                                                strArr = strArr18;
                                                int i23 = i3;
                                                if (i23 >= strArr18.length - 2 || strArr[i23].contains(str4)) {
                                                    i3 = i23;
                                                } else {
                                                    String[] strArrSplit6 = strArr[i16].split(str12);
                                                    i3 = i23;
                                                    if (strArrSplit6[0].equals(str10)) {
                                                        String str54 = strArrSplit6[1];
                                                        String str55 = strArrSplit6[2];
                                                        str14 = str51;
                                                        System.out.println(str11 + str10);
                                                        if (strArrSplit6.length != 4) {
                                                            str15 = "";
                                                        } else {
                                                            str15 = strArrSplit6[3];
                                                        }
                                                        str11 = str11;
                                                        if (strArrSplit6.length != 5) {
                                                            str16 = "";
                                                        } else {
                                                            str15 = strArrSplit6[3];
                                                            str16 = strArrSplit6[4];
                                                        }
                                                        if (!str15.equals("") && !str16.equals("")) {
                                                            StringBuilder sb22 = new StringBuilder();
                                                            str17 = str10;
                                                            String[] strArr24 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb22.append(strArr24[i14]);
                                                            sb22.append(str8);
                                                            sb22.append(iIntValue6);
                                                            sb22.append(" , ");
                                                            sb22.append(str55);
                                                            sb22.append(" : ");
                                                            sb22.append(str16);
                                                            sb22.append(" - ");
                                                            sb22.append(str15);
                                                            arrayList.add(new Bible("", sb22.toString()));
                                                        } else {
                                                            str17 = str10;
                                                            if (!str15.equals("") && str16.equals("")) {
                                                                StringBuilder sb23 = new StringBuilder();
                                                                String[] strArr25 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb23.append(strArr25[i14]);
                                                                sb23.append(str8);
                                                                sb23.append(iIntValue6);
                                                                sb23.append(" , ");
                                                                sb23.append(str55);
                                                                sb23.append(" : ");
                                                                sb23.append(str15);
                                                                arrayList.add(new Bible("", sb23.toString()));
                                                            } else {
                                                                StringBuilder sb24 = new StringBuilder();
                                                                String[] strArr26 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb24.append(strArr26[i14]);
                                                                sb24.append(str8);
                                                                sb24.append(iIntValue6);
                                                                sb24.append(" , ");
                                                                sb24.append(str55);
                                                                arrayList.add(new Bible("", sb24.toString()));
                                                            }
                                                        }
                                                        str12 = str12;
                                                        str10 = str17;
                                                        i5 = 0;
                                                    } else {
                                                        str14 = str51;
                                                        if (i22 >= 0) {
                                                            if (!strArr[i22].contains(str4)) {
                                                                System.out.println("data" + strArr[i22]);
                                                                str12 = str12;
                                                                i5 = 0;
                                                                str10 = str10;
                                                                if (!strArr[i22].split(str12)[0].equals(str10)) {
                                                                    StringBuilder sb25 = new StringBuilder();
                                                                    String[] strArr27 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb25.append(strArr27[i14]);
                                                                    sb25.append(str8);
                                                                    sb25.append(iIntValue6);
                                                                    arrayList.add(new Bible("", sb25.toString()));
                                                                }
                                                            } else {
                                                                str12 = str12;
                                                                str10 = str10;
                                                                i5 = 0;
                                                                StringBuilder sb26 = new StringBuilder();
                                                                String[] strArr28 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb26.append(strArr28[i14]);
                                                                sb26.append(str8);
                                                                sb26.append(iIntValue6);
                                                                arrayList.add(new Bible("", sb26.toString()));
                                                            }
                                                        } else {
                                                            str12 = str12;
                                                            str10 = str10;
                                                            i5 = 0;
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str10)));
                                                        }
                                                    }
                                                }
                                            }
                                            str14 = str51;
                                            i5 = 0;
                                        }
                                        Iterator<String> it4 = value.iterator();
                                        int i24 = i5;
                                        int i25 = iIntValue2;
                                        int i26 = i13;
                                        String str56 = str44;
                                        while (it4.hasNext()) {
                                            String next2 = it4.next();
                                            String str57 = str14;
                                            if (str57.equals("")) {
                                                str21 = str13;
                                            } else {
                                                str21 = str13;
                                                if (!str21.equals("")) {
                                                    if (i24 >= i25) {
                                                        System.out.println("frommmm:-" + i25);
                                                        System.out.println("frommmm:-" + i25);
                                                        String str58 = str56 + next2 + "<br>";
                                                        i7 = i17;
                                                        if (i25 <= i7) {
                                                            i25++;
                                                            arrayList.add(new Bible(String.valueOf(i25), next2));
                                                        }
                                                        str56 = str58;
                                                    } else {
                                                        i7 = i17;
                                                    }
                                                    i24++;
                                                }
                                                str13 = str21;
                                                i17 = i7;
                                                str14 = str57;
                                                it4 = it4;
                                                str12 = str12;
                                            }
                                            it4 = it4;
                                            str12 = str12;
                                            i7 = i17;
                                            if (str57.equals("") || !str21.equals("")) {
                                                str56 = str56 + next2 + "<br>";
                                                arrayList.add(new Bible(String.valueOf(i15), next2));
                                                i15++;
                                            } else {
                                                if (i25 == i26) {
                                                    arrayList.add(new Bible(String.valueOf(i25 + 1), next2));
                                                }
                                                i26++;
                                            }
                                            str13 = str21;
                                            i17 = i7;
                                            str14 = str57;
                                            it4 = it4;
                                            str12 = str12;
                                        }
                                        str7 = str12;
                                        str6 = str13;
                                        str5 = str14;
                                        i4 = i17;
                                        iIntValue2 = i25;
                                        i13 = i26;
                                        str44 = str56;
                                    } else {
                                        strArr = strArrSplit2;
                                        i4 = iIntValue;
                                        str4 = str41;
                                        str5 = str36;
                                        str6 = str37;
                                        str7 = str42;
                                        str8 = str39;
                                        str9 = str2;
                                        str10 = str3;
                                        str11 = str40;
                                    }
                                    i12 = i15;
                                    str37 = str6;
                                    iIntValue = i4;
                                    str39 = str8;
                                    str36 = str5;
                                    str40 = str11;
                                    iIntValue4 = i14;
                                    it2 = it3;
                                    str33 = str33;
                                    strArrSplit2 = strArr;
                                    str42 = str7;
                                    str2 = str9;
                                    katamaras = this;
                                    str3 = str10;
                                    str41 = str4;
                                    str43 = str43;
                                }
                                str33 = str33;
                                strArrSplit2 = strArrSplit2;
                            }
                            String str59 = str41;
                            String str60 = str36;
                            String str61 = str37;
                            String str62 = str2;
                            String str63 = str3;
                            if (strArrSplit2[i3].equals(str59) || strArrSplit2[i3].contains(str59)) {
                                str35 = "";
                                str36 = str35;
                                str37 = str36;
                                str62 = str37;
                                iIntValue3 = 0;
                            } else {
                                str37 = str61;
                                str36 = str60;
                                str35 = str;
                                iIntValue3 = iIntValue3;
                            }
                            str38 = str63;
                            str34 = str62;
                        } else if (!strArrSplit2[i3].contains("==")) {
                            String[] strArrSplit7 = strArrSplit2[i3].split("\\+");
                            str38 = strArrSplit7[0];
                            System.out.println("day:" + strArrSplit2[i3]);
                            str34 = strArrSplit7[1];
                            String str64 = strArrSplit7[2];
                            System.out.println("type:" + str38);
                            if (strArrSplit7.length != 4) {
                                str36 = "";
                            } else {
                                str36 = strArrSplit7[3];
                            }
                            if (strArrSplit7.length != 5) {
                                str37 = "";
                            } else {
                                str36 = strArrSplit7[3];
                                str37 = strArrSplit7[4];
                            }
                            str35 = str64;
                        }
                    }
                    i10 = i3 + 1;
                    katamaras = this;
                    str33 = str33;
                    strArrSplit2 = strArrSplit2;
                    i9 = 0;
                }
                str33 = str33;
                strArrSplit2 = strArrSplit2;
                str35 = str;
                str34 = str2;
                str38 = str3;
                i10 = i3 + 1;
                katamaras = this;
                str33 = str33;
                strArrSplit2 = strArrSplit2;
                i9 = 0;
            }
        } catch (IOException e) {
            e.printStackTrace();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:136:0x04de  */
    /* JADX WARN: Code duplicated, block: B:138:0x04f0 A[Catch: Exception -> 0x0c24, IOException -> 0x0c29, TryCatch #2 {IOException -> 0x0c29, Exception -> 0x0c24, blocks: (B:3:0x000f, B:5:0x002b, B:7:0x002e, B:10:0x0048, B:13:0x005f, B:15:0x0067, B:17:0x006f, B:18:0x0074, B:19:0x008c, B:22:0x00aa, B:24:0x00b2, B:26:0x00ba, B:28:0x00c2, B:31:0x00cd, B:36:0x00e7, B:38:0x00f2, B:40:0x00fa, B:42:0x0102, B:44:0x010a, B:46:0x0112, B:48:0x011a, B:50:0x0122, B:52:0x012a, B:54:0x0132, B:56:0x013a, B:57:0x017f, B:59:0x01a0, B:61:0x01a5, B:63:0x01bd, B:65:0x01c2, B:67:0x01c6, B:71:0x01de, B:73:0x01ec, B:77:0x0202, B:79:0x0230, B:81:0x0236, B:89:0x0268, B:90:0x0285, B:92:0x028b, B:94:0x02c1, B:97:0x02e7, B:99:0x02ed, B:101:0x02fe, B:103:0x0334, B:105:0x033c, B:107:0x0365, B:112:0x039b, B:114:0x03a4, B:116:0x03ae, B:118:0x03cc, B:120:0x03d0, B:122:0x03d6, B:124:0x03de, B:126:0x03e4, B:128:0x03ea, B:247:0x0a92, B:248:0x0a9f, B:250:0x0aa5, B:254:0x0ab9, B:257:0x0ac1, B:259:0x0b07, B:262:0x0b21, B:265:0x0b3d, B:267:0x0b43, B:270:0x0b4b, B:271:0x0b59, B:273:0x0b5e, B:129:0x0441, B:131:0x0457, B:133:0x045d, B:134:0x049d, B:138:0x04f0, B:140:0x04fa, B:142:0x0523, B:143:0x0556, B:145:0x0562, B:147:0x059b, B:148:0x05d1, B:108:0x0374, B:109:0x037e, B:152:0x063b, B:154:0x0658, B:156:0x065e, B:158:0x0667, B:160:0x0671, B:162:0x0681, B:166:0x06b2, B:168:0x06bf, B:170:0x06d1, B:172:0x06f7, B:174:0x06fb, B:176:0x0701, B:178:0x0709, B:180:0x070f, B:182:0x0715, B:183:0x075a, B:185:0x0764, B:187:0x076a, B:188:0x07a2, B:192:0x07e3, B:194:0x07eb, B:196:0x0814, B:197:0x0840, B:198:0x0870, B:164:0x0693, B:165:0x06a2, B:201:0x0889, B:203:0x0898, B:205:0x08a0, B:207:0x08b0, B:210:0x08d0, B:212:0x08dd, B:214:0x08e5, B:216:0x08f7, B:218:0x091d, B:220:0x0921, B:222:0x0927, B:224:0x0931, B:226:0x0937, B:228:0x093d, B:229:0x0977, B:231:0x097f, B:233:0x0985, B:234:0x09b7, B:238:0x09f5, B:240:0x09fd, B:242:0x0a26, B:243:0x0a4c, B:244:0x0a77, B:208:0x08bf, B:82:0x024d, B:84:0x0253, B:86:0x0259, B:278:0x0be5, B:280:0x0bfc), top: B:292:0x000f }] */
    /* JADX WARN: Code duplicated, block: B:140:0x04fa A[Catch: Exception -> 0x0c24, IOException -> 0x0c29, TryCatch #2 {IOException -> 0x0c29, Exception -> 0x0c24, blocks: (B:3:0x000f, B:5:0x002b, B:7:0x002e, B:10:0x0048, B:13:0x005f, B:15:0x0067, B:17:0x006f, B:18:0x0074, B:19:0x008c, B:22:0x00aa, B:24:0x00b2, B:26:0x00ba, B:28:0x00c2, B:31:0x00cd, B:36:0x00e7, B:38:0x00f2, B:40:0x00fa, B:42:0x0102, B:44:0x010a, B:46:0x0112, B:48:0x011a, B:50:0x0122, B:52:0x012a, B:54:0x0132, B:56:0x013a, B:57:0x017f, B:59:0x01a0, B:61:0x01a5, B:63:0x01bd, B:65:0x01c2, B:67:0x01c6, B:71:0x01de, B:73:0x01ec, B:77:0x0202, B:79:0x0230, B:81:0x0236, B:89:0x0268, B:90:0x0285, B:92:0x028b, B:94:0x02c1, B:97:0x02e7, B:99:0x02ed, B:101:0x02fe, B:103:0x0334, B:105:0x033c, B:107:0x0365, B:112:0x039b, B:114:0x03a4, B:116:0x03ae, B:118:0x03cc, B:120:0x03d0, B:122:0x03d6, B:124:0x03de, B:126:0x03e4, B:128:0x03ea, B:247:0x0a92, B:248:0x0a9f, B:250:0x0aa5, B:254:0x0ab9, B:257:0x0ac1, B:259:0x0b07, B:262:0x0b21, B:265:0x0b3d, B:267:0x0b43, B:270:0x0b4b, B:271:0x0b59, B:273:0x0b5e, B:129:0x0441, B:131:0x0457, B:133:0x045d, B:134:0x049d, B:138:0x04f0, B:140:0x04fa, B:142:0x0523, B:143:0x0556, B:145:0x0562, B:147:0x059b, B:148:0x05d1, B:108:0x0374, B:109:0x037e, B:152:0x063b, B:154:0x0658, B:156:0x065e, B:158:0x0667, B:160:0x0671, B:162:0x0681, B:166:0x06b2, B:168:0x06bf, B:170:0x06d1, B:172:0x06f7, B:174:0x06fb, B:176:0x0701, B:178:0x0709, B:180:0x070f, B:182:0x0715, B:183:0x075a, B:185:0x0764, B:187:0x076a, B:188:0x07a2, B:192:0x07e3, B:194:0x07eb, B:196:0x0814, B:197:0x0840, B:198:0x0870, B:164:0x0693, B:165:0x06a2, B:201:0x0889, B:203:0x0898, B:205:0x08a0, B:207:0x08b0, B:210:0x08d0, B:212:0x08dd, B:214:0x08e5, B:216:0x08f7, B:218:0x091d, B:220:0x0921, B:222:0x0927, B:224:0x0931, B:226:0x0937, B:228:0x093d, B:229:0x0977, B:231:0x097f, B:233:0x0985, B:234:0x09b7, B:238:0x09f5, B:240:0x09fd, B:242:0x0a26, B:243:0x0a4c, B:244:0x0a77, B:208:0x08bf, B:82:0x024d, B:84:0x0253, B:86:0x0259, B:278:0x0be5, B:280:0x0bfc), top: B:292:0x000f }] */
    /* JADX WARN: Code duplicated, block: B:142:0x0523 A[Catch: Exception -> 0x0c24, IOException -> 0x0c29, TryCatch #2 {IOException -> 0x0c29, Exception -> 0x0c24, blocks: (B:3:0x000f, B:5:0x002b, B:7:0x002e, B:10:0x0048, B:13:0x005f, B:15:0x0067, B:17:0x006f, B:18:0x0074, B:19:0x008c, B:22:0x00aa, B:24:0x00b2, B:26:0x00ba, B:28:0x00c2, B:31:0x00cd, B:36:0x00e7, B:38:0x00f2, B:40:0x00fa, B:42:0x0102, B:44:0x010a, B:46:0x0112, B:48:0x011a, B:50:0x0122, B:52:0x012a, B:54:0x0132, B:56:0x013a, B:57:0x017f, B:59:0x01a0, B:61:0x01a5, B:63:0x01bd, B:65:0x01c2, B:67:0x01c6, B:71:0x01de, B:73:0x01ec, B:77:0x0202, B:79:0x0230, B:81:0x0236, B:89:0x0268, B:90:0x0285, B:92:0x028b, B:94:0x02c1, B:97:0x02e7, B:99:0x02ed, B:101:0x02fe, B:103:0x0334, B:105:0x033c, B:107:0x0365, B:112:0x039b, B:114:0x03a4, B:116:0x03ae, B:118:0x03cc, B:120:0x03d0, B:122:0x03d6, B:124:0x03de, B:126:0x03e4, B:128:0x03ea, B:247:0x0a92, B:248:0x0a9f, B:250:0x0aa5, B:254:0x0ab9, B:257:0x0ac1, B:259:0x0b07, B:262:0x0b21, B:265:0x0b3d, B:267:0x0b43, B:270:0x0b4b, B:271:0x0b59, B:273:0x0b5e, B:129:0x0441, B:131:0x0457, B:133:0x045d, B:134:0x049d, B:138:0x04f0, B:140:0x04fa, B:142:0x0523, B:143:0x0556, B:145:0x0562, B:147:0x059b, B:148:0x05d1, B:108:0x0374, B:109:0x037e, B:152:0x063b, B:154:0x0658, B:156:0x065e, B:158:0x0667, B:160:0x0671, B:162:0x0681, B:166:0x06b2, B:168:0x06bf, B:170:0x06d1, B:172:0x06f7, B:174:0x06fb, B:176:0x0701, B:178:0x0709, B:180:0x070f, B:182:0x0715, B:183:0x075a, B:185:0x0764, B:187:0x076a, B:188:0x07a2, B:192:0x07e3, B:194:0x07eb, B:196:0x0814, B:197:0x0840, B:198:0x0870, B:164:0x0693, B:165:0x06a2, B:201:0x0889, B:203:0x0898, B:205:0x08a0, B:207:0x08b0, B:210:0x08d0, B:212:0x08dd, B:214:0x08e5, B:216:0x08f7, B:218:0x091d, B:220:0x0921, B:222:0x0927, B:224:0x0931, B:226:0x0937, B:228:0x093d, B:229:0x0977, B:231:0x097f, B:233:0x0985, B:234:0x09b7, B:238:0x09f5, B:240:0x09fd, B:242:0x0a26, B:243:0x0a4c, B:244:0x0a77, B:208:0x08bf, B:82:0x024d, B:84:0x0253, B:86:0x0259, B:278:0x0be5, B:280:0x0bfc), top: B:292:0x000f }] */
    /* JADX WARN: Code duplicated, block: B:143:0x0556 A[Catch: Exception -> 0x0c24, IOException -> 0x0c29, TryCatch #2 {IOException -> 0x0c29, Exception -> 0x0c24, blocks: (B:3:0x000f, B:5:0x002b, B:7:0x002e, B:10:0x0048, B:13:0x005f, B:15:0x0067, B:17:0x006f, B:18:0x0074, B:19:0x008c, B:22:0x00aa, B:24:0x00b2, B:26:0x00ba, B:28:0x00c2, B:31:0x00cd, B:36:0x00e7, B:38:0x00f2, B:40:0x00fa, B:42:0x0102, B:44:0x010a, B:46:0x0112, B:48:0x011a, B:50:0x0122, B:52:0x012a, B:54:0x0132, B:56:0x013a, B:57:0x017f, B:59:0x01a0, B:61:0x01a5, B:63:0x01bd, B:65:0x01c2, B:67:0x01c6, B:71:0x01de, B:73:0x01ec, B:77:0x0202, B:79:0x0230, B:81:0x0236, B:89:0x0268, B:90:0x0285, B:92:0x028b, B:94:0x02c1, B:97:0x02e7, B:99:0x02ed, B:101:0x02fe, B:103:0x0334, B:105:0x033c, B:107:0x0365, B:112:0x039b, B:114:0x03a4, B:116:0x03ae, B:118:0x03cc, B:120:0x03d0, B:122:0x03d6, B:124:0x03de, B:126:0x03e4, B:128:0x03ea, B:247:0x0a92, B:248:0x0a9f, B:250:0x0aa5, B:254:0x0ab9, B:257:0x0ac1, B:259:0x0b07, B:262:0x0b21, B:265:0x0b3d, B:267:0x0b43, B:270:0x0b4b, B:271:0x0b59, B:273:0x0b5e, B:129:0x0441, B:131:0x0457, B:133:0x045d, B:134:0x049d, B:138:0x04f0, B:140:0x04fa, B:142:0x0523, B:143:0x0556, B:145:0x0562, B:147:0x059b, B:148:0x05d1, B:108:0x0374, B:109:0x037e, B:152:0x063b, B:154:0x0658, B:156:0x065e, B:158:0x0667, B:160:0x0671, B:162:0x0681, B:166:0x06b2, B:168:0x06bf, B:170:0x06d1, B:172:0x06f7, B:174:0x06fb, B:176:0x0701, B:178:0x0709, B:180:0x070f, B:182:0x0715, B:183:0x075a, B:185:0x0764, B:187:0x076a, B:188:0x07a2, B:192:0x07e3, B:194:0x07eb, B:196:0x0814, B:197:0x0840, B:198:0x0870, B:164:0x0693, B:165:0x06a2, B:201:0x0889, B:203:0x0898, B:205:0x08a0, B:207:0x08b0, B:210:0x08d0, B:212:0x08dd, B:214:0x08e5, B:216:0x08f7, B:218:0x091d, B:220:0x0921, B:222:0x0927, B:224:0x0931, B:226:0x0937, B:228:0x093d, B:229:0x0977, B:231:0x097f, B:233:0x0985, B:234:0x09b7, B:238:0x09f5, B:240:0x09fd, B:242:0x0a26, B:243:0x0a4c, B:244:0x0a77, B:208:0x08bf, B:82:0x024d, B:84:0x0253, B:86:0x0259, B:278:0x0be5, B:280:0x0bfc), top: B:292:0x000f }] */
    /* JADX WARN: Code duplicated, block: B:145:0x0562 A[Catch: Exception -> 0x0c24, IOException -> 0x0c29, TryCatch #2 {IOException -> 0x0c29, Exception -> 0x0c24, blocks: (B:3:0x000f, B:5:0x002b, B:7:0x002e, B:10:0x0048, B:13:0x005f, B:15:0x0067, B:17:0x006f, B:18:0x0074, B:19:0x008c, B:22:0x00aa, B:24:0x00b2, B:26:0x00ba, B:28:0x00c2, B:31:0x00cd, B:36:0x00e7, B:38:0x00f2, B:40:0x00fa, B:42:0x0102, B:44:0x010a, B:46:0x0112, B:48:0x011a, B:50:0x0122, B:52:0x012a, B:54:0x0132, B:56:0x013a, B:57:0x017f, B:59:0x01a0, B:61:0x01a5, B:63:0x01bd, B:65:0x01c2, B:67:0x01c6, B:71:0x01de, B:73:0x01ec, B:77:0x0202, B:79:0x0230, B:81:0x0236, B:89:0x0268, B:90:0x0285, B:92:0x028b, B:94:0x02c1, B:97:0x02e7, B:99:0x02ed, B:101:0x02fe, B:103:0x0334, B:105:0x033c, B:107:0x0365, B:112:0x039b, B:114:0x03a4, B:116:0x03ae, B:118:0x03cc, B:120:0x03d0, B:122:0x03d6, B:124:0x03de, B:126:0x03e4, B:128:0x03ea, B:247:0x0a92, B:248:0x0a9f, B:250:0x0aa5, B:254:0x0ab9, B:257:0x0ac1, B:259:0x0b07, B:262:0x0b21, B:265:0x0b3d, B:267:0x0b43, B:270:0x0b4b, B:271:0x0b59, B:273:0x0b5e, B:129:0x0441, B:131:0x0457, B:133:0x045d, B:134:0x049d, B:138:0x04f0, B:140:0x04fa, B:142:0x0523, B:143:0x0556, B:145:0x0562, B:147:0x059b, B:148:0x05d1, B:108:0x0374, B:109:0x037e, B:152:0x063b, B:154:0x0658, B:156:0x065e, B:158:0x0667, B:160:0x0671, B:162:0x0681, B:166:0x06b2, B:168:0x06bf, B:170:0x06d1, B:172:0x06f7, B:174:0x06fb, B:176:0x0701, B:178:0x0709, B:180:0x070f, B:182:0x0715, B:183:0x075a, B:185:0x0764, B:187:0x076a, B:188:0x07a2, B:192:0x07e3, B:194:0x07eb, B:196:0x0814, B:197:0x0840, B:198:0x0870, B:164:0x0693, B:165:0x06a2, B:201:0x0889, B:203:0x0898, B:205:0x08a0, B:207:0x08b0, B:210:0x08d0, B:212:0x08dd, B:214:0x08e5, B:216:0x08f7, B:218:0x091d, B:220:0x0921, B:222:0x0927, B:224:0x0931, B:226:0x0937, B:228:0x093d, B:229:0x0977, B:231:0x097f, B:233:0x0985, B:234:0x09b7, B:238:0x09f5, B:240:0x09fd, B:242:0x0a26, B:243:0x0a4c, B:244:0x0a77, B:208:0x08bf, B:82:0x024d, B:84:0x0253, B:86:0x0259, B:278:0x0be5, B:280:0x0bfc), top: B:292:0x000f }] */
    /* JADX WARN: Code duplicated, block: B:146:0x0597  */
    /* JADX WARN: Code duplicated, block: B:147:0x059b A[Catch: Exception -> 0x0c24, IOException -> 0x0c29, TryCatch #2 {IOException -> 0x0c29, Exception -> 0x0c24, blocks: (B:3:0x000f, B:5:0x002b, B:7:0x002e, B:10:0x0048, B:13:0x005f, B:15:0x0067, B:17:0x006f, B:18:0x0074, B:19:0x008c, B:22:0x00aa, B:24:0x00b2, B:26:0x00ba, B:28:0x00c2, B:31:0x00cd, B:36:0x00e7, B:38:0x00f2, B:40:0x00fa, B:42:0x0102, B:44:0x010a, B:46:0x0112, B:48:0x011a, B:50:0x0122, B:52:0x012a, B:54:0x0132, B:56:0x013a, B:57:0x017f, B:59:0x01a0, B:61:0x01a5, B:63:0x01bd, B:65:0x01c2, B:67:0x01c6, B:71:0x01de, B:73:0x01ec, B:77:0x0202, B:79:0x0230, B:81:0x0236, B:89:0x0268, B:90:0x0285, B:92:0x028b, B:94:0x02c1, B:97:0x02e7, B:99:0x02ed, B:101:0x02fe, B:103:0x0334, B:105:0x033c, B:107:0x0365, B:112:0x039b, B:114:0x03a4, B:116:0x03ae, B:118:0x03cc, B:120:0x03d0, B:122:0x03d6, B:124:0x03de, B:126:0x03e4, B:128:0x03ea, B:247:0x0a92, B:248:0x0a9f, B:250:0x0aa5, B:254:0x0ab9, B:257:0x0ac1, B:259:0x0b07, B:262:0x0b21, B:265:0x0b3d, B:267:0x0b43, B:270:0x0b4b, B:271:0x0b59, B:273:0x0b5e, B:129:0x0441, B:131:0x0457, B:133:0x045d, B:134:0x049d, B:138:0x04f0, B:140:0x04fa, B:142:0x0523, B:143:0x0556, B:145:0x0562, B:147:0x059b, B:148:0x05d1, B:108:0x0374, B:109:0x037e, B:152:0x063b, B:154:0x0658, B:156:0x065e, B:158:0x0667, B:160:0x0671, B:162:0x0681, B:166:0x06b2, B:168:0x06bf, B:170:0x06d1, B:172:0x06f7, B:174:0x06fb, B:176:0x0701, B:178:0x0709, B:180:0x070f, B:182:0x0715, B:183:0x075a, B:185:0x0764, B:187:0x076a, B:188:0x07a2, B:192:0x07e3, B:194:0x07eb, B:196:0x0814, B:197:0x0840, B:198:0x0870, B:164:0x0693, B:165:0x06a2, B:201:0x0889, B:203:0x0898, B:205:0x08a0, B:207:0x08b0, B:210:0x08d0, B:212:0x08dd, B:214:0x08e5, B:216:0x08f7, B:218:0x091d, B:220:0x0921, B:222:0x0927, B:224:0x0931, B:226:0x0937, B:228:0x093d, B:229:0x0977, B:231:0x097f, B:233:0x0985, B:234:0x09b7, B:238:0x09f5, B:240:0x09fd, B:242:0x0a26, B:243:0x0a4c, B:244:0x0a77, B:208:0x08bf, B:82:0x024d, B:84:0x0253, B:86:0x0259, B:278:0x0be5, B:280:0x0bfc), top: B:292:0x000f }] */
    /* JADX WARN: Code duplicated, block: B:148:0x05d1 A[Catch: Exception -> 0x0c24, IOException -> 0x0c29, TryCatch #2 {IOException -> 0x0c29, Exception -> 0x0c24, blocks: (B:3:0x000f, B:5:0x002b, B:7:0x002e, B:10:0x0048, B:13:0x005f, B:15:0x0067, B:17:0x006f, B:18:0x0074, B:19:0x008c, B:22:0x00aa, B:24:0x00b2, B:26:0x00ba, B:28:0x00c2, B:31:0x00cd, B:36:0x00e7, B:38:0x00f2, B:40:0x00fa, B:42:0x0102, B:44:0x010a, B:46:0x0112, B:48:0x011a, B:50:0x0122, B:52:0x012a, B:54:0x0132, B:56:0x013a, B:57:0x017f, B:59:0x01a0, B:61:0x01a5, B:63:0x01bd, B:65:0x01c2, B:67:0x01c6, B:71:0x01de, B:73:0x01ec, B:77:0x0202, B:79:0x0230, B:81:0x0236, B:89:0x0268, B:90:0x0285, B:92:0x028b, B:94:0x02c1, B:97:0x02e7, B:99:0x02ed, B:101:0x02fe, B:103:0x0334, B:105:0x033c, B:107:0x0365, B:112:0x039b, B:114:0x03a4, B:116:0x03ae, B:118:0x03cc, B:120:0x03d0, B:122:0x03d6, B:124:0x03de, B:126:0x03e4, B:128:0x03ea, B:247:0x0a92, B:248:0x0a9f, B:250:0x0aa5, B:254:0x0ab9, B:257:0x0ac1, B:259:0x0b07, B:262:0x0b21, B:265:0x0b3d, B:267:0x0b43, B:270:0x0b4b, B:271:0x0b59, B:273:0x0b5e, B:129:0x0441, B:131:0x0457, B:133:0x045d, B:134:0x049d, B:138:0x04f0, B:140:0x04fa, B:142:0x0523, B:143:0x0556, B:145:0x0562, B:147:0x059b, B:148:0x05d1, B:108:0x0374, B:109:0x037e, B:152:0x063b, B:154:0x0658, B:156:0x065e, B:158:0x0667, B:160:0x0671, B:162:0x0681, B:166:0x06b2, B:168:0x06bf, B:170:0x06d1, B:172:0x06f7, B:174:0x06fb, B:176:0x0701, B:178:0x0709, B:180:0x070f, B:182:0x0715, B:183:0x075a, B:185:0x0764, B:187:0x076a, B:188:0x07a2, B:192:0x07e3, B:194:0x07eb, B:196:0x0814, B:197:0x0840, B:198:0x0870, B:164:0x0693, B:165:0x06a2, B:201:0x0889, B:203:0x0898, B:205:0x08a0, B:207:0x08b0, B:210:0x08d0, B:212:0x08dd, B:214:0x08e5, B:216:0x08f7, B:218:0x091d, B:220:0x0921, B:222:0x0927, B:224:0x0931, B:226:0x0937, B:228:0x093d, B:229:0x0977, B:231:0x097f, B:233:0x0985, B:234:0x09b7, B:238:0x09f5, B:240:0x09fd, B:242:0x0a26, B:243:0x0a4c, B:244:0x0a77, B:208:0x08bf, B:82:0x024d, B:84:0x0253, B:86:0x0259, B:278:0x0be5, B:280:0x0bfc), top: B:292:0x000f }] */
    /* JADX WARN: Instruction removed from duplicated block: B:140:0x04fa, please report this as an issue */
    public List<Bible> loadingSoom(int i, int i2) throws Throwable {
        String str;
        String str2;
        String str3;
        String str4;
        int i3;
        String[] strArr;
        boolean zContains;
        String str5;
        String[] strArr2;
        int iIntValue;
        int iIntValue2;
        String str6;
        int i4;
        String str7;
        String str8;
        String str9;
        String str10;
        String str11;
        String str12;
        String[] strArr3;
        String str13;
        String str14;
        int i5;
        String str15;
        String str16;
        int i6;
        String str17;
        String str18;
        String str19;
        int i7;
        String str20;
        String str21;
        String str22;
        Iterator<String> it2;
        String str23;
        int i8;
        String str24;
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
        Katamaras katamaras = this;
        String str35 = "frommmm:-";
        String str36 = "dis:";
        String str37 = "orso2";
        ArrayList arrayList = new ArrayList();
        try {
            String[] strArrSplit2 = new String(app.decodeFile2(katamaras, "orsozoxi", "katamars/soomkyber.orso")).split("\n");
            String str38 = "";
            String str39 = str38;
            String str40 = str39;
            String str41 = str40;
            String str42 = str41;
            int i9 = 0;
            int iIntValue3 = 0;
            while (i9 < strArrSplit2.length) {
                if (strArrSplit2[i9].equals("")) {
                    str2 = str35;
                    strArr = strArrSplit2;
                    i3 = i9;
                    str3 = str38;
                    str = str39;
                    str4 = str42;
                } else {
                    str = str39;
                    str2 = str35;
                    str3 = str38;
                    if (strArrSplit2[i9].charAt(0) != '+' && !strArrSplit2[i9].contains(Marker.ANY_NON_NULL_MARKER)) {
                        if (strArrSplit2[i9].contains(" ")) {
                            strArrSplit2[i9].replace(" ", "");
                        }
                        iIntValue3 = Integer.valueOf(strArrSplit2[i9]).intValue();
                        str36 = str36;
                        str37 = str37;
                        strArr2 = strArrSplit2;
                        str39 = str;
                        str5 = str2;
                        str38 = str3;
                    } else {
                        char cCharAt = strArrSplit2[i9].charAt(0);
                        String str43 = " ";
                        String str44 = "type:";
                        str4 = str42;
                        String str45 = "+++";
                        i3 = i9;
                        String str46 = "\\+";
                        strArr = strArrSplit2;
                        if (cCharAt == '+' || strArr[i3].equals(Marker.ANY_NON_NULL_MARKER) || strArr[i3].equals("+++") || strArr[i3].contains("+++") || strArr[i3].length() < 2) {
                            if (i3 > 0) {
                                int i10 = i3 - 1;
                                zContains = strArr[i10].contains("==");
                                str37 = str37;
                                if (zContains) {
                                    arrayList.add(new Bible("", strArr[i10].replace("==", "")));
                                }
                            } else {
                                str37 = str37;
                                zContains = false;
                            }
                            if (i == iIntValue3 && !zContains) {
                                int iIntValue4 = Integer.valueOf(str3).intValue() - 1;
                                int iIntValue5 = Integer.valueOf(str).intValue() - 1;
                                String str47 = iIntValue4 + Marker.ANY_NON_NULL_MARKER + iIntValue5;
                                if (!str40.equals("") && !str41.equals("")) {
                                    iIntValue = Integer.valueOf(str40).intValue() - 1;
                                    iIntValue2 = Integer.valueOf(str41).intValue() - 1;
                                } else {
                                    iIntValue = (str40.equals("") || !str41.equals("")) ? 0 : Integer.valueOf(str40).intValue() - 1;
                                    iIntValue2 = 0;
                                }
                                new ArrayList();
                                int i11 = iIntValue;
                                katamaras.loadinmapp(katamaras.choosebook(iIntValue4), iIntValue4, iIntValue5);
                                Iterator<Map.Entry<String, ArrayList<String>>> it3 = katamaras.levelsMap.entrySet().iterator();
                                String str48 = "";
                                int i12 = 1;
                                int i13 = 0;
                                while (it3.hasNext()) {
                                    Map.Entry<String, ArrayList<String>> next = it3.next();
                                    int i14 = iIntValue4;
                                    String key = next.getKey();
                                    Iterator<Map.Entry<String, ArrayList<String>>> it4 = it3;
                                    int i15 = i12;
                                    System.out.println(str36 + str47 + str36 + key);
                                    if (key.equals(AppEventsConstants.EVENT_PARAM_VALUE_NO)) {
                                        ArrayList<String> value = next.getValue();
                                        int iIntValue6 = Integer.valueOf(str).intValue();
                                        int i16 = i3 + 1;
                                        if (!str40.equals("") && !str41.equals("")) {
                                            i5 = iIntValue2;
                                            String[] strArr4 = strArr;
                                            String str49 = str40;
                                            int i17 = i3;
                                            if (i17 < strArr4.length - 1) {
                                                i3 = i17;
                                                System.out.println("data" + strArr4.length + "data2:" + i16 + "xml:" + strArr4[i16]);
                                                String[] strArrSplit3 = strArr4[i16].split(str46);
                                                int i18 = i3 + (-3);
                                                if (i18 >= 0) {
                                                    if (!strArr4[i18].contains(str45)) {
                                                        PrintStream printStream = System.out;
                                                        StringBuilder sb = new StringBuilder();
                                                        sb.append("data");
                                                        i8 = i18;
                                                        sb.append(strArr4[i8]);
                                                        printStream.println(sb.toString());
                                                        String[] strArrSplit4 = strArr4[i8].split(str46);
                                                        str25 = str4;
                                                        if (!strArrSplit4[0].equals(str25)) {
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str25)));
                                                            str24 = str3;
                                                        } else {
                                                            str24 = str3;
                                                            strArrSplit4[1].equals(str24);
                                                        }
                                                    } else {
                                                        i8 = i18;
                                                        str24 = str3;
                                                        str25 = str4;
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str25)));
                                                    }
                                                    if (strArrSplit3[0].equals(str25) || !strArrSplit3[1].equals(str24)) {
                                                        str13 = str44;
                                                        str10 = str24;
                                                        str26 = str45;
                                                        str11 = str43;
                                                        str27 = str25;
                                                        str28 = str49;
                                                        str29 = str46;
                                                        if (i8 >= 0) {
                                                            str9 = str26;
                                                            if (!strArr4[i8].contains(str9)) {
                                                                System.out.println("data" + strArr4[i8]);
                                                                str14 = str29;
                                                                strArrSplit = strArr4[i8].split(str14);
                                                                str30 = str27;
                                                                if (!strArrSplit[0].equals(str30)) {
                                                                    StringBuilder sb2 = new StringBuilder();
                                                                    String[] strArr5 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb2.append(strArr5[i14]);
                                                                    sb2.append(str11);
                                                                    sb2.append(iIntValue6);
                                                                    sb2.append(" : ");
                                                                    sb2.append(str41);
                                                                    sb2.append(" - ");
                                                                    sb2.append(str28);
                                                                    arrayList.add(new Bible("", sb2.toString()));
                                                                } else if (strArrSplit[1].equals(str10)) {
                                                                    str10 = str10;
                                                                } else {
                                                                    StringBuilder sb3 = new StringBuilder();
                                                                    str10 = str10;
                                                                    String[] strArr6 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb3.append(strArr6[i14]);
                                                                    sb3.append(str11);
                                                                    sb3.append(iIntValue6);
                                                                    sb3.append(" : ");
                                                                    sb3.append(str41);
                                                                    sb3.append(" - ");
                                                                    sb3.append(str28);
                                                                    arrayList.add(new Bible("", sb3.toString()));
                                                                }
                                                            } else {
                                                                str30 = str27;
                                                                str14 = str29;
                                                                StringBuilder sb4 = new StringBuilder();
                                                                String[] strArr7 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb4.append(strArr7[i14]);
                                                                sb4.append(str11);
                                                                sb4.append(iIntValue6);
                                                                sb4.append(" : ");
                                                                sb4.append(str41);
                                                                sb4.append(" - ");
                                                                sb4.append(str28);
                                                                arrayList.add(new Bible("", sb4.toString()));
                                                            }
                                                        } else {
                                                            str30 = str27;
                                                            str9 = str26;
                                                            str14 = str29;
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str30)));
                                                            StringBuilder sb5 = new StringBuilder();
                                                            String[] strArr8 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb5.append(strArr8[i14]);
                                                            sb5.append(str11);
                                                            sb5.append(iIntValue6);
                                                            sb5.append(" : ");
                                                            sb5.append(str41);
                                                            sb5.append(" - ");
                                                            sb5.append(str28);
                                                            arrayList.add(new Bible("", sb5.toString()));
                                                        }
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
                                                            str13 = str44;
                                                            StringBuilder sb6 = new StringBuilder();
                                                            str10 = str24;
                                                            String[] strArr9 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb6.append(strArr9[i14]);
                                                            str11 = str43;
                                                            sb6.append(str11);
                                                            sb6.append(iIntValue6);
                                                            sb6.append(" : ");
                                                            sb6.append(str41);
                                                            sb6.append(" - ");
                                                            str33 = str25;
                                                            str28 = str49;
                                                            sb6.append(str28);
                                                            str34 = str46;
                                                            sb6.append(" , ");
                                                            sb6.append(str51);
                                                            sb6.append(" : ");
                                                            sb6.append(str32);
                                                            sb6.append(" - ");
                                                            sb6.append(str31);
                                                            arrayList.add(new Bible("", sb6.toString()));
                                                        } else {
                                                            str13 = str44;
                                                            str10 = str24;
                                                            str11 = str43;
                                                            str33 = str25;
                                                            str28 = str49;
                                                            str34 = str46;
                                                            if (!str31.equals("") && str32.equals("")) {
                                                                StringBuilder sb7 = new StringBuilder();
                                                                String[] strArr10 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb7.append(strArr10[i14]);
                                                                sb7.append(str11);
                                                                sb7.append(iIntValue6);
                                                                sb7.append(" : ");
                                                                sb7.append(str41);
                                                                sb7.append(" - ");
                                                                sb7.append(str28);
                                                                sb7.append(" , ");
                                                                sb7.append(str51);
                                                                sb7.append(" : ");
                                                                sb7.append(str31);
                                                                arrayList.add(new Bible("", sb7.toString()));
                                                            } else {
                                                                StringBuilder sb8 = new StringBuilder();
                                                                String[] strArr11 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb8.append(strArr11[i14]);
                                                                sb8.append(str11);
                                                                sb8.append(iIntValue6);
                                                                sb8.append(" : ");
                                                                sb8.append(str41);
                                                                sb8.append(" - ");
                                                                sb8.append(str28);
                                                                sb8.append(" , ");
                                                                sb8.append(str51);
                                                                arrayList.add(new Bible("", sb8.toString()));
                                                            }
                                                        }
                                                        str30 = str33;
                                                        str9 = str45;
                                                        str14 = str34;
                                                    }
                                                    str15 = str28;
                                                    str12 = str30;
                                                    strArr3 = strArr4;
                                                    i6 = 0;
                                                } else {
                                                    i8 = i18;
                                                    str24 = str3;
                                                    str25 = str4;
                                                }
                                                if (strArrSplit3[0].equals(str25)) {
                                                    str13 = str44;
                                                    str10 = str24;
                                                    str26 = str45;
                                                    str11 = str43;
                                                    str27 = str25;
                                                    str28 = str49;
                                                    str29 = str46;
                                                    if (i8 >= 0) {
                                                        str9 = str26;
                                                        if (!strArr4[i8].contains(str9)) {
                                                            System.out.println("data" + strArr4[i8]);
                                                            str14 = str29;
                                                            strArrSplit = strArr4[i8].split(str14);
                                                            str30 = str27;
                                                            if (!strArrSplit[0].equals(str30)) {
                                                                StringBuilder sb9 = new StringBuilder();
                                                                String[] strArr12 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb9.append(strArr12[i14]);
                                                                sb9.append(str11);
                                                                sb9.append(iIntValue6);
                                                                sb9.append(" : ");
                                                                sb9.append(str41);
                                                                sb9.append(" - ");
                                                                sb9.append(str28);
                                                                arrayList.add(new Bible("", sb9.toString()));
                                                            } else if (strArrSplit[1].equals(str10)) {
                                                                StringBuilder sb10 = new StringBuilder();
                                                                str10 = str10;
                                                                String[] strArr13 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb10.append(strArr13[i14]);
                                                                sb10.append(str11);
                                                                sb10.append(iIntValue6);
                                                                sb10.append(" : ");
                                                                sb10.append(str41);
                                                                sb10.append(" - ");
                                                                sb10.append(str28);
                                                                arrayList.add(new Bible("", sb10.toString()));
                                                            } else {
                                                                str10 = str10;
                                                            }
                                                        } else {
                                                            str30 = str27;
                                                            str14 = str29;
                                                            StringBuilder sb11 = new StringBuilder();
                                                            String[] strArr14 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb11.append(strArr14[i14]);
                                                            sb11.append(str11);
                                                            sb11.append(iIntValue6);
                                                            sb11.append(" : ");
                                                            sb11.append(str41);
                                                            sb11.append(" - ");
                                                            sb11.append(str28);
                                                            arrayList.add(new Bible("", sb11.toString()));
                                                        }
                                                    } else {
                                                        str30 = str27;
                                                        str9 = str26;
                                                        str14 = str29;
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str30)));
                                                        StringBuilder sb12 = new StringBuilder();
                                                        String[] strArr15 = katamaras.books;
                                                        Integer.valueOf(i14).getClass();
                                                        sb12.append(strArr15[i14]);
                                                        sb12.append(str11);
                                                        sb12.append(iIntValue6);
                                                        sb12.append(" : ");
                                                        sb12.append(str41);
                                                        sb12.append(" - ");
                                                        sb12.append(str28);
                                                        arrayList.add(new Bible("", sb12.toString()));
                                                    }
                                                } else {
                                                    str13 = str44;
                                                    str10 = str24;
                                                    str26 = str45;
                                                    str11 = str43;
                                                    str27 = str25;
                                                    str28 = str49;
                                                    str29 = str46;
                                                    if (i8 >= 0) {
                                                        str9 = str26;
                                                        if (!strArr4[i8].contains(str9)) {
                                                            System.out.println("data" + strArr4[i8]);
                                                            str14 = str29;
                                                            strArrSplit = strArr4[i8].split(str14);
                                                            str30 = str27;
                                                            if (!strArrSplit[0].equals(str30)) {
                                                                StringBuilder sb13 = new StringBuilder();
                                                                String[] strArr16 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb13.append(strArr16[i14]);
                                                                sb13.append(str11);
                                                                sb13.append(iIntValue6);
                                                                sb13.append(" : ");
                                                                sb13.append(str41);
                                                                sb13.append(" - ");
                                                                sb13.append(str28);
                                                                arrayList.add(new Bible("", sb13.toString()));
                                                            } else if (strArrSplit[1].equals(str10)) {
                                                                StringBuilder sb14 = new StringBuilder();
                                                                str10 = str10;
                                                                String[] strArr17 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb14.append(strArr17[i14]);
                                                                sb14.append(str11);
                                                                sb14.append(iIntValue6);
                                                                sb14.append(" : ");
                                                                sb14.append(str41);
                                                                sb14.append(" - ");
                                                                sb14.append(str28);
                                                                arrayList.add(new Bible("", sb14.toString()));
                                                            } else {
                                                                str10 = str10;
                                                            }
                                                        } else {
                                                            str30 = str27;
                                                            str14 = str29;
                                                            StringBuilder sb15 = new StringBuilder();
                                                            String[] strArr18 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb15.append(strArr18[i14]);
                                                            sb15.append(str11);
                                                            sb15.append(iIntValue6);
                                                            sb15.append(" : ");
                                                            sb15.append(str41);
                                                            sb15.append(" - ");
                                                            sb15.append(str28);
                                                            arrayList.add(new Bible("", sb15.toString()));
                                                        }
                                                    } else {
                                                        str30 = str27;
                                                        str9 = str26;
                                                        str14 = str29;
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str30)));
                                                        StringBuilder sb16 = new StringBuilder();
                                                        String[] strArr19 = katamaras.books;
                                                        Integer.valueOf(i14).getClass();
                                                        sb16.append(strArr19[i14]);
                                                        sb16.append(str11);
                                                        sb16.append(iIntValue6);
                                                        sb16.append(" : ");
                                                        sb16.append(str41);
                                                        sb16.append(" - ");
                                                        sb16.append(str28);
                                                        arrayList.add(new Bible("", sb16.toString()));
                                                    }
                                                }
                                                str15 = str28;
                                                str12 = str30;
                                                strArr3 = strArr4;
                                                i6 = 0;
                                            } else {
                                                i3 = i17;
                                                str9 = str45;
                                                str10 = str3;
                                                str11 = str43;
                                                String str52 = str4;
                                                str14 = str46;
                                                str13 = str44;
                                                str12 = str52;
                                                str15 = str49;
                                                i6 = 0;
                                                strArr3 = strArr4;
                                            }
                                            str16 = str41;
                                        } else {
                                            str14 = str46;
                                            str9 = str45;
                                            str12 = str4;
                                            str13 = str44;
                                            i5 = iIntValue2;
                                            str10 = str3;
                                            String[] strArr20 = strArr;
                                            str15 = str40;
                                            str11 = str43;
                                            if (!str15.equals("") && str41.equals("")) {
                                                strArr20[i16].split(str14);
                                                int i19 = i3 - 3;
                                                if (i19 >= 0) {
                                                    i7 = i19;
                                                    if (strArr20[i7].contains(str9) || !strArr20[i7].split(str14)[0].equals(str12)) {
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                    }
                                                } else {
                                                    i7 = i19;
                                                    arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                }
                                                int length = strArr20.length - 2;
                                                str16 = str41;
                                                int i20 = i3;
                                                if (i20 < length) {
                                                    String[] strArrSplit5 = strArr20[i16].split(str14);
                                                    i3 = i20;
                                                    if (strArrSplit5[0].equals(str12)) {
                                                        String str53 = strArrSplit5[1];
                                                        String str54 = strArrSplit5[2];
                                                        strArr3 = strArr20;
                                                        System.out.println(str13 + str12);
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
                                                            str13 = str13;
                                                            StringBuilder sb17 = new StringBuilder();
                                                            str22 = str12;
                                                            String[] strArr21 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb17.append(strArr21[i14]);
                                                            sb17.append(str11);
                                                            sb17.append(iIntValue6);
                                                            sb17.append(" : ");
                                                            sb17.append(str15);
                                                            sb17.append(" , ");
                                                            sb17.append(str54);
                                                            sb17.append(" : ");
                                                            sb17.append(str21);
                                                            sb17.append(" -");
                                                            sb17.append(str20);
                                                            arrayList.add(new Bible("", sb17.toString()));
                                                        } else {
                                                            str13 = str13;
                                                            str22 = str12;
                                                            if (!str20.equals("") && str21.equals("")) {
                                                                StringBuilder sb18 = new StringBuilder();
                                                                String[] strArr22 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb18.append(strArr22[i14]);
                                                                sb18.append(str11);
                                                                sb18.append(iIntValue6);
                                                                sb18.append(" : ");
                                                                sb18.append(str15);
                                                                sb18.append(" , ");
                                                                sb18.append(str54);
                                                                sb18.append(" : ");
                                                                sb18.append(str20);
                                                                arrayList.add(new Bible("", sb18.toString()));
                                                            } else {
                                                                StringBuilder sb19 = new StringBuilder();
                                                                String[] strArr23 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb19.append(strArr23[i14]);
                                                                sb19.append(str11);
                                                                sb19.append(iIntValue6);
                                                                sb19.append(" : ");
                                                                sb19.append(str15);
                                                                sb19.append(", ");
                                                                sb19.append(str54);
                                                                arrayList.add(new Bible("", sb19.toString()));
                                                            }
                                                        }
                                                        str14 = str14;
                                                        str12 = str22;
                                                    } else {
                                                        strArr3 = strArr20;
                                                        if (i7 >= 0) {
                                                            if (!strArr3[i7].contains(str9)) {
                                                                System.out.println("data" + strArr3[i7]);
                                                                str14 = str14;
                                                                str12 = str12;
                                                                if (!strArr3[i7].split(str14)[0].equals(str12)) {
                                                                    StringBuilder sb20 = new StringBuilder();
                                                                    String[] strArr24 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb20.append(strArr24[i14]);
                                                                    sb20.append(str11);
                                                                    sb20.append(iIntValue6);
                                                                    sb20.append(" : ");
                                                                    sb20.append(str15);
                                                                    arrayList.add(new Bible("", sb20.toString()));
                                                                }
                                                            } else {
                                                                str14 = str14;
                                                                str12 = str12;
                                                                StringBuilder sb21 = new StringBuilder();
                                                                String[] strArr25 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb21.append(strArr25[i14]);
                                                                sb21.append(str11);
                                                                sb21.append(iIntValue6);
                                                                sb21.append(" : ");
                                                                sb21.append(str15);
                                                                arrayList.add(new Bible("", sb21.toString()));
                                                            }
                                                        } else {
                                                            str14 = str14;
                                                            str12 = str12;
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                        }
                                                    }
                                                } else {
                                                    strArr3 = strArr20;
                                                    i3 = i20;
                                                }
                                            } else {
                                                str16 = str41;
                                                strArr20[i16].split(str14);
                                                int i21 = i3 - 3;
                                                if (i21 >= 0 && (strArr20[i21].contains(str9) || !strArr20[i21].split(str14)[0].equals(str12))) {
                                                    arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                }
                                                strArr3 = strArr20;
                                                int i22 = i3;
                                                if (i22 >= strArr20.length - 2 || strArr3[i22].contains(str9)) {
                                                    i3 = i22;
                                                } else {
                                                    String[] strArrSplit6 = strArr3[i16].split(str14);
                                                    i3 = i22;
                                                    if (strArrSplit6[0].equals(str12)) {
                                                        String str55 = strArrSplit6[1];
                                                        String str56 = strArrSplit6[2];
                                                        str15 = str15;
                                                        System.out.println(str13 + str12);
                                                        if (strArrSplit6.length != 4) {
                                                            str17 = "";
                                                        } else {
                                                            str17 = strArrSplit6[3];
                                                        }
                                                        str13 = str13;
                                                        if (strArrSplit6.length != 5) {
                                                            str18 = "";
                                                        } else {
                                                            str17 = strArrSplit6[3];
                                                            str18 = strArrSplit6[4];
                                                        }
                                                        if (!str17.equals("") && !str18.equals("")) {
                                                            StringBuilder sb22 = new StringBuilder();
                                                            str19 = str12;
                                                            String[] strArr26 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb22.append(strArr26[i14]);
                                                            sb22.append(str11);
                                                            sb22.append(iIntValue6);
                                                            sb22.append(" , ");
                                                            sb22.append(str56);
                                                            sb22.append(" : ");
                                                            sb22.append(str18);
                                                            sb22.append(" - ");
                                                            sb22.append(str17);
                                                            arrayList.add(new Bible("", sb22.toString()));
                                                        } else {
                                                            str19 = str12;
                                                            if (!str17.equals("") && str18.equals("")) {
                                                                StringBuilder sb23 = new StringBuilder();
                                                                String[] strArr27 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb23.append(strArr27[i14]);
                                                                sb23.append(str11);
                                                                sb23.append(iIntValue6);
                                                                sb23.append(" , ");
                                                                sb23.append(str56);
                                                                sb23.append(" : ");
                                                                sb23.append(str17);
                                                                arrayList.add(new Bible("", sb23.toString()));
                                                            } else {
                                                                StringBuilder sb24 = new StringBuilder();
                                                                String[] strArr28 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb24.append(strArr28[i14]);
                                                                sb24.append(str11);
                                                                sb24.append(iIntValue6);
                                                                sb24.append(" , ");
                                                                sb24.append(str56);
                                                                arrayList.add(new Bible("", sb24.toString()));
                                                            }
                                                        }
                                                        str14 = str14;
                                                        str12 = str19;
                                                        i6 = 0;
                                                    } else {
                                                        str15 = str15;
                                                        if (i21 >= 0) {
                                                            if (!strArr3[i21].contains(str9)) {
                                                                System.out.println("data" + strArr3[i21]);
                                                                str14 = str14;
                                                                String[] strArrSplit7 = strArr3[i21].split(str14);
                                                                i6 = 0;
                                                                str12 = str12;
                                                                if (!strArrSplit7[0].equals(str12)) {
                                                                    StringBuilder sb25 = new StringBuilder();
                                                                    String[] strArr29 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb25.append(strArr29[i14]);
                                                                    sb25.append(str11);
                                                                    sb25.append(iIntValue6);
                                                                    arrayList.add(new Bible("", sb25.toString()));
                                                                }
                                                            } else {
                                                                str14 = str14;
                                                                str12 = str12;
                                                                i6 = 0;
                                                                StringBuilder sb26 = new StringBuilder();
                                                                String[] strArr30 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb26.append(strArr30[i14]);
                                                                sb26.append(str11);
                                                                sb26.append(iIntValue6);
                                                                arrayList.add(new Bible("", sb26.toString()));
                                                            }
                                                        } else {
                                                            str14 = str14;
                                                            str12 = str12;
                                                            i6 = 0;
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                        }
                                                    }
                                                }
                                            }
                                            i6 = 0;
                                        }
                                        Iterator<String> it5 = value.iterator();
                                        int i23 = i6;
                                        int i24 = i11;
                                        int i25 = i13;
                                        String str57 = str48;
                                        int i26 = i15;
                                        while (it5.hasNext()) {
                                            String next2 = it5.next();
                                            String str58 = str15;
                                            if (str58.equals("")) {
                                                it2 = it5;
                                                str23 = str16;
                                            } else {
                                                it2 = it5;
                                                str23 = str16;
                                                if (!str23.equals("")) {
                                                    if (i23 >= i24) {
                                                        PrintStream printStream2 = System.out;
                                                        StringBuilder sb27 = new StringBuilder();
                                                        str2 = str2;
                                                        sb27.append(str2);
                                                        sb27.append(i24);
                                                        printStream2.println(sb27.toString());
                                                        System.out.println(str2 + i24);
                                                        String str59 = str57 + next2 + "<br>";
                                                        i5 = i5;
                                                        if (i24 <= i5) {
                                                            i24++;
                                                            arrayList.add(new Bible(String.valueOf(i24), next2));
                                                        }
                                                        str57 = str59;
                                                    } else {
                                                        str2 = str2;
                                                        i5 = i5;
                                                    }
                                                    i23++;
                                                }
                                                str16 = str23;
                                                i5 = i5;
                                                str2 = str2;
                                                it5 = it2;
                                                i26 = i26;
                                                str14 = str14;
                                                str15 = str58;
                                            }
                                            if (str58.equals("") || !str23.equals("")) {
                                                str57 = str57 + next2 + "<br>";
                                                arrayList.add(new Bible(String.valueOf(i26), next2));
                                                i26++;
                                            } else {
                                                if (i24 == i25) {
                                                    arrayList.add(new Bible(String.valueOf(i24 + 1), next2));
                                                }
                                                i25++;
                                            }
                                            i23 = i23;
                                            str16 = str23;
                                            i5 = i5;
                                            str2 = str2;
                                            it5 = it2;
                                            i26 = i26;
                                            str14 = str14;
                                            str15 = str58;
                                        }
                                        str6 = str14;
                                        str8 = str16;
                                        str7 = str15;
                                        i4 = i5;
                                        i11 = i24;
                                        i13 = i25;
                                        str48 = str57;
                                        i15 = i26;
                                    } else {
                                        str6 = str46;
                                        i4 = iIntValue2;
                                        str7 = str40;
                                        str8 = str41;
                                        str9 = str45;
                                        str10 = str3;
                                        str11 = str43;
                                        str12 = str4;
                                        strArr3 = strArr;
                                        str13 = str44;
                                    }
                                    katamaras = this;
                                    str41 = str8;
                                    str2 = str2;
                                    str43 = str11;
                                    str44 = str13;
                                    it3 = it4;
                                    i12 = i15;
                                    str47 = str47;
                                    iIntValue3 = iIntValue3;
                                    strArr = strArr3;
                                    str46 = str6;
                                    str3 = str10;
                                    str40 = str7;
                                    str4 = str12;
                                    iIntValue2 = i4;
                                    str45 = str9;
                                    iIntValue4 = i14;
                                    str36 = str36;
                                }
                            }
                            str36 = str36;
                            int i27 = iIntValue3;
                            String str60 = str40;
                            String str61 = str41;
                            String str62 = str45;
                            str5 = str2;
                            String str63 = str3;
                            str42 = str4;
                            strArr2 = strArr;
                            if (strArr2[i3].equals(str62) || strArr2[i3].contains(str62)) {
                                str38 = "";
                                str39 = str38;
                                str40 = str39;
                                str41 = str40;
                                iIntValue3 = 0;
                            } else {
                                str41 = str61;
                                str40 = str60;
                                str39 = str;
                                iIntValue3 = i27;
                                str38 = str63;
                            }
                            i9 = i3;
                        } else {
                            if (!strArr[i3].contains("==")) {
                                String[] strArrSplit8 = strArr[i3].split("\\+");
                                str42 = strArrSplit8[0];
                                if (i == iIntValue3 && (str42.equals("Mm") || str42.equals("MM") || str42.equals("mm") || str42.equals(DateFormat.MINUTE) || str42.equals(DateFormat.NUM_MONTH) || str42.contains("Mb") || str42.contains("mb") || str42.contains("Ma") || str42.contains("ma"))) {
                                    Log.d(str37, "inside" + str42);
                                    Log.d(str37, "soomday" + i + " day=" + iIntValue3);
                                    katamaras.loadmazmor(strArr[i3], 0, arrayList);
                                    i9 = i3 + 1;
                                    str36 = str36;
                                    str37 = str37;
                                    str39 = str;
                                    str5 = str2;
                                    str38 = str3;
                                } else {
                                    str42 = strArrSplit8[0];
                                    System.out.println("day:" + strArr[i3]);
                                    str38 = strArrSplit8[1];
                                    if (strArrSplit8.length <= 2) {
                                        str39 = "";
                                    } else {
                                        str39 = strArrSplit8[2];
                                    }
                                    System.out.println("type:" + str42);
                                    if (strArrSplit8.length != 4) {
                                        str40 = "";
                                    } else {
                                        str40 = strArrSplit8[3];
                                    }
                                    if (strArrSplit8.length != 5) {
                                        str41 = "";
                                    } else {
                                        str40 = strArrSplit8[3];
                                        str41 = strArrSplit8[4];
                                    }
                                    str5 = str2;
                                }
                                strArr2 = strArr;
                            }
                            i9 = i3;
                            strArr2 = strArr;
                        }
                    }
                    i9++;
                    katamaras = this;
                    str35 = str5;
                    str37 = str37;
                    str36 = str36;
                    strArrSplit2 = strArr2;
                }
                str36 = str36;
                str37 = str37;
                str39 = str;
                str5 = str2;
                str38 = str3;
                str42 = str4;
                i9 = i3;
                strArr2 = strArr;
                i9++;
                katamaras = this;
                str35 = str5;
                str37 = str37;
                str36 = str36;
                strArrSplit2 = strArr2;
            }
        } catch (IOException e) {
            e.printStackTrace();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:138:0x04f2  */
    /* JADX WARN: Code duplicated, block: B:140:0x0504 A[Catch: Exception -> 0x0c38, IOException -> 0x0c3d, TryCatch #2 {IOException -> 0x0c3d, Exception -> 0x0c38, blocks: (B:3:0x0020, B:5:0x003c, B:7:0x003f, B:10:0x0057, B:13:0x006c, B:15:0x0074, B:17:0x007c, B:18:0x0081, B:19:0x0098, B:22:0x00b6, B:24:0x00be, B:26:0x00c6, B:28:0x00ce, B:31:0x00d9, B:37:0x00f5, B:39:0x0100, B:41:0x0108, B:43:0x0110, B:45:0x0118, B:47:0x0120, B:49:0x0128, B:51:0x0130, B:53:0x0138, B:55:0x0140, B:57:0x0148, B:58:0x018d, B:60:0x01b0, B:62:0x01b5, B:64:0x01cd, B:66:0x01d2, B:68:0x01d6, B:72:0x01ee, B:74:0x01fb, B:79:0x0216, B:81:0x0244, B:83:0x024a, B:91:0x027c, B:92:0x0299, B:94:0x029f, B:96:0x02d5, B:99:0x02fb, B:101:0x0301, B:103:0x0312, B:105:0x0348, B:107:0x0350, B:109:0x0379, B:114:0x03af, B:116:0x03b8, B:118:0x03c2, B:120:0x03e0, B:122:0x03e4, B:124:0x03ea, B:126:0x03f2, B:128:0x03f8, B:130:0x03fe, B:249:0x0aa6, B:250:0x0ab3, B:252:0x0ab9, B:256:0x0acd, B:259:0x0ad5, B:261:0x0b1b, B:264:0x0b35, B:267:0x0b51, B:269:0x0b57, B:272:0x0b5f, B:273:0x0b6d, B:275:0x0b72, B:131:0x0455, B:133:0x046b, B:135:0x0471, B:136:0x04b1, B:140:0x0504, B:142:0x050e, B:144:0x0537, B:145:0x056a, B:147:0x0576, B:149:0x05af, B:150:0x05e5, B:110:0x0388, B:111:0x0392, B:154:0x064f, B:156:0x066c, B:158:0x0672, B:160:0x067b, B:162:0x0685, B:164:0x0695, B:168:0x06c6, B:170:0x06d3, B:172:0x06e5, B:174:0x070b, B:176:0x070f, B:178:0x0715, B:180:0x071d, B:182:0x0723, B:184:0x0729, B:185:0x076e, B:187:0x0778, B:189:0x077e, B:190:0x07b6, B:194:0x07f7, B:196:0x07ff, B:198:0x0828, B:199:0x0854, B:200:0x0884, B:166:0x06a7, B:167:0x06b6, B:203:0x089d, B:205:0x08ac, B:207:0x08b4, B:209:0x08c4, B:212:0x08e4, B:214:0x08f1, B:216:0x08f9, B:218:0x090b, B:220:0x0931, B:222:0x0935, B:224:0x093b, B:226:0x0945, B:228:0x094b, B:230:0x0951, B:231:0x098b, B:233:0x0993, B:235:0x0999, B:236:0x09cb, B:240:0x0a09, B:242:0x0a11, B:244:0x0a3a, B:245:0x0a60, B:246:0x0a8b, B:210:0x08d3, B:84:0x0261, B:86:0x0267, B:88:0x026d, B:280:0x0bf9, B:282:0x0c10), top: B:294:0x0020 }] */
    /* JADX WARN: Code duplicated, block: B:142:0x050e A[Catch: Exception -> 0x0c38, IOException -> 0x0c3d, TryCatch #2 {IOException -> 0x0c3d, Exception -> 0x0c38, blocks: (B:3:0x0020, B:5:0x003c, B:7:0x003f, B:10:0x0057, B:13:0x006c, B:15:0x0074, B:17:0x007c, B:18:0x0081, B:19:0x0098, B:22:0x00b6, B:24:0x00be, B:26:0x00c6, B:28:0x00ce, B:31:0x00d9, B:37:0x00f5, B:39:0x0100, B:41:0x0108, B:43:0x0110, B:45:0x0118, B:47:0x0120, B:49:0x0128, B:51:0x0130, B:53:0x0138, B:55:0x0140, B:57:0x0148, B:58:0x018d, B:60:0x01b0, B:62:0x01b5, B:64:0x01cd, B:66:0x01d2, B:68:0x01d6, B:72:0x01ee, B:74:0x01fb, B:79:0x0216, B:81:0x0244, B:83:0x024a, B:91:0x027c, B:92:0x0299, B:94:0x029f, B:96:0x02d5, B:99:0x02fb, B:101:0x0301, B:103:0x0312, B:105:0x0348, B:107:0x0350, B:109:0x0379, B:114:0x03af, B:116:0x03b8, B:118:0x03c2, B:120:0x03e0, B:122:0x03e4, B:124:0x03ea, B:126:0x03f2, B:128:0x03f8, B:130:0x03fe, B:249:0x0aa6, B:250:0x0ab3, B:252:0x0ab9, B:256:0x0acd, B:259:0x0ad5, B:261:0x0b1b, B:264:0x0b35, B:267:0x0b51, B:269:0x0b57, B:272:0x0b5f, B:273:0x0b6d, B:275:0x0b72, B:131:0x0455, B:133:0x046b, B:135:0x0471, B:136:0x04b1, B:140:0x0504, B:142:0x050e, B:144:0x0537, B:145:0x056a, B:147:0x0576, B:149:0x05af, B:150:0x05e5, B:110:0x0388, B:111:0x0392, B:154:0x064f, B:156:0x066c, B:158:0x0672, B:160:0x067b, B:162:0x0685, B:164:0x0695, B:168:0x06c6, B:170:0x06d3, B:172:0x06e5, B:174:0x070b, B:176:0x070f, B:178:0x0715, B:180:0x071d, B:182:0x0723, B:184:0x0729, B:185:0x076e, B:187:0x0778, B:189:0x077e, B:190:0x07b6, B:194:0x07f7, B:196:0x07ff, B:198:0x0828, B:199:0x0854, B:200:0x0884, B:166:0x06a7, B:167:0x06b6, B:203:0x089d, B:205:0x08ac, B:207:0x08b4, B:209:0x08c4, B:212:0x08e4, B:214:0x08f1, B:216:0x08f9, B:218:0x090b, B:220:0x0931, B:222:0x0935, B:224:0x093b, B:226:0x0945, B:228:0x094b, B:230:0x0951, B:231:0x098b, B:233:0x0993, B:235:0x0999, B:236:0x09cb, B:240:0x0a09, B:242:0x0a11, B:244:0x0a3a, B:245:0x0a60, B:246:0x0a8b, B:210:0x08d3, B:84:0x0261, B:86:0x0267, B:88:0x026d, B:280:0x0bf9, B:282:0x0c10), top: B:294:0x0020 }] */
    /* JADX WARN: Code duplicated, block: B:144:0x0537 A[Catch: Exception -> 0x0c38, IOException -> 0x0c3d, TryCatch #2 {IOException -> 0x0c3d, Exception -> 0x0c38, blocks: (B:3:0x0020, B:5:0x003c, B:7:0x003f, B:10:0x0057, B:13:0x006c, B:15:0x0074, B:17:0x007c, B:18:0x0081, B:19:0x0098, B:22:0x00b6, B:24:0x00be, B:26:0x00c6, B:28:0x00ce, B:31:0x00d9, B:37:0x00f5, B:39:0x0100, B:41:0x0108, B:43:0x0110, B:45:0x0118, B:47:0x0120, B:49:0x0128, B:51:0x0130, B:53:0x0138, B:55:0x0140, B:57:0x0148, B:58:0x018d, B:60:0x01b0, B:62:0x01b5, B:64:0x01cd, B:66:0x01d2, B:68:0x01d6, B:72:0x01ee, B:74:0x01fb, B:79:0x0216, B:81:0x0244, B:83:0x024a, B:91:0x027c, B:92:0x0299, B:94:0x029f, B:96:0x02d5, B:99:0x02fb, B:101:0x0301, B:103:0x0312, B:105:0x0348, B:107:0x0350, B:109:0x0379, B:114:0x03af, B:116:0x03b8, B:118:0x03c2, B:120:0x03e0, B:122:0x03e4, B:124:0x03ea, B:126:0x03f2, B:128:0x03f8, B:130:0x03fe, B:249:0x0aa6, B:250:0x0ab3, B:252:0x0ab9, B:256:0x0acd, B:259:0x0ad5, B:261:0x0b1b, B:264:0x0b35, B:267:0x0b51, B:269:0x0b57, B:272:0x0b5f, B:273:0x0b6d, B:275:0x0b72, B:131:0x0455, B:133:0x046b, B:135:0x0471, B:136:0x04b1, B:140:0x0504, B:142:0x050e, B:144:0x0537, B:145:0x056a, B:147:0x0576, B:149:0x05af, B:150:0x05e5, B:110:0x0388, B:111:0x0392, B:154:0x064f, B:156:0x066c, B:158:0x0672, B:160:0x067b, B:162:0x0685, B:164:0x0695, B:168:0x06c6, B:170:0x06d3, B:172:0x06e5, B:174:0x070b, B:176:0x070f, B:178:0x0715, B:180:0x071d, B:182:0x0723, B:184:0x0729, B:185:0x076e, B:187:0x0778, B:189:0x077e, B:190:0x07b6, B:194:0x07f7, B:196:0x07ff, B:198:0x0828, B:199:0x0854, B:200:0x0884, B:166:0x06a7, B:167:0x06b6, B:203:0x089d, B:205:0x08ac, B:207:0x08b4, B:209:0x08c4, B:212:0x08e4, B:214:0x08f1, B:216:0x08f9, B:218:0x090b, B:220:0x0931, B:222:0x0935, B:224:0x093b, B:226:0x0945, B:228:0x094b, B:230:0x0951, B:231:0x098b, B:233:0x0993, B:235:0x0999, B:236:0x09cb, B:240:0x0a09, B:242:0x0a11, B:244:0x0a3a, B:245:0x0a60, B:246:0x0a8b, B:210:0x08d3, B:84:0x0261, B:86:0x0267, B:88:0x026d, B:280:0x0bf9, B:282:0x0c10), top: B:294:0x0020 }] */
    /* JADX WARN: Code duplicated, block: B:145:0x056a A[Catch: Exception -> 0x0c38, IOException -> 0x0c3d, TryCatch #2 {IOException -> 0x0c3d, Exception -> 0x0c38, blocks: (B:3:0x0020, B:5:0x003c, B:7:0x003f, B:10:0x0057, B:13:0x006c, B:15:0x0074, B:17:0x007c, B:18:0x0081, B:19:0x0098, B:22:0x00b6, B:24:0x00be, B:26:0x00c6, B:28:0x00ce, B:31:0x00d9, B:37:0x00f5, B:39:0x0100, B:41:0x0108, B:43:0x0110, B:45:0x0118, B:47:0x0120, B:49:0x0128, B:51:0x0130, B:53:0x0138, B:55:0x0140, B:57:0x0148, B:58:0x018d, B:60:0x01b0, B:62:0x01b5, B:64:0x01cd, B:66:0x01d2, B:68:0x01d6, B:72:0x01ee, B:74:0x01fb, B:79:0x0216, B:81:0x0244, B:83:0x024a, B:91:0x027c, B:92:0x0299, B:94:0x029f, B:96:0x02d5, B:99:0x02fb, B:101:0x0301, B:103:0x0312, B:105:0x0348, B:107:0x0350, B:109:0x0379, B:114:0x03af, B:116:0x03b8, B:118:0x03c2, B:120:0x03e0, B:122:0x03e4, B:124:0x03ea, B:126:0x03f2, B:128:0x03f8, B:130:0x03fe, B:249:0x0aa6, B:250:0x0ab3, B:252:0x0ab9, B:256:0x0acd, B:259:0x0ad5, B:261:0x0b1b, B:264:0x0b35, B:267:0x0b51, B:269:0x0b57, B:272:0x0b5f, B:273:0x0b6d, B:275:0x0b72, B:131:0x0455, B:133:0x046b, B:135:0x0471, B:136:0x04b1, B:140:0x0504, B:142:0x050e, B:144:0x0537, B:145:0x056a, B:147:0x0576, B:149:0x05af, B:150:0x05e5, B:110:0x0388, B:111:0x0392, B:154:0x064f, B:156:0x066c, B:158:0x0672, B:160:0x067b, B:162:0x0685, B:164:0x0695, B:168:0x06c6, B:170:0x06d3, B:172:0x06e5, B:174:0x070b, B:176:0x070f, B:178:0x0715, B:180:0x071d, B:182:0x0723, B:184:0x0729, B:185:0x076e, B:187:0x0778, B:189:0x077e, B:190:0x07b6, B:194:0x07f7, B:196:0x07ff, B:198:0x0828, B:199:0x0854, B:200:0x0884, B:166:0x06a7, B:167:0x06b6, B:203:0x089d, B:205:0x08ac, B:207:0x08b4, B:209:0x08c4, B:212:0x08e4, B:214:0x08f1, B:216:0x08f9, B:218:0x090b, B:220:0x0931, B:222:0x0935, B:224:0x093b, B:226:0x0945, B:228:0x094b, B:230:0x0951, B:231:0x098b, B:233:0x0993, B:235:0x0999, B:236:0x09cb, B:240:0x0a09, B:242:0x0a11, B:244:0x0a3a, B:245:0x0a60, B:246:0x0a8b, B:210:0x08d3, B:84:0x0261, B:86:0x0267, B:88:0x026d, B:280:0x0bf9, B:282:0x0c10), top: B:294:0x0020 }] */
    /* JADX WARN: Code duplicated, block: B:147:0x0576 A[Catch: Exception -> 0x0c38, IOException -> 0x0c3d, TryCatch #2 {IOException -> 0x0c3d, Exception -> 0x0c38, blocks: (B:3:0x0020, B:5:0x003c, B:7:0x003f, B:10:0x0057, B:13:0x006c, B:15:0x0074, B:17:0x007c, B:18:0x0081, B:19:0x0098, B:22:0x00b6, B:24:0x00be, B:26:0x00c6, B:28:0x00ce, B:31:0x00d9, B:37:0x00f5, B:39:0x0100, B:41:0x0108, B:43:0x0110, B:45:0x0118, B:47:0x0120, B:49:0x0128, B:51:0x0130, B:53:0x0138, B:55:0x0140, B:57:0x0148, B:58:0x018d, B:60:0x01b0, B:62:0x01b5, B:64:0x01cd, B:66:0x01d2, B:68:0x01d6, B:72:0x01ee, B:74:0x01fb, B:79:0x0216, B:81:0x0244, B:83:0x024a, B:91:0x027c, B:92:0x0299, B:94:0x029f, B:96:0x02d5, B:99:0x02fb, B:101:0x0301, B:103:0x0312, B:105:0x0348, B:107:0x0350, B:109:0x0379, B:114:0x03af, B:116:0x03b8, B:118:0x03c2, B:120:0x03e0, B:122:0x03e4, B:124:0x03ea, B:126:0x03f2, B:128:0x03f8, B:130:0x03fe, B:249:0x0aa6, B:250:0x0ab3, B:252:0x0ab9, B:256:0x0acd, B:259:0x0ad5, B:261:0x0b1b, B:264:0x0b35, B:267:0x0b51, B:269:0x0b57, B:272:0x0b5f, B:273:0x0b6d, B:275:0x0b72, B:131:0x0455, B:133:0x046b, B:135:0x0471, B:136:0x04b1, B:140:0x0504, B:142:0x050e, B:144:0x0537, B:145:0x056a, B:147:0x0576, B:149:0x05af, B:150:0x05e5, B:110:0x0388, B:111:0x0392, B:154:0x064f, B:156:0x066c, B:158:0x0672, B:160:0x067b, B:162:0x0685, B:164:0x0695, B:168:0x06c6, B:170:0x06d3, B:172:0x06e5, B:174:0x070b, B:176:0x070f, B:178:0x0715, B:180:0x071d, B:182:0x0723, B:184:0x0729, B:185:0x076e, B:187:0x0778, B:189:0x077e, B:190:0x07b6, B:194:0x07f7, B:196:0x07ff, B:198:0x0828, B:199:0x0854, B:200:0x0884, B:166:0x06a7, B:167:0x06b6, B:203:0x089d, B:205:0x08ac, B:207:0x08b4, B:209:0x08c4, B:212:0x08e4, B:214:0x08f1, B:216:0x08f9, B:218:0x090b, B:220:0x0931, B:222:0x0935, B:224:0x093b, B:226:0x0945, B:228:0x094b, B:230:0x0951, B:231:0x098b, B:233:0x0993, B:235:0x0999, B:236:0x09cb, B:240:0x0a09, B:242:0x0a11, B:244:0x0a3a, B:245:0x0a60, B:246:0x0a8b, B:210:0x08d3, B:84:0x0261, B:86:0x0267, B:88:0x026d, B:280:0x0bf9, B:282:0x0c10), top: B:294:0x0020 }] */
    /* JADX WARN: Code duplicated, block: B:148:0x05ab  */
    /* JADX WARN: Code duplicated, block: B:149:0x05af A[Catch: Exception -> 0x0c38, IOException -> 0x0c3d, TryCatch #2 {IOException -> 0x0c3d, Exception -> 0x0c38, blocks: (B:3:0x0020, B:5:0x003c, B:7:0x003f, B:10:0x0057, B:13:0x006c, B:15:0x0074, B:17:0x007c, B:18:0x0081, B:19:0x0098, B:22:0x00b6, B:24:0x00be, B:26:0x00c6, B:28:0x00ce, B:31:0x00d9, B:37:0x00f5, B:39:0x0100, B:41:0x0108, B:43:0x0110, B:45:0x0118, B:47:0x0120, B:49:0x0128, B:51:0x0130, B:53:0x0138, B:55:0x0140, B:57:0x0148, B:58:0x018d, B:60:0x01b0, B:62:0x01b5, B:64:0x01cd, B:66:0x01d2, B:68:0x01d6, B:72:0x01ee, B:74:0x01fb, B:79:0x0216, B:81:0x0244, B:83:0x024a, B:91:0x027c, B:92:0x0299, B:94:0x029f, B:96:0x02d5, B:99:0x02fb, B:101:0x0301, B:103:0x0312, B:105:0x0348, B:107:0x0350, B:109:0x0379, B:114:0x03af, B:116:0x03b8, B:118:0x03c2, B:120:0x03e0, B:122:0x03e4, B:124:0x03ea, B:126:0x03f2, B:128:0x03f8, B:130:0x03fe, B:249:0x0aa6, B:250:0x0ab3, B:252:0x0ab9, B:256:0x0acd, B:259:0x0ad5, B:261:0x0b1b, B:264:0x0b35, B:267:0x0b51, B:269:0x0b57, B:272:0x0b5f, B:273:0x0b6d, B:275:0x0b72, B:131:0x0455, B:133:0x046b, B:135:0x0471, B:136:0x04b1, B:140:0x0504, B:142:0x050e, B:144:0x0537, B:145:0x056a, B:147:0x0576, B:149:0x05af, B:150:0x05e5, B:110:0x0388, B:111:0x0392, B:154:0x064f, B:156:0x066c, B:158:0x0672, B:160:0x067b, B:162:0x0685, B:164:0x0695, B:168:0x06c6, B:170:0x06d3, B:172:0x06e5, B:174:0x070b, B:176:0x070f, B:178:0x0715, B:180:0x071d, B:182:0x0723, B:184:0x0729, B:185:0x076e, B:187:0x0778, B:189:0x077e, B:190:0x07b6, B:194:0x07f7, B:196:0x07ff, B:198:0x0828, B:199:0x0854, B:200:0x0884, B:166:0x06a7, B:167:0x06b6, B:203:0x089d, B:205:0x08ac, B:207:0x08b4, B:209:0x08c4, B:212:0x08e4, B:214:0x08f1, B:216:0x08f9, B:218:0x090b, B:220:0x0931, B:222:0x0935, B:224:0x093b, B:226:0x0945, B:228:0x094b, B:230:0x0951, B:231:0x098b, B:233:0x0993, B:235:0x0999, B:236:0x09cb, B:240:0x0a09, B:242:0x0a11, B:244:0x0a3a, B:245:0x0a60, B:246:0x0a8b, B:210:0x08d3, B:84:0x0261, B:86:0x0267, B:88:0x026d, B:280:0x0bf9, B:282:0x0c10), top: B:294:0x0020 }] */
    /* JADX WARN: Code duplicated, block: B:150:0x05e5 A[Catch: Exception -> 0x0c38, IOException -> 0x0c3d, TryCatch #2 {IOException -> 0x0c3d, Exception -> 0x0c38, blocks: (B:3:0x0020, B:5:0x003c, B:7:0x003f, B:10:0x0057, B:13:0x006c, B:15:0x0074, B:17:0x007c, B:18:0x0081, B:19:0x0098, B:22:0x00b6, B:24:0x00be, B:26:0x00c6, B:28:0x00ce, B:31:0x00d9, B:37:0x00f5, B:39:0x0100, B:41:0x0108, B:43:0x0110, B:45:0x0118, B:47:0x0120, B:49:0x0128, B:51:0x0130, B:53:0x0138, B:55:0x0140, B:57:0x0148, B:58:0x018d, B:60:0x01b0, B:62:0x01b5, B:64:0x01cd, B:66:0x01d2, B:68:0x01d6, B:72:0x01ee, B:74:0x01fb, B:79:0x0216, B:81:0x0244, B:83:0x024a, B:91:0x027c, B:92:0x0299, B:94:0x029f, B:96:0x02d5, B:99:0x02fb, B:101:0x0301, B:103:0x0312, B:105:0x0348, B:107:0x0350, B:109:0x0379, B:114:0x03af, B:116:0x03b8, B:118:0x03c2, B:120:0x03e0, B:122:0x03e4, B:124:0x03ea, B:126:0x03f2, B:128:0x03f8, B:130:0x03fe, B:249:0x0aa6, B:250:0x0ab3, B:252:0x0ab9, B:256:0x0acd, B:259:0x0ad5, B:261:0x0b1b, B:264:0x0b35, B:267:0x0b51, B:269:0x0b57, B:272:0x0b5f, B:273:0x0b6d, B:275:0x0b72, B:131:0x0455, B:133:0x046b, B:135:0x0471, B:136:0x04b1, B:140:0x0504, B:142:0x050e, B:144:0x0537, B:145:0x056a, B:147:0x0576, B:149:0x05af, B:150:0x05e5, B:110:0x0388, B:111:0x0392, B:154:0x064f, B:156:0x066c, B:158:0x0672, B:160:0x067b, B:162:0x0685, B:164:0x0695, B:168:0x06c6, B:170:0x06d3, B:172:0x06e5, B:174:0x070b, B:176:0x070f, B:178:0x0715, B:180:0x071d, B:182:0x0723, B:184:0x0729, B:185:0x076e, B:187:0x0778, B:189:0x077e, B:190:0x07b6, B:194:0x07f7, B:196:0x07ff, B:198:0x0828, B:199:0x0854, B:200:0x0884, B:166:0x06a7, B:167:0x06b6, B:203:0x089d, B:205:0x08ac, B:207:0x08b4, B:209:0x08c4, B:212:0x08e4, B:214:0x08f1, B:216:0x08f9, B:218:0x090b, B:220:0x0931, B:222:0x0935, B:224:0x093b, B:226:0x0945, B:228:0x094b, B:230:0x0951, B:231:0x098b, B:233:0x0993, B:235:0x0999, B:236:0x09cb, B:240:0x0a09, B:242:0x0a11, B:244:0x0a3a, B:245:0x0a60, B:246:0x0a8b, B:210:0x08d3, B:84:0x0261, B:86:0x0267, B:88:0x026d, B:280:0x0bf9, B:282:0x0c10), top: B:294:0x0020 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:142:0x050e, please report this as an issue */
    public List<Bible> loading7maseen(int i, int i2) throws Throwable {
        String str;
        String str2;
        String str3;
        String str4;
        int i3;
        String[] strArr;
        boolean zContains;
        String str5;
        String[] strArr2;
        int iIntValue;
        int iIntValue2;
        String str6;
        int i4;
        String str7;
        String str8;
        String str9;
        String str10;
        String str11;
        String str12;
        String[] strArr3;
        String str13;
        String str14;
        int i5;
        String str15;
        String str16;
        int i6;
        String str17;
        String str18;
        String str19;
        int i7;
        String str20;
        String str21;
        String str22;
        Iterator<String> it2;
        String str23;
        int i8;
        String str24;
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
        Katamaras katamaras = this;
        String str35 = "frommmm:-";
        String str36 = "dis:";
        ArrayList arrayList = new ArrayList();
        String str37 = "orso2";
        Log.d("orso2", "7maseenday=" + i);
        try {
            String str38 = "";
            String str39 = str38;
            String str40 = str39;
            String str41 = str40;
            String str42 = str41;
            int i9 = 0;
            int iIntValue3 = 0;
            for (String[] strArrSplit2 = new String(app.decodeFile2(katamaras, "orsozoxi", "katamars/7maseen.orso")).split("\n"); i9 < strArrSplit2.length; strArrSplit2 = strArr2) {
                if (strArrSplit2[i9].equals("")) {
                    str2 = str35;
                    strArr = strArrSplit2;
                    i3 = i9;
                    str3 = str38;
                    str = str39;
                    str4 = str42;
                } else {
                    str = str39;
                    str2 = str35;
                    str3 = str38;
                    if (strArrSplit2[i9].charAt(0) != '+' && !strArrSplit2[i9].contains(Marker.ANY_NON_NULL_MARKER)) {
                        if (strArrSplit2[i9].contains(" ")) {
                            strArrSplit2[i9].replace(" ", "");
                        }
                        iIntValue3 = Integer.valueOf(strArrSplit2[i9]).intValue();
                        str36 = str36;
                        strArr2 = strArrSplit2;
                        str37 = str37;
                        str39 = str;
                        str5 = str2;
                        str38 = str3;
                    } else {
                        char cCharAt = strArrSplit2[i9].charAt(0);
                        String str43 = " ";
                        String str44 = "type:";
                        str4 = str42;
                        String str45 = "+++";
                        i3 = i9;
                        String str46 = "\\+";
                        strArr = strArrSplit2;
                        if (cCharAt == '+' || strArr[i3].equals(Marker.ANY_NON_NULL_MARKER) || strArr[i3].equals("+++") || strArr[i3].contains("+++") || strArr[i3].length() < 2) {
                            if (i3 > 0) {
                                int i10 = i3 - 1;
                                zContains = strArr[i10].contains("==");
                                if (zContains) {
                                    arrayList.add(new Bible("", strArr[i10].replace("==", "")));
                                }
                            } else {
                                zContains = false;
                            }
                            if (i == iIntValue3 && !zContains) {
                                int iIntValue4 = Integer.valueOf(str3).intValue() - 1;
                                int iIntValue5 = Integer.valueOf(str).intValue() - 1;
                                String str47 = iIntValue4 + Marker.ANY_NON_NULL_MARKER + iIntValue5;
                                if (!str40.equals("") && !str41.equals("")) {
                                    iIntValue = Integer.valueOf(str40).intValue() - 1;
                                    iIntValue2 = Integer.valueOf(str41).intValue() - 1;
                                } else {
                                    iIntValue = (str40.equals("") || !str41.equals("")) ? 0 : Integer.valueOf(str40).intValue() - 1;
                                    iIntValue2 = 0;
                                }
                                new ArrayList();
                                int i11 = iIntValue;
                                katamaras.loadinmapp(katamaras.choosebook(iIntValue4), iIntValue4, iIntValue5);
                                Iterator<Map.Entry<String, ArrayList<String>>> it3 = katamaras.levelsMap.entrySet().iterator();
                                String str48 = "";
                                int i12 = 1;
                                int i13 = 0;
                                while (it3.hasNext()) {
                                    Map.Entry<String, ArrayList<String>> next = it3.next();
                                    int i14 = iIntValue4;
                                    String key = next.getKey();
                                    Iterator<Map.Entry<String, ArrayList<String>>> it4 = it3;
                                    int i15 = i12;
                                    System.out.println(str36 + str47 + str36 + key);
                                    if (key.equals(AppEventsConstants.EVENT_PARAM_VALUE_NO)) {
                                        ArrayList<String> value = next.getValue();
                                        int iIntValue6 = Integer.valueOf(str).intValue();
                                        int i16 = i3 + 1;
                                        if (!str40.equals("") && !str41.equals("")) {
                                            i5 = iIntValue2;
                                            String[] strArr4 = strArr;
                                            String str49 = str40;
                                            int i17 = i3;
                                            if (i17 < strArr4.length - 1) {
                                                i3 = i17;
                                                System.out.println("data" + strArr4.length + "data2:" + i16 + "xml:" + strArr4[i16]);
                                                String[] strArrSplit3 = strArr4[i16].split(str46);
                                                int i18 = i3 + (-3);
                                                if (i18 >= 0) {
                                                    if (!strArr4[i18].contains(str45)) {
                                                        PrintStream printStream = System.out;
                                                        StringBuilder sb = new StringBuilder();
                                                        sb.append("data");
                                                        i8 = i18;
                                                        sb.append(strArr4[i8]);
                                                        printStream.println(sb.toString());
                                                        String[] strArrSplit4 = strArr4[i8].split(str46);
                                                        str25 = str4;
                                                        if (!strArrSplit4[0].equals(str25)) {
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str25)));
                                                            str24 = str3;
                                                        } else {
                                                            str24 = str3;
                                                            strArrSplit4[1].equals(str24);
                                                        }
                                                    } else {
                                                        i8 = i18;
                                                        str24 = str3;
                                                        str25 = str4;
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str25)));
                                                    }
                                                    if (strArrSplit3[0].equals(str25) || !strArrSplit3[1].equals(str24)) {
                                                        str13 = str44;
                                                        str10 = str24;
                                                        str26 = str45;
                                                        str11 = str43;
                                                        str27 = str25;
                                                        str28 = str49;
                                                        str29 = str46;
                                                        if (i8 >= 0) {
                                                            str9 = str26;
                                                            if (!strArr4[i8].contains(str9)) {
                                                                System.out.println("data" + strArr4[i8]);
                                                                str14 = str29;
                                                                strArrSplit = strArr4[i8].split(str14);
                                                                str30 = str27;
                                                                if (!strArrSplit[0].equals(str30)) {
                                                                    StringBuilder sb2 = new StringBuilder();
                                                                    String[] strArr5 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb2.append(strArr5[i14]);
                                                                    sb2.append(str11);
                                                                    sb2.append(iIntValue6);
                                                                    sb2.append(" : ");
                                                                    sb2.append(str41);
                                                                    sb2.append(" - ");
                                                                    sb2.append(str28);
                                                                    arrayList.add(new Bible("", sb2.toString()));
                                                                } else if (strArrSplit[1].equals(str10)) {
                                                                    str10 = str10;
                                                                } else {
                                                                    StringBuilder sb3 = new StringBuilder();
                                                                    str10 = str10;
                                                                    String[] strArr6 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb3.append(strArr6[i14]);
                                                                    sb3.append(str11);
                                                                    sb3.append(iIntValue6);
                                                                    sb3.append(" : ");
                                                                    sb3.append(str41);
                                                                    sb3.append(" - ");
                                                                    sb3.append(str28);
                                                                    arrayList.add(new Bible("", sb3.toString()));
                                                                }
                                                            } else {
                                                                str30 = str27;
                                                                str14 = str29;
                                                                StringBuilder sb4 = new StringBuilder();
                                                                String[] strArr7 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb4.append(strArr7[i14]);
                                                                sb4.append(str11);
                                                                sb4.append(iIntValue6);
                                                                sb4.append(" : ");
                                                                sb4.append(str41);
                                                                sb4.append(" - ");
                                                                sb4.append(str28);
                                                                arrayList.add(new Bible("", sb4.toString()));
                                                            }
                                                        } else {
                                                            str30 = str27;
                                                            str9 = str26;
                                                            str14 = str29;
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str30)));
                                                            StringBuilder sb5 = new StringBuilder();
                                                            String[] strArr8 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb5.append(strArr8[i14]);
                                                            sb5.append(str11);
                                                            sb5.append(iIntValue6);
                                                            sb5.append(" : ");
                                                            sb5.append(str41);
                                                            sb5.append(" - ");
                                                            sb5.append(str28);
                                                            arrayList.add(new Bible("", sb5.toString()));
                                                        }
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
                                                            str13 = str44;
                                                            StringBuilder sb6 = new StringBuilder();
                                                            str10 = str24;
                                                            String[] strArr9 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb6.append(strArr9[i14]);
                                                            str11 = str43;
                                                            sb6.append(str11);
                                                            sb6.append(iIntValue6);
                                                            sb6.append(" : ");
                                                            sb6.append(str41);
                                                            sb6.append(" - ");
                                                            str33 = str25;
                                                            str28 = str49;
                                                            sb6.append(str28);
                                                            str34 = str46;
                                                            sb6.append(" , ");
                                                            sb6.append(str51);
                                                            sb6.append(" : ");
                                                            sb6.append(str32);
                                                            sb6.append(" - ");
                                                            sb6.append(str31);
                                                            arrayList.add(new Bible("", sb6.toString()));
                                                        } else {
                                                            str13 = str44;
                                                            str10 = str24;
                                                            str11 = str43;
                                                            str33 = str25;
                                                            str28 = str49;
                                                            str34 = str46;
                                                            if (!str31.equals("") && str32.equals("")) {
                                                                StringBuilder sb7 = new StringBuilder();
                                                                String[] strArr10 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb7.append(strArr10[i14]);
                                                                sb7.append(str11);
                                                                sb7.append(iIntValue6);
                                                                sb7.append(" : ");
                                                                sb7.append(str41);
                                                                sb7.append(" - ");
                                                                sb7.append(str28);
                                                                sb7.append(" , ");
                                                                sb7.append(str51);
                                                                sb7.append(" : ");
                                                                sb7.append(str31);
                                                                arrayList.add(new Bible("", sb7.toString()));
                                                            } else {
                                                                StringBuilder sb8 = new StringBuilder();
                                                                String[] strArr11 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb8.append(strArr11[i14]);
                                                                sb8.append(str11);
                                                                sb8.append(iIntValue6);
                                                                sb8.append(" : ");
                                                                sb8.append(str41);
                                                                sb8.append(" - ");
                                                                sb8.append(str28);
                                                                sb8.append(" , ");
                                                                sb8.append(str51);
                                                                arrayList.add(new Bible("", sb8.toString()));
                                                            }
                                                        }
                                                        str30 = str33;
                                                        str9 = str45;
                                                        str14 = str34;
                                                    }
                                                    str15 = str28;
                                                    str12 = str30;
                                                    strArr3 = strArr4;
                                                    i6 = 0;
                                                } else {
                                                    i8 = i18;
                                                    str24 = str3;
                                                    str25 = str4;
                                                }
                                                if (strArrSplit3[0].equals(str25)) {
                                                    str13 = str44;
                                                    str10 = str24;
                                                    str26 = str45;
                                                    str11 = str43;
                                                    str27 = str25;
                                                    str28 = str49;
                                                    str29 = str46;
                                                    if (i8 >= 0) {
                                                        str9 = str26;
                                                        if (!strArr4[i8].contains(str9)) {
                                                            System.out.println("data" + strArr4[i8]);
                                                            str14 = str29;
                                                            strArrSplit = strArr4[i8].split(str14);
                                                            str30 = str27;
                                                            if (!strArrSplit[0].equals(str30)) {
                                                                StringBuilder sb9 = new StringBuilder();
                                                                String[] strArr12 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb9.append(strArr12[i14]);
                                                                sb9.append(str11);
                                                                sb9.append(iIntValue6);
                                                                sb9.append(" : ");
                                                                sb9.append(str41);
                                                                sb9.append(" - ");
                                                                sb9.append(str28);
                                                                arrayList.add(new Bible("", sb9.toString()));
                                                            } else if (strArrSplit[1].equals(str10)) {
                                                                StringBuilder sb10 = new StringBuilder();
                                                                str10 = str10;
                                                                String[] strArr13 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb10.append(strArr13[i14]);
                                                                sb10.append(str11);
                                                                sb10.append(iIntValue6);
                                                                sb10.append(" : ");
                                                                sb10.append(str41);
                                                                sb10.append(" - ");
                                                                sb10.append(str28);
                                                                arrayList.add(new Bible("", sb10.toString()));
                                                            } else {
                                                                str10 = str10;
                                                            }
                                                        } else {
                                                            str30 = str27;
                                                            str14 = str29;
                                                            StringBuilder sb11 = new StringBuilder();
                                                            String[] strArr14 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb11.append(strArr14[i14]);
                                                            sb11.append(str11);
                                                            sb11.append(iIntValue6);
                                                            sb11.append(" : ");
                                                            sb11.append(str41);
                                                            sb11.append(" - ");
                                                            sb11.append(str28);
                                                            arrayList.add(new Bible("", sb11.toString()));
                                                        }
                                                    } else {
                                                        str30 = str27;
                                                        str9 = str26;
                                                        str14 = str29;
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str30)));
                                                        StringBuilder sb12 = new StringBuilder();
                                                        String[] strArr15 = katamaras.books;
                                                        Integer.valueOf(i14).getClass();
                                                        sb12.append(strArr15[i14]);
                                                        sb12.append(str11);
                                                        sb12.append(iIntValue6);
                                                        sb12.append(" : ");
                                                        sb12.append(str41);
                                                        sb12.append(" - ");
                                                        sb12.append(str28);
                                                        arrayList.add(new Bible("", sb12.toString()));
                                                    }
                                                } else {
                                                    str13 = str44;
                                                    str10 = str24;
                                                    str26 = str45;
                                                    str11 = str43;
                                                    str27 = str25;
                                                    str28 = str49;
                                                    str29 = str46;
                                                    if (i8 >= 0) {
                                                        str9 = str26;
                                                        if (!strArr4[i8].contains(str9)) {
                                                            System.out.println("data" + strArr4[i8]);
                                                            str14 = str29;
                                                            strArrSplit = strArr4[i8].split(str14);
                                                            str30 = str27;
                                                            if (!strArrSplit[0].equals(str30)) {
                                                                StringBuilder sb13 = new StringBuilder();
                                                                String[] strArr16 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb13.append(strArr16[i14]);
                                                                sb13.append(str11);
                                                                sb13.append(iIntValue6);
                                                                sb13.append(" : ");
                                                                sb13.append(str41);
                                                                sb13.append(" - ");
                                                                sb13.append(str28);
                                                                arrayList.add(new Bible("", sb13.toString()));
                                                            } else if (strArrSplit[1].equals(str10)) {
                                                                StringBuilder sb14 = new StringBuilder();
                                                                str10 = str10;
                                                                String[] strArr17 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb14.append(strArr17[i14]);
                                                                sb14.append(str11);
                                                                sb14.append(iIntValue6);
                                                                sb14.append(" : ");
                                                                sb14.append(str41);
                                                                sb14.append(" - ");
                                                                sb14.append(str28);
                                                                arrayList.add(new Bible("", sb14.toString()));
                                                            } else {
                                                                str10 = str10;
                                                            }
                                                        } else {
                                                            str30 = str27;
                                                            str14 = str29;
                                                            StringBuilder sb15 = new StringBuilder();
                                                            String[] strArr18 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb15.append(strArr18[i14]);
                                                            sb15.append(str11);
                                                            sb15.append(iIntValue6);
                                                            sb15.append(" : ");
                                                            sb15.append(str41);
                                                            sb15.append(" - ");
                                                            sb15.append(str28);
                                                            arrayList.add(new Bible("", sb15.toString()));
                                                        }
                                                    } else {
                                                        str30 = str27;
                                                        str9 = str26;
                                                        str14 = str29;
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str30)));
                                                        StringBuilder sb16 = new StringBuilder();
                                                        String[] strArr19 = katamaras.books;
                                                        Integer.valueOf(i14).getClass();
                                                        sb16.append(strArr19[i14]);
                                                        sb16.append(str11);
                                                        sb16.append(iIntValue6);
                                                        sb16.append(" : ");
                                                        sb16.append(str41);
                                                        sb16.append(" - ");
                                                        sb16.append(str28);
                                                        arrayList.add(new Bible("", sb16.toString()));
                                                    }
                                                }
                                                str15 = str28;
                                                str12 = str30;
                                                strArr3 = strArr4;
                                                i6 = 0;
                                            } else {
                                                i3 = i17;
                                                str9 = str45;
                                                str10 = str3;
                                                str11 = str43;
                                                String str52 = str4;
                                                str14 = str46;
                                                str13 = str44;
                                                str12 = str52;
                                                str15 = str49;
                                                i6 = 0;
                                                strArr3 = strArr4;
                                            }
                                            str16 = str41;
                                        } else {
                                            str14 = str46;
                                            str9 = str45;
                                            str12 = str4;
                                            str13 = str44;
                                            i5 = iIntValue2;
                                            str10 = str3;
                                            String[] strArr20 = strArr;
                                            str15 = str40;
                                            str11 = str43;
                                            if (!str15.equals("") && str41.equals("")) {
                                                strArr20[i16].split(str14);
                                                int i19 = i3 - 3;
                                                if (i19 >= 0) {
                                                    i7 = i19;
                                                    if (strArr20[i7].contains(str9) || !strArr20[i7].split(str14)[0].equals(str12)) {
                                                        arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                    }
                                                } else {
                                                    i7 = i19;
                                                    arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                }
                                                int length = strArr20.length - 2;
                                                str16 = str41;
                                                int i20 = i3;
                                                if (i20 < length) {
                                                    String[] strArrSplit5 = strArr20[i16].split(str14);
                                                    i3 = i20;
                                                    if (strArrSplit5[0].equals(str12)) {
                                                        String str53 = strArrSplit5[1];
                                                        String str54 = strArrSplit5[2];
                                                        strArr3 = strArr20;
                                                        System.out.println(str13 + str12);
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
                                                            str13 = str13;
                                                            StringBuilder sb17 = new StringBuilder();
                                                            str22 = str12;
                                                            String[] strArr21 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb17.append(strArr21[i14]);
                                                            sb17.append(str11);
                                                            sb17.append(iIntValue6);
                                                            sb17.append(" : ");
                                                            sb17.append(str15);
                                                            sb17.append(" , ");
                                                            sb17.append(str54);
                                                            sb17.append(" : ");
                                                            sb17.append(str21);
                                                            sb17.append(" -");
                                                            sb17.append(str20);
                                                            arrayList.add(new Bible("", sb17.toString()));
                                                        } else {
                                                            str13 = str13;
                                                            str22 = str12;
                                                            if (!str20.equals("") && str21.equals("")) {
                                                                StringBuilder sb18 = new StringBuilder();
                                                                String[] strArr22 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb18.append(strArr22[i14]);
                                                                sb18.append(str11);
                                                                sb18.append(iIntValue6);
                                                                sb18.append(" : ");
                                                                sb18.append(str15);
                                                                sb18.append(" , ");
                                                                sb18.append(str54);
                                                                sb18.append(" : ");
                                                                sb18.append(str20);
                                                                arrayList.add(new Bible("", sb18.toString()));
                                                            } else {
                                                                StringBuilder sb19 = new StringBuilder();
                                                                String[] strArr23 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb19.append(strArr23[i14]);
                                                                sb19.append(str11);
                                                                sb19.append(iIntValue6);
                                                                sb19.append(" : ");
                                                                sb19.append(str15);
                                                                sb19.append(", ");
                                                                sb19.append(str54);
                                                                arrayList.add(new Bible("", sb19.toString()));
                                                            }
                                                        }
                                                        str14 = str14;
                                                        str12 = str22;
                                                    } else {
                                                        strArr3 = strArr20;
                                                        if (i7 >= 0) {
                                                            if (!strArr3[i7].contains(str9)) {
                                                                System.out.println("data" + strArr3[i7]);
                                                                str14 = str14;
                                                                str12 = str12;
                                                                if (!strArr3[i7].split(str14)[0].equals(str12)) {
                                                                    StringBuilder sb20 = new StringBuilder();
                                                                    String[] strArr24 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb20.append(strArr24[i14]);
                                                                    sb20.append(str11);
                                                                    sb20.append(iIntValue6);
                                                                    sb20.append(" : ");
                                                                    sb20.append(str15);
                                                                    arrayList.add(new Bible("", sb20.toString()));
                                                                }
                                                            } else {
                                                                str14 = str14;
                                                                str12 = str12;
                                                                StringBuilder sb21 = new StringBuilder();
                                                                String[] strArr25 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb21.append(strArr25[i14]);
                                                                sb21.append(str11);
                                                                sb21.append(iIntValue6);
                                                                sb21.append(" : ");
                                                                sb21.append(str15);
                                                                arrayList.add(new Bible("", sb21.toString()));
                                                            }
                                                        } else {
                                                            str14 = str14;
                                                            str12 = str12;
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                        }
                                                    }
                                                } else {
                                                    strArr3 = strArr20;
                                                    i3 = i20;
                                                }
                                            } else {
                                                str16 = str41;
                                                strArr20[i16].split(str14);
                                                int i21 = i3 - 3;
                                                if (i21 >= 0 && (strArr20[i21].contains(str9) || !strArr20[i21].split(str14)[0].equals(str12))) {
                                                    arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                }
                                                strArr3 = strArr20;
                                                int i22 = i3;
                                                if (i22 >= strArr20.length - 2 || strArr3[i22].contains(str9)) {
                                                    i3 = i22;
                                                } else {
                                                    String[] strArrSplit6 = strArr3[i16].split(str14);
                                                    i3 = i22;
                                                    if (strArrSplit6[0].equals(str12)) {
                                                        String str55 = strArrSplit6[1];
                                                        String str56 = strArrSplit6[2];
                                                        str15 = str15;
                                                        System.out.println(str13 + str12);
                                                        if (strArrSplit6.length != 4) {
                                                            str17 = "";
                                                        } else {
                                                            str17 = strArrSplit6[3];
                                                        }
                                                        str13 = str13;
                                                        if (strArrSplit6.length != 5) {
                                                            str18 = "";
                                                        } else {
                                                            str17 = strArrSplit6[3];
                                                            str18 = strArrSplit6[4];
                                                        }
                                                        if (!str17.equals("") && !str18.equals("")) {
                                                            StringBuilder sb22 = new StringBuilder();
                                                            str19 = str12;
                                                            String[] strArr26 = katamaras.books;
                                                            Integer.valueOf(i14).getClass();
                                                            sb22.append(strArr26[i14]);
                                                            sb22.append(str11);
                                                            sb22.append(iIntValue6);
                                                            sb22.append(" , ");
                                                            sb22.append(str56);
                                                            sb22.append(" : ");
                                                            sb22.append(str18);
                                                            sb22.append(" - ");
                                                            sb22.append(str17);
                                                            arrayList.add(new Bible("", sb22.toString()));
                                                        } else {
                                                            str19 = str12;
                                                            if (!str17.equals("") && str18.equals("")) {
                                                                StringBuilder sb23 = new StringBuilder();
                                                                String[] strArr27 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb23.append(strArr27[i14]);
                                                                sb23.append(str11);
                                                                sb23.append(iIntValue6);
                                                                sb23.append(" , ");
                                                                sb23.append(str56);
                                                                sb23.append(" : ");
                                                                sb23.append(str17);
                                                                arrayList.add(new Bible("", sb23.toString()));
                                                            } else {
                                                                StringBuilder sb24 = new StringBuilder();
                                                                String[] strArr28 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb24.append(strArr28[i14]);
                                                                sb24.append(str11);
                                                                sb24.append(iIntValue6);
                                                                sb24.append(" , ");
                                                                sb24.append(str56);
                                                                arrayList.add(new Bible("", sb24.toString()));
                                                            }
                                                        }
                                                        str14 = str14;
                                                        str12 = str19;
                                                        i6 = 0;
                                                    } else {
                                                        str15 = str15;
                                                        if (i21 >= 0) {
                                                            if (!strArr3[i21].contains(str9)) {
                                                                System.out.println("data" + strArr3[i21]);
                                                                str14 = str14;
                                                                String[] strArrSplit7 = strArr3[i21].split(str14);
                                                                i6 = 0;
                                                                str12 = str12;
                                                                if (!strArrSplit7[0].equals(str12)) {
                                                                    StringBuilder sb25 = new StringBuilder();
                                                                    String[] strArr29 = katamaras.books;
                                                                    Integer.valueOf(i14).getClass();
                                                                    sb25.append(strArr29[i14]);
                                                                    sb25.append(str11);
                                                                    sb25.append(iIntValue6);
                                                                    arrayList.add(new Bible("", sb25.toString()));
                                                                }
                                                            } else {
                                                                str14 = str14;
                                                                str12 = str12;
                                                                i6 = 0;
                                                                StringBuilder sb26 = new StringBuilder();
                                                                String[] strArr30 = katamaras.books;
                                                                Integer.valueOf(i14).getClass();
                                                                sb26.append(strArr30[i14]);
                                                                sb26.append(str11);
                                                                sb26.append(iIntValue6);
                                                                arrayList.add(new Bible("", sb26.toString()));
                                                            }
                                                        } else {
                                                            str14 = str14;
                                                            str12 = str12;
                                                            i6 = 0;
                                                            arrayList.add(new Bible("", katamaras.typeofslah(str12)));
                                                        }
                                                    }
                                                }
                                            }
                                            i6 = 0;
                                        }
                                        Iterator<String> it5 = value.iterator();
                                        int i23 = i6;
                                        int i24 = i11;
                                        int i25 = i13;
                                        String str57 = str48;
                                        int i26 = i15;
                                        while (it5.hasNext()) {
                                            String next2 = it5.next();
                                            String str58 = str15;
                                            if (str58.equals("")) {
                                                it2 = it5;
                                                str23 = str16;
                                            } else {
                                                it2 = it5;
                                                str23 = str16;
                                                if (!str23.equals("")) {
                                                    if (i23 >= i24) {
                                                        PrintStream printStream2 = System.out;
                                                        StringBuilder sb27 = new StringBuilder();
                                                        str2 = str2;
                                                        sb27.append(str2);
                                                        sb27.append(i24);
                                                        printStream2.println(sb27.toString());
                                                        System.out.println(str2 + i24);
                                                        String str59 = str57 + next2 + "<br>";
                                                        i5 = i5;
                                                        if (i24 <= i5) {
                                                            i24++;
                                                            arrayList.add(new Bible(String.valueOf(i24), next2));
                                                        }
                                                        str57 = str59;
                                                    } else {
                                                        str2 = str2;
                                                        i5 = i5;
                                                    }
                                                    i23++;
                                                }
                                                str16 = str23;
                                                i5 = i5;
                                                str2 = str2;
                                                str15 = str58;
                                                i26 = i26;
                                                it5 = it2;
                                                str14 = str14;
                                            }
                                            if (str58.equals("") || !str23.equals("")) {
                                                str57 = str57 + next2 + "<br>";
                                                arrayList.add(new Bible(String.valueOf(i26), next2));
                                                i26++;
                                            } else {
                                                if (i24 == i25) {
                                                    arrayList.add(new Bible(String.valueOf(i24 + 1), next2));
                                                }
                                                i25++;
                                            }
                                            i23 = i23;
                                            str16 = str23;
                                            i5 = i5;
                                            str2 = str2;
                                            str15 = str58;
                                            i26 = i26;
                                            it5 = it2;
                                            str14 = str14;
                                        }
                                        str6 = str14;
                                        str8 = str16;
                                        str7 = str15;
                                        i4 = i5;
                                        i13 = i25;
                                        str48 = str57;
                                        i15 = i26;
                                        i11 = i24;
                                    } else {
                                        str6 = str46;
                                        i4 = iIntValue2;
                                        str7 = str40;
                                        str8 = str41;
                                        str9 = str45;
                                        str10 = str3;
                                        str11 = str43;
                                        str12 = str4;
                                        strArr3 = strArr;
                                        str13 = str44;
                                    }
                                    katamaras = this;
                                    str41 = str8;
                                    str2 = str2;
                                    str43 = str11;
                                    str44 = str13;
                                    it3 = it4;
                                    i12 = i15;
                                    str47 = str47;
                                    iIntValue3 = iIntValue3;
                                    strArr = strArr3;
                                    str46 = str6;
                                    str3 = str10;
                                    str40 = str7;
                                    str4 = str12;
                                    iIntValue2 = i4;
                                    str45 = str9;
                                    iIntValue4 = i14;
                                    str36 = str36;
                                }
                            }
                            str36 = str36;
                            int i27 = iIntValue3;
                            String str60 = str40;
                            String str61 = str41;
                            String str62 = str45;
                            str5 = str2;
                            String str63 = str3;
                            str42 = str4;
                            strArr2 = strArr;
                            if (strArr2[i3].equals(str62) || strArr2[i3].contains(str62)) {
                                str38 = "";
                                str39 = str38;
                                str40 = str39;
                                str41 = str40;
                                iIntValue3 = 0;
                            } else {
                                str41 = str61;
                                str40 = str60;
                                str39 = str;
                                iIntValue3 = i27;
                                str38 = str63;
                            }
                            i9 = i3;
                        } else {
                            if (!strArr[i3].contains("==")) {
                                String[] strArrSplit8 = strArr[i3].split("\\+");
                                str42 = strArrSplit8[0];
                                if (i == iIntValue3 && (str42.equals("Mm") || str42.equals("MM") || str42.equals("mm") || str42.equals(DateFormat.MINUTE) || str42.equals(DateFormat.NUM_MONTH) || str42.contains("Mb") || str42.contains("mb") || str42.contains("Ma") || str42.contains("ma"))) {
                                    Log.d(str37, "inside" + str42);
                                    Log.d(str37, "soomday" + i + " day=" + iIntValue3);
                                    katamaras.loadmazmor(strArr[i3], 1, arrayList);
                                    i9 = i3 + 1;
                                    str36 = str36;
                                    str37 = str37;
                                    str39 = str;
                                    str5 = str2;
                                    str38 = str3;
                                } else {
                                    str42 = strArrSplit8[0];
                                    System.out.println("day:" + strArr[i3]);
                                    str38 = strArrSplit8[1];
                                    if (strArrSplit8.length <= 2) {
                                        str39 = "";
                                    } else {
                                        str39 = strArrSplit8[2];
                                    }
                                    System.out.println("type:" + str42);
                                    if (strArrSplit8.length != 4) {
                                        str40 = "";
                                    } else {
                                        str40 = strArrSplit8[3];
                                    }
                                    if (strArrSplit8.length != 5) {
                                        str41 = "";
                                    } else {
                                        str40 = strArrSplit8[3];
                                        str41 = strArrSplit8[4];
                                    }
                                    str5 = str2;
                                }
                                strArr2 = strArr;
                            }
                            i9 = i3;
                            strArr2 = strArr;
                        }
                    }
                    i9++;
                    katamaras = this;
                    str35 = str5;
                    str37 = str37;
                    str36 = str36;
                }
                str36 = str36;
                str37 = str37;
                str39 = str;
                str5 = str2;
                str38 = str3;
                str42 = str4;
                i9 = i3;
                strArr2 = strArr;
                i9++;
                katamaras = this;
                str35 = str5;
                str37 = str37;
                str36 = str36;
            }
        } catch (IOException e) {
            e.printStackTrace();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return arrayList;
    }

    private void loadmazmor(String str, int i, List<Bible> list) {
        String str2;
        String str3 = str.split("\\+")[0];
        try {
            if (i == 0) {
                str2 = new String(app.decodeFile2(this, "orsozoxi", "katamars/mzamerSoom.orso"));
            } else {
                str2 = new String(app.decodeFile2(this, "orsozoxi", "katamars/mzamer7maseen.orso"));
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
                        list.add(new Bible("", strArrSplit[i2]));
                    }
                } else {
                    list.add(new Bible("", typeofslah(str3)));
                    list.add(new Bible("", strArrSplit[i2].replace("@", "")));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        } catch (Exception e2) {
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

    public String getmonthArabic(int i) {
        if (i == 1) {
            return getString(R.string.m_1);
        }
        if (i == 2) {
            return getString(R.string.m_2);
        }
        if (i == 3) {
            return getString(R.string.m_3);
        }
        if (i == 4) {
            return getString(R.string.m_4);
        }
        if (i == 5) {
            return getString(R.string.m_5);
        }
        if (i == 6) {
            return getString(R.string.m_6);
        }
        if (i == 7) {
            return getString(R.string.m_7);
        }
        if (i == 8) {
            return getString(R.string.m_8);
        }
        if (i == 9) {
            return getString(R.string.m_9);
        }
        if (i == 10) {
            return getString(R.string.m_10);
        }
        if (i == 11) {
            return getString(R.string.m_11);
        }
        if (i == 12) {
            return getString(R.string.m_12);
        }
        return "";
    }

    public String getmonthCoptic(int i) {
        if (i == 1) {
            return getString(R.string.c_1);
        }
        if (i == 2) {
            return getString(R.string.c_2);
        }
        if (i == 3) {
            return getString(R.string.c_3);
        }
        if (i == 4) {
            return getString(R.string.c_4);
        }
        if (i == 5) {
            return getString(R.string.c_5);
        }
        if (i == 6) {
            return getString(R.string.c_6);
        }
        if (i == 7) {
            return getString(R.string.c_7);
        }
        if (i == 8) {
            return getString(R.string.c_8);
        }
        if (i == 9) {
            return getString(R.string.c_9);
        }
        if (i == 10) {
            return getString(R.string.c_10);
        }
        if (i == 11) {
            return getString(R.string.c_11);
        }
        if (i == 12) {
            return getString(R.string.c_12);
        }
        if (i == 13) {
            return getString(R.string.c_13);
        }
        return "";
    }

    public String getmonth(int i) {
        if (i == 1) {
            return "jan";
        }
        if (i == 2) {
            return "feb";
        }
        if (i == 3) {
            return "Mar";
        }
        if (i == 4) {
            return "Apr";
        }
        if (i == 5) {
            return "May";
        }
        if (i == 6) {
            return "Jun";
        }
        if (i == 7) {
            return "Jul";
        }
        if (i == 8) {
            return "Aug";
        }
        if (i == 9) {
            return "Sep";
        }
        if (i == 10) {
            return "Oct";
        }
        if (i == 11) {
            return "Nov";
        }
        if (i == 12) {
            return "Dec";
        }
        return "";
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

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        AppLeftSlider.setCurrentActivity(this);
        if (app.getCopticDate() != null) {
            CopticCalendar copticCalendar = new CopticCalendar();
            copticCalendar.set(11, copticCalendar.get(11));
            CopticCalendar copticCalendar2 = new CopticCalendar();
            copticCalendar2.set(5, app.getCopticDate().getDay());
            copticCalendar2.set(2, app.getCopticDate().getMonth() - 1);
            copticCalendar2.set(1, app.getCopticDate().getYear());
            Calendar calendar = Calendar.getInstance();
            calendar.set(11, calendar.get(11));
            if (calendar.get(11) < 23) {
                copticCalendar2.set(11, copticCalendar.get(11) + 1);
            } else {
                copticCalendar2.set(11, copticCalendar.get(11));
            }
            copticCalendar2.set(12, copticCalendar.get(12));
            copticCalendar2.set(13, copticCalendar.get(13));
            long timeInMillis = (copticCalendar2.getTimeInMillis() - copticCalendar.getTimeInMillis()) / 86400000;
            System.out.println("dayss" + timeInMillis);
            int iIntValue = Integer.valueOf(timeInMillis + "").intValue();
            Calendar calendar2 = Calendar.getInstance();
            System.out.println("dayss" + iIntValue);
            System.out.println("dayssthatDay" + copticCalendar2.getTime().toLocaleString());
            System.out.println("daysstoday" + copticCalendar.getTime().toLocaleString());
            try {
                calendar2.setTime(new SimpleDateFormat("MMM dd, yyyy hh:mm:ss a", Locale.getDefault()).parse(copticCalendar2.getTime().toLocaleString()));
            } catch (ParseException unused) {
                calendar2.set(6, calendar2.get(6) + iIntValue);
                calendar2.set(11, copticCalendar.get(11));
                calendar2.set(12, copticCalendar.get(12));
                calendar2.set(13, copticCalendar.get(13));
            }
            System.out.println("dayssnewCalendar" + calendar2.getTime().toLocaleString());
            app.setCopticDate(null);
            this.legendList.clear();
            calculateEvents(copticCalendar2.get(5), copticCalendar2.get(2), copticCalendar2.get(1), calendar2.get(5), calendar2.get(2), calendar2.get(1), dayOfWeek(calendar2.get(7)));
            this.listViewFootballLegend.setSelection(0);
        }
        super.onResume();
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

    private void loadYounanData(String str, String str2) {
        this.isSoomKeber = false;
        this.isReadSoomKeber = false;
        this.is7amaseen = false;
        findViewById(R.id.menu_options).setVisibility(8);
        findViewById(R.id.progress).setVisibility(0);
        String str3 = "katamars/younan/" + str + ".xls";
        Log.d("fileName", "fileName= " + str3);
        loadKatamarasFromExcel(str3);
    }

    public void loadKatamarasFromExcel(String str) {
        String str2;
        KatamarasNewItem katamarasNewItem;
        KatamarasNewItem katamarasNewItem2;
        KatamarasNewItem katamarasNewItem3;
        KatamarasNewItem katamarasNewItem4;
        KatamarasNewItem katamarasNewItem5;
        KatamarasNewItem katamarasNewItem6;
        KatamarasNewItem katamarasNewItem7;
        KatamarasNewItem katamarasNewItem8;
        KatamarasNewItem katamarasNewItem9;
        KatamarasNewItem katamarasNewItem10;
        KatamarasNewItem katamarasNewItem11;
        KatamarasNewItem katamarasNewItem12;
        KatamarasNewItem katamarasNewItem13;
        KatamarasNewItem katamarasNewItem14;
        String str3 = "";
        try {
            this.isReadSoomKeber = true;
            this.katamarasDay = new KatamarasDay();
            HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(getAssets().open(str))).getSheetAt(0);
            ArrayList<String> arrayList = new ArrayList<>();
            KatamarasNewItem katamarasNewItem15 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem16 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem17 = new KatamarasNewItem();
            ArrayList<KatamarasNewItem> arrayList2 = new ArrayList<>();
            KatamarasNewItem katamarasNewItem18 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem19 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem20 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem21 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem22 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem23 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem24 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem25 = new KatamarasNewItem();
            ArrayList<String> arrayList3 = arrayList;
            KatamarasNewItem katamarasNewItem26 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem27 = katamarasNewItem18;
            KatamarasNewItem katamarasNewItem28 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem29 = katamarasNewItem26;
            KatamarasNewItem katamarasNewItem30 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem31 = katamarasNewItem25;
            KatamarasNewItem katamarasNewItem32 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem33 = katamarasNewItem28;
            KatamarasNewItem katamarasNewItem34 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem35 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem36 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem37 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem38 = new KatamarasNewItem();
            KatamarasNewItem katamarasNewItem39 = new KatamarasNewItem();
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
            boolean z25 = false;
            boolean z26 = false;
            boolean z27 = false;
            boolean z28 = false;
            boolean z29 = false;
            boolean z30 = false;
            boolean z31 = false;
            boolean z32 = false;
            while (itRowIterator.hasNext()) {
                Iterator<Cell> itCellIterator = ((HSSFRow) itRowIterator.next()).cellIterator();
                KatamarasNewItem katamarasNewItem40 = katamarasNewItem39;
                ArrayList<String> arrayList4 = arrayList3;
                KatamarasNewItem katamarasNewItem41 = katamarasNewItem32;
                KatamarasNewItem katamarasNewItem42 = katamarasNewItem27;
                while (itCellIterator.hasNext()) {
                    HSSFCell hSSFCell = (HSSFCell) itCellIterator.next();
                    KatamarasNewItem katamarasNewItem43 = katamarasNewItem30;
                    KatamarasNewItem katamarasNewItem44 = katamarasNewItem24;
                    String strReplaceAll = app.decodeText(this, "orsozoxi".getBytes(), hSSFCell.toString()).replaceAll("\n", str3);
                    Log.d("newKat", strReplaceAll);
                    Log.d("newKat", "++++++++++");
                    KatamarasNewItem katamarasNewItem45 = katamarasNewItem23;
                    if (hSSFCell.getColumnIndex() == this.idAndFontColumn && hSSFCell.getRowIndex() == 0 && strReplaceAll.toString().length() > 1) {
                        this.katamarasDay.setNumber(strReplaceAll.toString());
                    } else if (hSSFCell.getColumnIndex() == this.idAndFontColumn && hSSFCell.getRowIndex() == 1) {
                        String string = strReplaceAll.toString();
                        if (string.equals(null) || string.equals(str3)) {
                            this.katamarasDay.setFontID(str3);
                        } else {
                            this.katamarasDay.setFontID(string);
                        }
                    } else {
                        if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مقدمة انجيل عشية")) {
                            arrayList4 = new ArrayList<>();
                            katamarasNewItem15.setMainTitle(strReplaceAll);
                            katamarasNewItem2 = katamarasNewItem42;
                            katamarasNewItem38 = katamarasNewItem38;
                            katamarasNewItem29 = katamarasNewItem29;
                            katamarasNewItem31 = katamarasNewItem31;
                            katamarasNewItem13 = katamarasNewItem36;
                            katamarasNewItem10 = katamarasNewItem35;
                            katamarasNewItem9 = katamarasNewItem34;
                            katamarasNewItem8 = katamarasNewItem41;
                            katamarasNewItem6 = katamarasNewItem43;
                            katamarasNewItem5 = katamarasNewItem44;
                            katamarasNewItem3 = katamarasNewItem45;
                            str2 = str3;
                            z = true;
                        } else if (z && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                            katamarasNewItem15.setIntro(strReplaceAll);
                            arrayList4 = new ArrayList<>();
                            this.katamarasDay.setAshyaBibleInto(katamarasNewItem15);
                            katamarasNewItem2 = katamarasNewItem42;
                            katamarasNewItem38 = katamarasNewItem38;
                            katamarasNewItem29 = katamarasNewItem29;
                            katamarasNewItem31 = katamarasNewItem31;
                            katamarasNewItem13 = katamarasNewItem36;
                            katamarasNewItem10 = katamarasNewItem35;
                            katamarasNewItem9 = katamarasNewItem34;
                            katamarasNewItem8 = katamarasNewItem41;
                            katamarasNewItem6 = katamarasNewItem43;
                            katamarasNewItem5 = katamarasNewItem44;
                            katamarasNewItem3 = katamarasNewItem45;
                            str2 = str3;
                            z = false;
                        } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مزمور عشية")) {
                            arrayList4 = new ArrayList<>();
                            katamarasNewItem16.setMainTitle(strReplaceAll);
                            katamarasNewItem2 = katamarasNewItem42;
                            katamarasNewItem38 = katamarasNewItem38;
                            katamarasNewItem29 = katamarasNewItem29;
                            katamarasNewItem31 = katamarasNewItem31;
                            katamarasNewItem13 = katamarasNewItem36;
                            katamarasNewItem10 = katamarasNewItem35;
                            katamarasNewItem9 = katamarasNewItem34;
                            katamarasNewItem8 = katamarasNewItem41;
                            katamarasNewItem6 = katamarasNewItem43;
                            katamarasNewItem5 = katamarasNewItem44;
                            katamarasNewItem3 = katamarasNewItem45;
                            str2 = str3;
                            z2 = true;
                        } else {
                            if (z2 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                katamarasNewItem16.setIntro(strReplaceAll);
                            } else if (z2 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                arrayList4.add(strReplaceAll);
                                katamarasNewItem16.setContentParts(arrayList4);
                                this.katamarasDay.setAshyaMzmor(katamarasNewItem16);
                                katamarasNewItem2 = katamarasNewItem42;
                                katamarasNewItem38 = katamarasNewItem38;
                                katamarasNewItem29 = katamarasNewItem29;
                                katamarasNewItem31 = katamarasNewItem31;
                                katamarasNewItem13 = katamarasNewItem36;
                                katamarasNewItem10 = katamarasNewItem35;
                                katamarasNewItem9 = katamarasNewItem34;
                                katamarasNewItem8 = katamarasNewItem41;
                                katamarasNewItem6 = katamarasNewItem43;
                                katamarasNewItem5 = katamarasNewItem44;
                                katamarasNewItem3 = katamarasNewItem45;
                                str2 = str3;
                                z2 = false;
                            } else {
                                str2 = str3;
                                if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل عشية") && !strReplaceAll.contains("ختام")) {
                                    arrayList4 = new ArrayList<>();
                                    katamarasNewItem17.setMainTitle(strReplaceAll);
                                    katamarasNewItem2 = katamarasNewItem42;
                                    katamarasNewItem38 = katamarasNewItem38;
                                    katamarasNewItem29 = katamarasNewItem29;
                                    katamarasNewItem31 = katamarasNewItem31;
                                    katamarasNewItem13 = katamarasNewItem36;
                                    katamarasNewItem10 = katamarasNewItem35;
                                    katamarasNewItem9 = katamarasNewItem34;
                                    katamarasNewItem8 = katamarasNewItem41;
                                    katamarasNewItem6 = katamarasNewItem43;
                                    katamarasNewItem5 = katamarasNewItem44;
                                    katamarasNewItem3 = katamarasNewItem45;
                                    z3 = true;
                                } else {
                                    if (z3 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                        katamarasNewItem17.setIntro(strReplaceAll);
                                    } else if (z3 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                        arrayList4.add(strReplaceAll);
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل عشية")) {
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z3 = false;
                                        z4 = true;
                                    } else if (z4 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                        katamarasNewItem17.setEnd(strReplaceAll);
                                        katamarasNewItem17.setContentParts(arrayList4);
                                        this.katamarasDay.setAshyaBible(katamarasNewItem17);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z4 = false;
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("النبوات") && !strReplaceAll.contains("ختام")) {
                                        arrayList4 = new ArrayList<>();
                                        KatamarasNewItem katamarasNewItem46 = new KatamarasNewItem();
                                        katamarasNewItem46.setMainTitle(strReplaceAll);
                                        katamarasNewItem2 = katamarasNewItem46;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z5 = true;
                                    } else if (z5 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                        katamarasNewItem42.setIntro(strReplaceAll);
                                    } else if (z5 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                        arrayList4.add(strReplaceAll);
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام النبوات")) {
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z5 = false;
                                        z6 = true;
                                    } else if (z6 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                        katamarasNewItem42.setEnd(strReplaceAll);
                                        katamarasNewItem42.setContentParts(arrayList4);
                                        arrayList2.add(katamarasNewItem42);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z6 = false;
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مقدمة انجيل باكر")) {
                                        arrayList4 = new ArrayList<>();
                                        katamarasNewItem19.setMainTitle(strReplaceAll);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z7 = true;
                                    } else if (z7 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                        katamarasNewItem19.setIntro(strReplaceAll);
                                        arrayList4 = new ArrayList<>();
                                        this.katamarasDay.setBakerBibleInto(katamarasNewItem19);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z7 = false;
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مزمور باكر")) {
                                        arrayList4 = new ArrayList<>();
                                        katamarasNewItem20.setMainTitle(strReplaceAll);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z8 = true;
                                    } else if (z8 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                        katamarasNewItem20.setIntro(strReplaceAll);
                                    } else if (z8 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                        arrayList4.add(strReplaceAll);
                                        katamarasNewItem20.setContentParts(arrayList4);
                                        this.katamarasDay.setBakerMzmor(katamarasNewItem20);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z8 = false;
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل باكر") && !strReplaceAll.contains("ختام")) {
                                        arrayList4 = new ArrayList<>();
                                        katamarasNewItem21.setMainTitle(strReplaceAll);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z9 = true;
                                    } else if (z9 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                        katamarasNewItem21.setIntro(strReplaceAll);
                                    } else if (z9 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                        arrayList4.add(strReplaceAll);
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل باكر")) {
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z9 = false;
                                        z10 = true;
                                    } else if (z10 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                        katamarasNewItem21.setEnd(strReplaceAll);
                                        katamarasNewItem21.setContentParts(arrayList4);
                                        this.katamarasDay.setBakerBible(katamarasNewItem21);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z10 = false;
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("البولس") && !strReplaceAll.contains("ختام")) {
                                        arrayList4 = new ArrayList<>();
                                        katamarasNewItem22.setMainTitle(strReplaceAll);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z11 = true;
                                    } else if (z11 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                        katamarasNewItem22.setIntro(strReplaceAll);
                                    } else if (z11 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                        arrayList4.add(strReplaceAll);
                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام البولس")) {
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z11 = false;
                                        z12 = true;
                                    } else if (z12 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                        katamarasNewItem22.setEnd(strReplaceAll);
                                        katamarasNewItem22.setContentParts(arrayList4);
                                        this.katamarasDay.setBoles(katamarasNewItem22);
                                        katamarasNewItem2 = katamarasNewItem42;
                                        katamarasNewItem38 = katamarasNewItem38;
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem45;
                                        z12 = false;
                                    } else {
                                        if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("الكاثوليكون") && !strReplaceAll.contains("ختام")) {
                                            arrayList4 = new ArrayList<>();
                                            katamarasNewItem = katamarasNewItem45;
                                            katamarasNewItem.setMainTitle(strReplaceAll);
                                            katamarasNewItem2 = katamarasNewItem42;
                                            z13 = true;
                                        } else {
                                            katamarasNewItem = katamarasNewItem45;
                                            if (z13) {
                                                katamarasNewItem2 = katamarasNewItem42;
                                                if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                    katamarasNewItem.setIntro(strReplaceAll);
                                                }
                                            } else {
                                                katamarasNewItem2 = katamarasNewItem42;
                                            }
                                            if (z13 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                arrayList4.add(strReplaceAll);
                                            } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام الكاثوليكون")) {
                                                z13 = false;
                                                z14 = true;
                                            } else if (z14 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                                katamarasNewItem.setEnd(strReplaceAll);
                                                katamarasNewItem.setContentParts(arrayList4);
                                                this.katamarasDay.setKathelekon(katamarasNewItem);
                                                z14 = false;
                                            } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("الابركسيس") && !strReplaceAll.contains("ختام")) {
                                                arrayList4 = new ArrayList<>();
                                                katamarasNewItem44.setMainTitle(strReplaceAll);
                                                katamarasNewItem5 = katamarasNewItem44;
                                                katamarasNewItem38 = katamarasNewItem38;
                                                katamarasNewItem29 = katamarasNewItem29;
                                                katamarasNewItem31 = katamarasNewItem31;
                                                katamarasNewItem13 = katamarasNewItem36;
                                                katamarasNewItem10 = katamarasNewItem35;
                                                katamarasNewItem9 = katamarasNewItem34;
                                                katamarasNewItem8 = katamarasNewItem41;
                                                katamarasNewItem6 = katamarasNewItem43;
                                                katamarasNewItem3 = katamarasNewItem;
                                                z15 = true;
                                            } else {
                                                if (z15) {
                                                    katamarasNewItem3 = katamarasNewItem;
                                                    if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                        katamarasNewItem44.setIntro(strReplaceAll);
                                                    }
                                                    katamarasNewItem5 = katamarasNewItem44;
                                                    katamarasNewItem13 = katamarasNewItem36;
                                                    katamarasNewItem10 = katamarasNewItem35;
                                                    katamarasNewItem9 = katamarasNewItem34;
                                                    katamarasNewItem8 = katamarasNewItem41;
                                                    katamarasNewItem6 = katamarasNewItem43;
                                                } else {
                                                    katamarasNewItem3 = katamarasNewItem;
                                                }
                                                if (z15 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                    arrayList4.add(strReplaceAll);
                                                    katamarasNewItem5 = katamarasNewItem44;
                                                    katamarasNewItem13 = katamarasNewItem36;
                                                    katamarasNewItem10 = katamarasNewItem35;
                                                    katamarasNewItem9 = katamarasNewItem34;
                                                    katamarasNewItem8 = katamarasNewItem41;
                                                    katamarasNewItem6 = katamarasNewItem43;
                                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام الابركسيس")) {
                                                    katamarasNewItem5 = katamarasNewItem44;
                                                    katamarasNewItem38 = katamarasNewItem38;
                                                    katamarasNewItem29 = katamarasNewItem29;
                                                    katamarasNewItem31 = katamarasNewItem31;
                                                    katamarasNewItem13 = katamarasNewItem36;
                                                    katamarasNewItem10 = katamarasNewItem35;
                                                    katamarasNewItem9 = katamarasNewItem34;
                                                    katamarasNewItem8 = katamarasNewItem41;
                                                    katamarasNewItem6 = katamarasNewItem43;
                                                    z15 = false;
                                                    z16 = true;
                                                } else if (z16 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                                    katamarasNewItem44.setEnd(strReplaceAll);
                                                    katamarasNewItem44.setContentParts(arrayList4);
                                                    this.katamarasDay.setEbraksis(katamarasNewItem44);
                                                    katamarasNewItem5 = katamarasNewItem44;
                                                    katamarasNewItem38 = katamarasNewItem38;
                                                    katamarasNewItem29 = katamarasNewItem29;
                                                    katamarasNewItem31 = katamarasNewItem31;
                                                    katamarasNewItem13 = katamarasNewItem36;
                                                    katamarasNewItem10 = katamarasNewItem35;
                                                    katamarasNewItem9 = katamarasNewItem34;
                                                    katamarasNewItem8 = katamarasNewItem41;
                                                    katamarasNewItem6 = katamarasNewItem43;
                                                    z16 = false;
                                                } else {
                                                    if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل القداس الثاني") && !strReplaceAll.contains("ختام")) {
                                                        arrayList4 = new ArrayList<>();
                                                        katamarasNewItem4 = katamarasNewItem43;
                                                        katamarasNewItem4.setMainTitle(strReplaceAll);
                                                        katamarasNewItem5 = katamarasNewItem44;
                                                        z17 = true;
                                                    } else {
                                                        katamarasNewItem4 = katamarasNewItem43;
                                                        if (z17) {
                                                            katamarasNewItem5 = katamarasNewItem44;
                                                            if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                katamarasNewItem4.setIntro(strReplaceAll);
                                                            }
                                                        } else {
                                                            katamarasNewItem5 = katamarasNewItem44;
                                                        }
                                                        if (z17 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                            arrayList4.add(strReplaceAll);
                                                        } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل القداس الثاني")) {
                                                            z17 = false;
                                                            z18 = true;
                                                        } else if (z18 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                                            katamarasNewItem4.setEnd(strReplaceAll);
                                                            katamarasNewItem4.setContentParts(arrayList4);
                                                            this.katamarasDay.setKodasBible2(katamarasNewItem4);
                                                            z18 = false;
                                                        } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل القداس الثالث") && !strReplaceAll.contains("ختام")) {
                                                            arrayList4 = new ArrayList<>();
                                                            KatamarasNewItem katamarasNewItem47 = katamarasNewItem41;
                                                            katamarasNewItem47.setMainTitle(strReplaceAll);
                                                            KatamarasNewItem katamarasNewItem48 = katamarasNewItem34;
                                                            katamarasNewItem8 = katamarasNewItem47;
                                                            katamarasNewItem38 = katamarasNewItem38;
                                                            katamarasNewItem29 = katamarasNewItem29;
                                                            katamarasNewItem31 = katamarasNewItem31;
                                                            katamarasNewItem13 = katamarasNewItem36;
                                                            katamarasNewItem10 = katamarasNewItem35;
                                                            katamarasNewItem9 = katamarasNewItem48;
                                                            katamarasNewItem6 = katamarasNewItem4;
                                                            z19 = true;
                                                        } else {
                                                            KatamarasNewItem katamarasNewItem49 = katamarasNewItem41;
                                                            if (z19) {
                                                                katamarasNewItem6 = katamarasNewItem4;
                                                                if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                    katamarasNewItem49.setIntro(strReplaceAll);
                                                                }
                                                                KatamarasNewItem katamarasNewItem50 = katamarasNewItem34;
                                                                katamarasNewItem8 = katamarasNewItem49;
                                                                katamarasNewItem13 = katamarasNewItem36;
                                                                katamarasNewItem10 = katamarasNewItem35;
                                                                katamarasNewItem9 = katamarasNewItem50;
                                                            } else {
                                                                katamarasNewItem6 = katamarasNewItem4;
                                                            }
                                                            if (z19 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                                arrayList4.add(strReplaceAll);
                                                                KatamarasNewItem katamarasNewItem51 = katamarasNewItem34;
                                                                katamarasNewItem8 = katamarasNewItem49;
                                                                katamarasNewItem13 = katamarasNewItem36;
                                                                katamarasNewItem10 = katamarasNewItem35;
                                                                katamarasNewItem9 = katamarasNewItem51;
                                                            } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل القداس الثالث")) {
                                                                KatamarasNewItem katamarasNewItem52 = katamarasNewItem34;
                                                                katamarasNewItem8 = katamarasNewItem49;
                                                                katamarasNewItem38 = katamarasNewItem38;
                                                                katamarasNewItem29 = katamarasNewItem29;
                                                                katamarasNewItem31 = katamarasNewItem31;
                                                                katamarasNewItem13 = katamarasNewItem36;
                                                                katamarasNewItem10 = katamarasNewItem35;
                                                                katamarasNewItem9 = katamarasNewItem52;
                                                                z19 = false;
                                                                z20 = true;
                                                            } else if (z20 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                                                katamarasNewItem49.setEnd(strReplaceAll);
                                                                katamarasNewItem49.setContentParts(arrayList4);
                                                                this.katamarasDay.setKodasBible3(katamarasNewItem49);
                                                                KatamarasNewItem katamarasNewItem53 = katamarasNewItem34;
                                                                katamarasNewItem8 = katamarasNewItem49;
                                                                katamarasNewItem38 = katamarasNewItem38;
                                                                katamarasNewItem29 = katamarasNewItem29;
                                                                katamarasNewItem31 = katamarasNewItem31;
                                                                katamarasNewItem13 = katamarasNewItem36;
                                                                katamarasNewItem10 = katamarasNewItem35;
                                                                katamarasNewItem9 = katamarasNewItem53;
                                                                z20 = false;
                                                            } else {
                                                                if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مقدمة انجيل القداس الرابع")) {
                                                                    arrayList4 = new ArrayList<>();
                                                                    katamarasNewItem7 = katamarasNewItem34;
                                                                    katamarasNewItem7.setMainTitle(strReplaceAll);
                                                                    katamarasNewItem8 = katamarasNewItem49;
                                                                    z21 = true;
                                                                } else {
                                                                    katamarasNewItem7 = katamarasNewItem34;
                                                                    if (z21) {
                                                                        katamarasNewItem8 = katamarasNewItem49;
                                                                        if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                            katamarasNewItem7.setIntro(strReplaceAll);
                                                                            arrayList4 = new ArrayList<>();
                                                                            this.katamarasDay.setKodasBibleInto4(katamarasNewItem7);
                                                                            z21 = false;
                                                                        }
                                                                    } else {
                                                                        katamarasNewItem8 = katamarasNewItem49;
                                                                    }
                                                                    if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مزمور القداس الرابع")) {
                                                                        arrayList4 = new ArrayList<>();
                                                                        KatamarasNewItem katamarasNewItem54 = katamarasNewItem35;
                                                                        katamarasNewItem54.setMainTitle(strReplaceAll);
                                                                        KatamarasNewItem katamarasNewItem55 = katamarasNewItem36;
                                                                        katamarasNewItem10 = katamarasNewItem54;
                                                                        katamarasNewItem38 = katamarasNewItem38;
                                                                        katamarasNewItem29 = katamarasNewItem29;
                                                                        katamarasNewItem31 = katamarasNewItem31;
                                                                        katamarasNewItem13 = katamarasNewItem55;
                                                                        katamarasNewItem9 = katamarasNewItem7;
                                                                        z22 = true;
                                                                    } else {
                                                                        KatamarasNewItem katamarasNewItem56 = katamarasNewItem35;
                                                                        if (z22) {
                                                                            katamarasNewItem9 = katamarasNewItem7;
                                                                            if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                                katamarasNewItem56.setIntro(strReplaceAll);
                                                                                KatamarasNewItem katamarasNewItem57 = katamarasNewItem36;
                                                                                katamarasNewItem10 = katamarasNewItem56;
                                                                                katamarasNewItem13 = katamarasNewItem57;
                                                                            }
                                                                        } else {
                                                                            katamarasNewItem9 = katamarasNewItem7;
                                                                        }
                                                                        if (z22 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                                            arrayList4.add(strReplaceAll);
                                                                            katamarasNewItem56.setContentParts(arrayList4);
                                                                            this.katamarasDay.setKodasMzmor4(katamarasNewItem56);
                                                                            KatamarasNewItem katamarasNewItem58 = katamarasNewItem36;
                                                                            katamarasNewItem10 = katamarasNewItem56;
                                                                            katamarasNewItem38 = katamarasNewItem38;
                                                                            katamarasNewItem29 = katamarasNewItem29;
                                                                            katamarasNewItem31 = katamarasNewItem31;
                                                                            katamarasNewItem13 = katamarasNewItem58;
                                                                            z22 = false;
                                                                        } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل القداس الرابع") && !strReplaceAll.contains("ختام")) {
                                                                            arrayList4 = new ArrayList<>();
                                                                            KatamarasNewItem katamarasNewItem59 = katamarasNewItem36;
                                                                            katamarasNewItem59.setMainTitle(strReplaceAll);
                                                                            katamarasNewItem10 = katamarasNewItem56;
                                                                            katamarasNewItem37 = katamarasNewItem37;
                                                                            katamarasNewItem38 = katamarasNewItem38;
                                                                            katamarasNewItem40 = katamarasNewItem40;
                                                                            z23 = true;
                                                                            katamarasNewItem29 = katamarasNewItem29;
                                                                            katamarasNewItem31 = katamarasNewItem31;
                                                                            katamarasNewItem13 = katamarasNewItem59;
                                                                            katamarasNewItem12 = katamarasNewItem15;
                                                                        } else {
                                                                            KatamarasNewItem katamarasNewItem60 = katamarasNewItem36;
                                                                            if (z23) {
                                                                                katamarasNewItem10 = katamarasNewItem56;
                                                                                if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                                    katamarasNewItem11 = katamarasNewItem33;
                                                                                    katamarasNewItem11.setIntro(strReplaceAll);
                                                                                    katamarasNewItem12 = katamarasNewItem15;
                                                                                }
                                                                                katamarasNewItem33 = katamarasNewItem11;
                                                                                katamarasNewItem38 = katamarasNewItem38;
                                                                                katamarasNewItem29 = katamarasNewItem29;
                                                                                katamarasNewItem31 = katamarasNewItem31;
                                                                                katamarasNewItem13 = katamarasNewItem60;
                                                                            } else {
                                                                                katamarasNewItem10 = katamarasNewItem56;
                                                                            }
                                                                            katamarasNewItem11 = katamarasNewItem33;
                                                                            if (z23) {
                                                                                katamarasNewItem12 = katamarasNewItem15;
                                                                                if (hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                                                    arrayList4.add(strReplaceAll);
                                                                                    katamarasNewItem33 = katamarasNewItem11;
                                                                                    katamarasNewItem38 = katamarasNewItem38;
                                                                                    katamarasNewItem29 = katamarasNewItem29;
                                                                                    katamarasNewItem31 = katamarasNewItem31;
                                                                                    katamarasNewItem13 = katamarasNewItem60;
                                                                                }
                                                                            } else {
                                                                                katamarasNewItem12 = katamarasNewItem15;
                                                                            }
                                                                            if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل القداس الرابع")) {
                                                                                z23 = false;
                                                                                z24 = true;
                                                                            } else if (z24 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                                                                katamarasNewItem60.setEnd(strReplaceAll);
                                                                                katamarasNewItem60.setContentParts(arrayList4);
                                                                                this.katamarasDay.setKodasBible4(katamarasNewItem60);
                                                                                z24 = false;
                                                                            } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مقدمة انجيل القداس")) {
                                                                                arrayList4 = new ArrayList<>();
                                                                                KatamarasNewItem katamarasNewItem61 = katamarasNewItem31;
                                                                                katamarasNewItem61.setMainTitle(strReplaceAll);
                                                                                KatamarasNewItem katamarasNewItem62 = katamarasNewItem37;
                                                                                katamarasNewItem33 = katamarasNewItem11;
                                                                                katamarasNewItem38 = katamarasNewItem38;
                                                                                katamarasNewItem29 = katamarasNewItem29;
                                                                                katamarasNewItem31 = katamarasNewItem61;
                                                                                katamarasNewItem37 = katamarasNewItem62;
                                                                                katamarasNewItem13 = katamarasNewItem60;
                                                                                katamarasNewItem40 = katamarasNewItem40;
                                                                                z25 = true;
                                                                            } else {
                                                                                KatamarasNewItem katamarasNewItem63 = katamarasNewItem31;
                                                                                if (z25) {
                                                                                    katamarasNewItem13 = katamarasNewItem60;
                                                                                    if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                                        katamarasNewItem63.setIntro(strReplaceAll);
                                                                                        arrayList4 = new ArrayList<>();
                                                                                        this.katamarasDay.setKodasBibleInto(katamarasNewItem63);
                                                                                        KatamarasNewItem katamarasNewItem64 = katamarasNewItem37;
                                                                                        katamarasNewItem33 = katamarasNewItem11;
                                                                                        katamarasNewItem38 = katamarasNewItem38;
                                                                                        katamarasNewItem29 = katamarasNewItem29;
                                                                                        katamarasNewItem31 = katamarasNewItem63;
                                                                                        katamarasNewItem37 = katamarasNewItem64;
                                                                                        katamarasNewItem40 = katamarasNewItem40;
                                                                                        z25 = false;
                                                                                    }
                                                                                } else {
                                                                                    katamarasNewItem13 = katamarasNewItem60;
                                                                                }
                                                                                if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مزمور القداس")) {
                                                                                    arrayList4 = new ArrayList<>();
                                                                                    katamarasNewItem14 = katamarasNewItem29;
                                                                                    katamarasNewItem14.setMainTitle(strReplaceAll);
                                                                                    katamarasNewItem31 = katamarasNewItem63;
                                                                                    z26 = true;
                                                                                } else {
                                                                                    katamarasNewItem14 = katamarasNewItem29;
                                                                                    if (z26) {
                                                                                        katamarasNewItem31 = katamarasNewItem63;
                                                                                        if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                                            katamarasNewItem14.setIntro(strReplaceAll);
                                                                                        }
                                                                                    } else {
                                                                                        katamarasNewItem31 = katamarasNewItem63;
                                                                                    }
                                                                                    if (z26 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                                                        arrayList4.add(strReplaceAll);
                                                                                        katamarasNewItem14.setContentParts(arrayList4);
                                                                                        this.katamarasDay.setKodasMzmor(katamarasNewItem14);
                                                                                        z26 = false;
                                                                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل القداس") && !strReplaceAll.contains("ختام")) {
                                                                                        arrayList4 = new ArrayList<>();
                                                                                        katamarasNewItem11.setMainTitle(strReplaceAll);
                                                                                        z27 = true;
                                                                                    } else if (z27 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                                        katamarasNewItem11.setIntro(strReplaceAll);
                                                                                    } else if (z27 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                                                        arrayList4.add(strReplaceAll);
                                                                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل القداس")) {
                                                                                        z27 = false;
                                                                                        z28 = true;
                                                                                    } else if (z28 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.length() > 1) {
                                                                                        katamarasNewItem11.setEnd(strReplaceAll);
                                                                                        katamarasNewItem11.setContentParts(arrayList4);
                                                                                        this.katamarasDay.setKodasBible(katamarasNewItem11);
                                                                                        z28 = false;
                                                                                    } else {
                                                                                        if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مقدمة انجيل المساء")) {
                                                                                            arrayList4 = new ArrayList<>();
                                                                                            katamarasNewItem37 = katamarasNewItem37;
                                                                                            katamarasNewItem37.setMainTitle(strReplaceAll);
                                                                                            katamarasNewItem33 = katamarasNewItem11;
                                                                                            katamarasNewItem40 = katamarasNewItem40;
                                                                                            z29 = true;
                                                                                        } else {
                                                                                            katamarasNewItem37 = katamarasNewItem37;
                                                                                            if (z29) {
                                                                                                katamarasNewItem33 = katamarasNewItem11;
                                                                                                if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                                                    katamarasNewItem37.setIntro(strReplaceAll);
                                                                                                    arrayList4 = new ArrayList<>();
                                                                                                    this.katamarasDay.setEveningBibleInto(katamarasNewItem37);
                                                                                                    katamarasNewItem40 = katamarasNewItem40;
                                                                                                    z29 = false;
                                                                                                }
                                                                                            } else {
                                                                                                katamarasNewItem33 = katamarasNewItem11;
                                                                                            }
                                                                                            if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("مزمور المساء")) {
                                                                                                arrayList4 = new ArrayList<>();
                                                                                                katamarasNewItem38 = katamarasNewItem38;
                                                                                                katamarasNewItem38.setMainTitle(strReplaceAll);
                                                                                                katamarasNewItem29 = katamarasNewItem14;
                                                                                                katamarasNewItem40 = katamarasNewItem40;
                                                                                                z30 = true;
                                                                                            } else {
                                                                                                katamarasNewItem38 = katamarasNewItem38;
                                                                                                if (z30) {
                                                                                                    katamarasNewItem29 = katamarasNewItem14;
                                                                                                    if (hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                                                        katamarasNewItem38.setIntro(strReplaceAll);
                                                                                                        katamarasNewItem40 = katamarasNewItem40;
                                                                                                    }
                                                                                                } else {
                                                                                                    katamarasNewItem29 = katamarasNewItem14;
                                                                                                }
                                                                                                if (z30 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                                                                    arrayList4.add(strReplaceAll);
                                                                                                    katamarasNewItem38.setContentParts(arrayList4);
                                                                                                    this.katamarasDay.setEveningMzmor(katamarasNewItem38);
                                                                                                    katamarasNewItem40 = katamarasNewItem40;
                                                                                                    z30 = false;
                                                                                                } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("انجيل المساء") && !strReplaceAll.contains("ختام")) {
                                                                                                    arrayList4 = new ArrayList<>();
                                                                                                    katamarasNewItem40 = katamarasNewItem40;
                                                                                                    katamarasNewItem40.setMainTitle(strReplaceAll);
                                                                                                    z31 = true;
                                                                                                } else {
                                                                                                    katamarasNewItem40 = katamarasNewItem40;
                                                                                                    if (z31 && hSSFCell.getColumnIndex() == this.subTitleColumn && strReplaceAll.toString().length() > 1) {
                                                                                                        katamarasNewItem40.setIntro(strReplaceAll);
                                                                                                    } else if (z31 && hSSFCell.getColumnIndex() == this.arabicColumn && strReplaceAll.toString().length() > 1) {
                                                                                                        arrayList4.add(strReplaceAll);
                                                                                                    } else if (hSSFCell.getColumnIndex() == this.mainTitleColumn && strReplaceAll.length() > 1 && strReplaceAll.contains("ختام انجيل المساء")) {
                                                                                                        z31 = false;
                                                                                                        z32 = true;
                                                                                                    } else if (z32 && hSSFCell.getColumnIndex() == this.subTitleColumn) {
                                                                                                        if (strReplaceAll.length() > 1) {
                                                                                                            katamarasNewItem40.setEnd(strReplaceAll);
                                                                                                            katamarasNewItem40.setContentParts(arrayList4);
                                                                                                            this.katamarasDay.setEveningBible(katamarasNewItem40);
                                                                                                            z32 = false;
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                        katamarasNewItem29 = katamarasNewItem14;
                                                                                    }
                                                                                }
                                                                                katamarasNewItem33 = katamarasNewItem11;
                                                                                katamarasNewItem29 = katamarasNewItem14;
                                                                            }
                                                                            katamarasNewItem33 = katamarasNewItem11;
                                                                            katamarasNewItem38 = katamarasNewItem38;
                                                                            katamarasNewItem29 = katamarasNewItem29;
                                                                            katamarasNewItem31 = katamarasNewItem31;
                                                                            katamarasNewItem13 = katamarasNewItem60;
                                                                        }
                                                                    }
                                                                }
                                                                katamarasNewItem29 = katamarasNewItem29;
                                                                katamarasNewItem31 = katamarasNewItem31;
                                                                katamarasNewItem33 = katamarasNewItem33;
                                                                katamarasNewItem13 = katamarasNewItem36;
                                                                katamarasNewItem12 = katamarasNewItem15;
                                                                katamarasNewItem10 = katamarasNewItem35;
                                                                katamarasNewItem9 = katamarasNewItem7;
                                                            }
                                                        }
                                                    }
                                                    katamarasNewItem29 = katamarasNewItem29;
                                                    katamarasNewItem31 = katamarasNewItem31;
                                                    katamarasNewItem33 = katamarasNewItem33;
                                                    katamarasNewItem13 = katamarasNewItem36;
                                                    katamarasNewItem12 = katamarasNewItem15;
                                                    katamarasNewItem10 = katamarasNewItem35;
                                                    katamarasNewItem9 = katamarasNewItem34;
                                                    katamarasNewItem8 = katamarasNewItem41;
                                                    katamarasNewItem6 = katamarasNewItem4;
                                                }
                                            }
                                        }
                                        katamarasNewItem29 = katamarasNewItem29;
                                        katamarasNewItem31 = katamarasNewItem31;
                                        katamarasNewItem33 = katamarasNewItem33;
                                        katamarasNewItem13 = katamarasNewItem36;
                                        katamarasNewItem12 = katamarasNewItem15;
                                        katamarasNewItem10 = katamarasNewItem35;
                                        katamarasNewItem9 = katamarasNewItem34;
                                        katamarasNewItem8 = katamarasNewItem41;
                                        katamarasNewItem6 = katamarasNewItem43;
                                        katamarasNewItem5 = katamarasNewItem44;
                                        katamarasNewItem3 = katamarasNewItem;
                                    }
                                    katamarasNewItem2 = katamarasNewItem42;
                                    katamarasNewItem13 = katamarasNewItem36;
                                    katamarasNewItem10 = katamarasNewItem35;
                                    katamarasNewItem9 = katamarasNewItem34;
                                    katamarasNewItem8 = katamarasNewItem41;
                                    katamarasNewItem6 = katamarasNewItem43;
                                    katamarasNewItem5 = katamarasNewItem44;
                                    katamarasNewItem3 = katamarasNewItem45;
                                }
                            }
                            katamarasNewItem40 = katamarasNewItem40;
                            katamarasNewItem15 = katamarasNewItem12;
                            katamarasNewItem33 = katamarasNewItem33;
                            katamarasNewItem23 = katamarasNewItem3;
                            katamarasNewItem24 = katamarasNewItem5;
                            str3 = str2;
                            katamarasNewItem37 = katamarasNewItem37;
                            katamarasNewItem30 = katamarasNewItem6;
                            katamarasNewItem41 = katamarasNewItem8;
                            katamarasNewItem34 = katamarasNewItem9;
                            katamarasNewItem35 = katamarasNewItem10;
                            katamarasNewItem36 = katamarasNewItem13;
                            katamarasNewItem31 = katamarasNewItem31;
                            katamarasNewItem29 = katamarasNewItem29;
                            katamarasNewItem38 = katamarasNewItem38;
                            katamarasNewItem42 = katamarasNewItem2;
                        }
                        katamarasNewItem12 = katamarasNewItem15;
                        katamarasNewItem40 = katamarasNewItem40;
                        katamarasNewItem15 = katamarasNewItem12;
                        katamarasNewItem33 = katamarasNewItem33;
                        katamarasNewItem23 = katamarasNewItem3;
                        katamarasNewItem24 = katamarasNewItem5;
                        str3 = str2;
                        katamarasNewItem37 = katamarasNewItem37;
                        katamarasNewItem30 = katamarasNewItem6;
                        katamarasNewItem41 = katamarasNewItem8;
                        katamarasNewItem34 = katamarasNewItem9;
                        katamarasNewItem35 = katamarasNewItem10;
                        katamarasNewItem36 = katamarasNewItem13;
                        katamarasNewItem31 = katamarasNewItem31;
                        katamarasNewItem29 = katamarasNewItem29;
                        katamarasNewItem38 = katamarasNewItem38;
                        katamarasNewItem42 = katamarasNewItem2;
                    }
                    katamarasNewItem2 = katamarasNewItem42;
                    katamarasNewItem13 = katamarasNewItem36;
                    katamarasNewItem10 = katamarasNewItem35;
                    katamarasNewItem9 = katamarasNewItem34;
                    katamarasNewItem8 = katamarasNewItem41;
                    katamarasNewItem6 = katamarasNewItem43;
                    katamarasNewItem5 = katamarasNewItem44;
                    katamarasNewItem3 = katamarasNewItem45;
                    str2 = str3;
                    katamarasNewItem12 = katamarasNewItem15;
                    katamarasNewItem40 = katamarasNewItem40;
                    katamarasNewItem15 = katamarasNewItem12;
                    katamarasNewItem33 = katamarasNewItem33;
                    katamarasNewItem23 = katamarasNewItem3;
                    katamarasNewItem24 = katamarasNewItem5;
                    str3 = str2;
                    katamarasNewItem37 = katamarasNewItem37;
                    katamarasNewItem30 = katamarasNewItem6;
                    katamarasNewItem41 = katamarasNewItem8;
                    katamarasNewItem34 = katamarasNewItem9;
                    katamarasNewItem35 = katamarasNewItem10;
                    katamarasNewItem36 = katamarasNewItem13;
                    katamarasNewItem31 = katamarasNewItem31;
                    katamarasNewItem29 = katamarasNewItem29;
                    katamarasNewItem38 = katamarasNewItem38;
                    katamarasNewItem42 = katamarasNewItem2;
                }
                KatamarasNewItem katamarasNewItem65 = katamarasNewItem42;
                KatamarasNewItem katamarasNewItem66 = katamarasNewItem38;
                KatamarasNewItem katamarasNewItem67 = katamarasNewItem29;
                KatamarasNewItem katamarasNewItem68 = katamarasNewItem31;
                KatamarasNewItem katamarasNewItem69 = katamarasNewItem36;
                KatamarasNewItem katamarasNewItem70 = katamarasNewItem35;
                KatamarasNewItem katamarasNewItem71 = katamarasNewItem34;
                KatamarasNewItem katamarasNewItem72 = katamarasNewItem41;
                katamarasNewItem38 = katamarasNewItem66;
                katamarasNewItem32 = katamarasNewItem72;
                katamarasNewItem34 = katamarasNewItem71;
                katamarasNewItem35 = katamarasNewItem70;
                katamarasNewItem36 = katamarasNewItem69;
                katamarasNewItem31 = katamarasNewItem68;
                katamarasNewItem29 = katamarasNewItem67;
                katamarasNewItem27 = katamarasNewItem65;
                katamarasNewItem37 = katamarasNewItem37;
                katamarasNewItem30 = katamarasNewItem30;
                arrayList3 = arrayList4;
                katamarasNewItem39 = katamarasNewItem40;
            }
            this.katamarasDay.setNbwat(arrayList2);
            mappingKatamarasToBibleModel();
        } catch (Exception e) {
            e.printStackTrace();
            findViewById(R.id.progress).setVisibility(8);
        }
    }

    private void mappingKatamarasToBibleModel() {
        ArrayList arrayList = new ArrayList();
        if (this.katamarasDay.getAshyaMzmor() != null && this.katamarasDay.getAshyaMzmor().getContentParts() != null && this.katamarasDay.getAshyaMzmor().getContentParts().size() > 0) {
            Bible bible = new Bible();
            bible.setKatamarasNewItem(this.katamarasDay.getAshyaBibleInto());
            arrayList.add(bible);
            Bible bible2 = new Bible();
            bible2.setKatamarasNewItem(this.katamarasDay.getAshyaMzmor());
            arrayList.add(bible2);
            Bible bible3 = new Bible();
            bible3.setKatamarasNewItem(this.katamarasDay.getAshyaBible());
            arrayList.add(bible3);
        }
        if (this.katamarasDay.getNbwat() != null && this.katamarasDay.getNbwat().size() > 0) {
            for (int i = 0; i < this.katamarasDay.getNbwat().size(); i++) {
                Bible bible4 = new Bible();
                if (i == 0) {
                    bible4.setNbwat(true);
                    bible4.setFirstNbwah(true);
                } else {
                    bible4.setNbwat(true);
                    bible4.setFirstNbwah(false);
                }
                bible4.setKatamarasNewItem(this.katamarasDay.getNbwat().get(i));
                arrayList.add(bible4);
            }
        }
        if (this.katamarasDay.getBakerMzmor() != null && this.katamarasDay.getBakerMzmor().getContentParts() != null && this.katamarasDay.getBakerMzmor().getContentParts().size() > 0) {
            Bible bible5 = new Bible();
            bible5.setKatamarasNewItem(this.katamarasDay.getBakerBibleInto());
            arrayList.add(bible5);
            Bible bible6 = new Bible();
            bible6.setKatamarasNewItem(this.katamarasDay.getBakerMzmor());
            arrayList.add(bible6);
            Bible bible7 = new Bible();
            bible7.setKatamarasNewItem(this.katamarasDay.getBakerBible());
            arrayList.add(bible7);
        }
        if (this.katamarasDay.getBoles() != null && this.katamarasDay.getBoles().getContentParts() != null && this.katamarasDay.getBoles().getContentParts().size() > 0) {
            Bible bible8 = new Bible();
            bible8.setKatamarasNewItem(this.katamarasDay.getBoles());
            arrayList.add(bible8);
        }
        if (this.katamarasDay.getKathelekon() != null && this.katamarasDay.getKathelekon().getContentParts() != null && this.katamarasDay.getKathelekon().getContentParts().size() > 0) {
            Bible bible9 = new Bible();
            bible9.setKatamarasNewItem(this.katamarasDay.getKathelekon());
            arrayList.add(bible9);
        }
        if (this.katamarasDay.getEbraksis() != null && this.katamarasDay.getEbraksis().getContentParts() != null && this.katamarasDay.getEbraksis().getContentParts().size() > 0) {
            Bible bible10 = new Bible();
            bible10.setKatamarasNewItem(this.katamarasDay.getEbraksis());
            arrayList.add(bible10);
        }
        if (this.katamarasDay.getKodasMzmor() != null && this.katamarasDay.getKodasMzmor().getContentParts() != null && this.katamarasDay.getKodasMzmor().getContentParts().size() > 0) {
            Bible bible11 = new Bible();
            bible11.setKatamarasNewItem(this.katamarasDay.getKodasBibleInto());
            arrayList.add(bible11);
            Bible bible12 = new Bible();
            bible12.setKatamarasNewItem(this.katamarasDay.getKodasMzmor());
            arrayList.add(bible12);
            Bible bible13 = new Bible();
            bible13.setKatamarasNewItem(this.katamarasDay.getKodasBible());
            arrayList.add(bible13);
        }
        if (this.katamarasDay.getKodasBible2() != null && this.katamarasDay.getKodasBible2().getContentParts() != null && this.katamarasDay.getKodasBible2().getContentParts().size() > 0) {
            Bible bible14 = new Bible();
            bible14.setKatamarasNewItem(this.katamarasDay.getKodasBible2());
            arrayList.add(bible14);
        }
        if (this.katamarasDay.getKodasBible3() != null && this.katamarasDay.getKodasBible3().getContentParts() != null && this.katamarasDay.getKodasBible3().getContentParts().size() > 0) {
            Bible bible15 = new Bible();
            bible15.setKatamarasNewItem(this.katamarasDay.getKodasBible3());
            arrayList.add(bible15);
        }
        if (this.katamarasDay.getKodasMzmor4() != null && this.katamarasDay.getKodasMzmor4().getContentParts() != null && this.katamarasDay.getKodasMzmor4().getContentParts().size() > 0) {
            Bible bible16 = new Bible();
            bible16.setKatamarasNewItem(this.katamarasDay.getKodasBibleInto4());
            arrayList.add(bible16);
            Bible bible17 = new Bible();
            bible17.setKatamarasNewItem(this.katamarasDay.getKodasMzmor4());
            arrayList.add(bible17);
            Bible bible18 = new Bible();
            bible18.setKatamarasNewItem(this.katamarasDay.getKodasBible4());
            arrayList.add(bible18);
        }
        if (this.katamarasDay.getEveningMzmor() != null && this.katamarasDay.getEveningMzmor().getContentParts() != null && this.katamarasDay.getEveningMzmor().getContentParts().size() > 0) {
            Bible bible19 = new Bible();
            bible19.setKatamarasNewItem(this.katamarasDay.getEveningBibleInto());
            arrayList.add(bible19);
            Bible bible20 = new Bible();
            bible20.setKatamarasNewItem(this.katamarasDay.getEveningMzmor());
            arrayList.add(bible20);
            Bible bible21 = new Bible();
            bible21.setKatamarasNewItem(this.katamarasDay.getEveningBible());
            arrayList.add(bible21);
        }
        this.legendList.addAll(arrayList);
        findViewById(R.id.progress).setVisibility(8);
        this.bibleAdapter.notifyDataSetChanged();
        this.listViewFootballLegend.setSelection(0);
    }

    private void loadSoomData(final String str, final String str2) {
        String str3;
        this.is7amaseen = false;
        if (Integer.valueOf(str).intValue() >= 3 && Integer.valueOf(str).intValue() <= 51) {
            findViewById(R.id.menu_options).setVisibility(0);
            this.soomKeberDayForTafser = Integer.valueOf(str).intValue() - 2;
            this.isSoomKeber = true;
        } else if (Integer.valueOf(str).intValue() == 51 || Integer.valueOf(str).intValue() == 55 || Integer.valueOf(str).intValue() == 57) {
            findViewById(R.id.menu_options).setVisibility(8);
            this.isSoomKeber = true;
        } else {
            findViewById(R.id.menu_options).setVisibility(8);
            this.isSoomKeber = false;
        }
        findViewById(R.id.progress).setVisibility(0);
        this.isNewKatamarasFromExcel = true;
        if (Integer.valueOf(str).intValue() <= 50 || Integer.valueOf(str).intValue() >= 60 || Integer.valueOf(str).intValue() == 51 || Integer.valueOf(str).intValue() == 55 || Integer.valueOf(str).intValue() == 57) {
            this.isNewKatamarasFromExcel = true;
        } else {
            this.isNewKatamarasFromExcel = false;
        }
        if (this.isNewKatamarasFromExcel) {
            int iIntValue = Integer.valueOf(str).intValue();
            if (iIntValue == 60) {
                str3 = "katamars/soomKeber/beshara.xls";
            } else if (iIntValue == 61) {
                str3 = "katamars/soomKeber/saleb.xls";
            } else {
                str3 = "katamars/soomKeber/" + iIntValue + ".xls";
            }
            loadKatamarasFromExcel(str3);
            return;
        }
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.Katamaras$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m7273lambda$loadSoomData$0$comapporsozoxiKatamaras(str, str2);
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.Katamaras$$ExternalSyntheticLambda1
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) throws Exception {
                this.f$0.m7274lambda$loadSoomData$1$comapporsozoxiKatamaras((List) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$loadSoomData$0$com-app-orsozoxi-Katamaras, reason: not valid java name */
    /* synthetic */ List m7273lambda$loadSoomData$0$comapporsozoxiKatamaras(String str, String str2) throws Exception {
        return loadingSoom(Integer.valueOf(str).intValue(), Integer.valueOf(str2).intValue());
    }

    /* JADX INFO: renamed from: lambda$loadSoomData$1$com-app-orsozoxi-Katamaras, reason: not valid java name */
    /* synthetic */ void m7274lambda$loadSoomData$1$comapporsozoxiKatamaras(List list) throws Exception {
        this.legendList.addAll(list);
        findViewById(R.id.progress).setVisibility(8);
        this.bibleAdapter.notifyDataSetChanged();
        this.listViewFootballLegend.setSelection(0);
    }

    private void load7maseenData(String str) {
        this.isSoomKeber = false;
        this.isReadSoomKeber = false;
        this.is7amaseen = true;
        findViewById(R.id.menu_options).setVisibility(8);
        findViewById(R.id.progress).setVisibility(0);
        findViewById(R.id.progress).setVisibility(0);
        loadKatamarasFromExcel("katamars/Katamaras7maseen/" + str + ".xls");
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
}
